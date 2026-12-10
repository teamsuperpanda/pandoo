import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../../helpers/fake_notification_scheduler.dart';
import '../../widgets/helpers/mock_box.dart';

class _FailingScheduler extends FakeNotificationScheduler {
  @override
  Future<void> initialize() async => throw StateError('plugin missing');

  @override
  Future<void> schedule(ItemDueNotification notification) async =>
      throw StateError('plugin missing');

  @override
  Future<bool> requestPermission() {
    throw StateError('plugin missing');
  }

  @override
  Future<void> cancel(int id) async => throw StateError('plugin missing');

  @override
  Future<void> openSettings() async => throw StateError('plugin missing');

  @override
  Future<String?> takeLaunchPayload() async =>
      throw StateError('plugin missing');
}

void main() {
  final now = DateTime(2026, 12, 10, 9);
  late FakeNotificationScheduler scheduler;
  late NotificationService service;

  setUp(() {
    scheduler = FakeNotificationScheduler();
    service = NotificationService.withScheduler(scheduler, now: () => now);
  });

  tearDown(() => scheduler.dispose());

  TodoItem timedItem({
    String text = 'Milk',
    DateTime? dueDate,
    bool isCompleted = false,
    bool isArchived = false,
    bool hasDueTime = true,
  }) {
    return TodoItem(
      text: text,
      dueDate: dueDate ?? DateTime(2026, 12, 10, 10),
      hasDueTime: hasDueTime,
      isCompleted: isCompleted,
      isArchived: isArchived,
    );
  }

  group('syncItem', () {
    test('schedules an open timed item that is still ahead', () async {
      final item = timedItem();

      await service.syncItem(listName: 'Groceries', item: item);

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForItem(item.id));
      expect(notification.title, 'Groceries');
      expect(notification.body, 'Milk');
      expect(notification.dueAt, DateTime(2026, 12, 10, 10));
      expect(notification.payload, 'pandoo://list/Groceries');
    });

    test('the payload routes back to the list', () async {
      await service.syncItem(listName: 'My List', item: timedItem());

      final uri = Uri.parse(scheduler.scheduled.single.payload);
      final link = parseDeepLink(uri);
      expect(link, isA<OpenListLink>());
      expect((link! as OpenListLink).listName, 'My List');
    });

    test(
      'a completed item gets no reminder and its old one is cancelled',
      () async {
        final item = timedItem(isCompleted: true);

        await service.syncItem(listName: 'Groceries', item: item);

        expect(scheduler.scheduled, isEmpty);
        expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
      },
    );

    test('an archived item gets no reminder', () async {
      await service.syncItem(
        listName: 'Groceries',
        item: timedItem(isArchived: true),
      );

      expect(scheduler.scheduled, isEmpty);
    });

    test('a due time in the past is not scheduled', () async {
      await service.syncItem(
        listName: 'Groceries',
        item: timedItem(dueDate: DateTime(2026, 12, 10, 8)),
      );

      expect(scheduler.scheduled, isEmpty);
    });

    test('a date without a time is not scheduled', () async {
      await service.syncItem(
        listName: 'Groceries',
        item: timedItem(hasDueTime: false),
      );

      expect(scheduler.scheduled, isEmpty);
    });

    test('an undated item is not scheduled', () async {
      final item = TodoItem(text: 'Milk');

      await service.syncItem(listName: 'Groceries', item: item);

      expect(scheduler.scheduled, isEmpty);
    });

    test('editing the due time moves the same reminder', () async {
      final item = timedItem();
      await service.syncItem(listName: 'Groceries', item: item);
      await service.syncItem(
        listName: 'Groceries',
        item: item.copyWith(dueDate: DateTime(2026, 12, 10, 11)),
      );

      expect(scheduler.scheduled, hasLength(2));
      expect(scheduler.scheduled[0].id, scheduler.scheduled[1].id);
      expect(scheduler.scheduled[1].dueAt, DateTime(2026, 12, 10, 11));
    });
  });

  group('cancelItem', () {
    test('deleting an item cancels its reminder', () async {
      final item = timedItem();

      await service.cancelItem(item.id);

      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });
  });

  group('syncList', () {
    test('a rename moves every reminder to the new list name', () async {
      final item = timedItem();
      final list = ListModel(
        name: 'Groceries',
        order: 0,
        items: [
          item,
          TodoItem(text: 'Milk'),
        ],
      );

      await service.syncList(list);

      expect(scheduler.scheduled.single.title, 'Groceries');
      expect(scheduler.scheduled.single.payload, 'pandoo://list/Groceries');
    });
  });

  group('syncItem window', () {
    test('an item due beyond the 14-day window gets no reminder', () async {
      final item = timedItem(dueDate: now.add(const Duration(days: 15)));

      await service.syncItem(listName: 'Groceries', item: item);

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });
  });

  group('syncWindow', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    TodoItem at(String id, DateTime due) =>
        TodoItem(id: id, text: id, dueDate: due, hasDueTime: true);

    test('schedules only items due inside the 14-day window', () async {
      final soon = at('soon', now.add(const Duration(days: 1)));
      final edge = at('edge', now.add(const Duration(days: 13)));
      final late = at('late', now.add(const Duration(days: 15)));
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [soon, edge, late]),
      );

      await service.syncWindow();

      expect(
        scheduler.scheduled.map((n) => n.itemId),
        unorderedEquals(['soon', 'edge']),
      );
      expect(scheduler.cancelled, [notificationIdForItem('late')]);
    });

    test('keeps the soonest 64 and cancels the rest', () async {
      final items = [
        for (var i = 0; i < maxPendingNotifications + 6; i++)
          at('item$i', now.add(Duration(minutes: i + 1))),
      ];
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: items),
      );

      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.scheduled.first.itemId, 'item0');
      expect(scheduler.scheduled.last.itemId, 'item63');
      expect(scheduler.cancelled, [
        for (var i = 64; i < 70; i++) notificationIdForItem('item$i'),
      ]);
    });

    test('schedules the soonest first across lists', () async {
      final first = at('a', now.add(const Duration(hours: 3)));
      final second = at('b', now.add(const Duration(hours: 1)));
      final third = at('c', now.add(const Duration(hours: 2)));
      await mockBox.putList(
        MockBox.createMockList('One', 0, items: [first, second]),
      );
      await mockBox.putList(MockBox.createMockList('Two', 1, items: [third]));

      await service.syncWindow();

      expect(scheduler.scheduled.map((n) => n.itemId), ['b', 'c', 'a']);
    });

    test('re-arming reschedules the same window', () async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [at('soon', now.add(const Duration(hours: 1)))],
        ),
      );

      await service.syncWindow();
      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(2));
      expect(scheduler.scheduled.map((n) => n.itemId), ['soon', 'soon']);
    });

    test('a completed item is cancelled by the sweep', () async {
      final done = TodoItem(
        id: 'done',
        text: 'done',
        dueDate: now.add(const Duration(hours: 1)),
        hasDueTime: true,
        isCompleted: true,
      );
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [done]),
      );

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem('done')]);
    });
  });

  group('syncAll', () {
    test('an item that predates reminders gets one on the sweep', () async {
      final item = timedItem();
      final mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await service.syncAll();

      expect(scheduler.scheduled.single.id, notificationIdForItem(item.id));
    });
  });

  group('permission', () {
    test(
      'a denied request is reported so the caller can open settings',
      () async {
        scheduler.permissionGranted = false;

        expect(await service.requestPermission(), isFalse);
        await service.openSettings();

        expect(scheduler.settingsOpened, isTrue);
      },
    );

    test('notificationsEnabled reports the backend state', () async {
      scheduler.enabled = false;

      expect(await service.notificationsEnabled(), isFalse);
    });

    test('requestPermission forwards a grant', () async {
      expect(await service.requestPermission(), isTrue);
    });

    test('canScheduleExact exposes the backend state', () async {
      expect(await service.canScheduleExact(), isFalse);

      scheduler.exactAllowed = true;

      expect(await service.canScheduleExact(), isTrue);
    });

    test('requestExactPermission asks the backend', () async {
      await service.requestExactPermission();

      expect(scheduler.exactPermissionRequested, isTrue);
    });
  });

  group('init', () {
    test('initialises the backend', () async {
      await service.init();

      expect(scheduler.initialized, isTrue);
    });

    test('a failing backend never breaks the caller', () async {
      final broken = _FailingScheduler();
      final brokenService = NotificationService.withScheduler(broken);

      await brokenService.init();
      await brokenService.syncItem(listName: 'A', item: timedItem());
      await brokenService.cancelItem(timedItem().id);
      expect(await brokenService.requestPermission(), isTrue);
      expect(await brokenService.notificationsEnabled(), isTrue);
      await brokenService.openSettings();
      await brokenService.deliverLaunchTap(DeepLinkService());

      await broken.dispose();
    });
  });
}
