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
  Future<void> schedule(
    ItemDueNotification notification, {
    required bool exact,
  }) async => throw StateError('plugin missing');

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

/// Fails the platform call for one id only, to prove a sweep carries on.
class _OneCallFailsScheduler extends FakeNotificationScheduler {
  _OneCallFailsScheduler({this.failCancelId, this.failScheduleItemId});

  final int? failCancelId;
  final String? failScheduleItemId;

  @override
  Future<void> cancel(int id) async {
    if (id == failCancelId) throw StateError('plugin missing');
    cancelled.add(id);
  }

  @override
  Future<void> schedule(
    ItemDueNotification notification, {
    required bool exact,
  }) async {
    if (notification.itemId == failScheduleItemId) {
      throw StateError('plugin missing');
    }
    scheduled.add(notification);
    scheduledExact.add(exact);
  }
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

  group('cancelItem', () {
    test('deleting an item cancels its reminder', () async {
      final item = timedItem();

      await service.cancelItem(item.id);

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

    test('schedules an open timed item due inside the window', () async {
      final item = timedItem();
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [item]),
      );

      await service.syncWindow();

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForItem(item.id));
      expect(notification.title, 'Groceries');
      expect(notification.body, 'Milk');
      expect(notification.dueAt, DateTime(2026, 12, 10, 10));
      expect(notification.payload, 'pandoo://list/Groceries');
    });

    test('the payload routes back to the list', () async {
      await mockBox.putList(
        MockBox.createMockList('My List', 0, items: [timedItem()]),
      );

      await service.syncWindow();

      final uri = Uri.parse(scheduler.scheduled.single.payload);
      final link = parseDeepLink(uri);
      expect(link, isA<OpenListLink>());
      expect((link! as OpenListLink).listName, 'My List');
    });

    test(
      'a completed item gets no reminder and its old one is cancelled',
      () async {
        final item = timedItem(isCompleted: true);
        await mockBox.putList(
          MockBox.createMockList('Groceries', 0, items: [item]),
        );

        await service.syncWindow();

        expect(scheduler.scheduled, isEmpty);
        expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
      },
    );

    test('an archived item gets no reminder', () async {
      final item = timedItem(isArchived: true);
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [item]),
      );

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });

    test('an undated item has any stale reminder cancelled', () async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [item]),
      );

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });

    test('clearing a due date cancels the armed reminder', () async {
      final item = timedItem();
      final list = MockBox.createMockList('Groceries', 0, items: [item]);
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled.single.itemId, item.id);
      scheduler.scheduled.clear();

      await mockBox.putList(
        list.copyWith(
          items: [item.copyWith(clearDueDate: true, hasDueTime: false)],
        ),
      );
      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });

    test('an item due beyond the 14-day window is cancelled', () async {
      final item = at('late', now.add(const Duration(days: 15)));
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [item]),
      );

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
    });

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

    test('an edit that arms a 65th item keeps the 64 soonest', () async {
      final items = [
        for (var i = 0; i < maxPendingNotifications; i++)
          at('item$i', now.add(Duration(minutes: i + 1))),
      ];
      final list = MockBox.createMockList(
        'Shopping',
        0,
        items: [...items, at('edited', now.add(const Duration(days: 15)))],
      );
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.cancelled, [notificationIdForItem('edited')]);
      scheduler.scheduled.clear();
      scheduler.cancelled.clear();

      // The edit moves the 65th item into the window, sooner than all 64.
      await mockBox.putList(
        list.copyWith(
          items: [...items, at('edited', now.add(const Duration(seconds: 30)))],
        ),
      );
      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.scheduled.first.itemId, 'edited');
      expect(
        scheduler.scheduled.map((n) => n.itemId),
        containsAll(['item0', 'item62']),
      );
      expect(scheduler.cancelled, [notificationIdForItem('item63')]);
    });

    test('a rename moves every reminder to the new list name', () async {
      final list = MockBox.createMockList('Groceries', 0, items: [timedItem()]);
      await mockBox.putList(list);

      await service.syncWindow();
      await mockBox.putList(list.copyWith(name: 'Shopping'));
      await service.syncWindow();

      expect(scheduler.scheduled.last.title, 'Shopping');
      expect(scheduler.scheduled.last.payload, 'pandoo://list/Shopping');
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

    test('reads the exact-alarm state once per sweep', () async {
      final items = [
        for (var i = 0; i < 3; i++)
          at('item$i', now.add(Duration(minutes: i + 1))),
      ];
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: items),
      );
      scheduler.exactAllowed = true;

      await service.syncWindow();

      expect(scheduler.exactChecks, 1);
      expect(scheduler.scheduledExact, [true, true, true]);
    });

    test('an item that predates reminders gets one on the sweep', () async {
      final item = timedItem();
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await service.syncWindow();

      expect(scheduler.scheduled.single.id, notificationIdForItem(item.id));
    });

    test('one failing platform call does not abandon the sweep', () async {
      final brokenCancel = at('brokenCancel', DateTime(2026, 12, 1, 9));
      final otherCancel = at('otherCancel', DateTime(2026, 12, 2, 9));
      final brokenSchedule = at(
        'brokenSchedule',
        now.add(const Duration(hours: 1)),
      );
      final kept = at('kept', now.add(const Duration(hours: 2)));
      final partial = _OneCallFailsScheduler(
        failCancelId: notificationIdForItem(brokenCancel.id),
        failScheduleItemId: brokenSchedule.id,
      );
      addTearDown(partial.dispose);
      final partialService = NotificationService.withScheduler(
        partial,
        now: () => now,
      );
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [brokenCancel, otherCancel, brokenSchedule, kept],
        ),
      );

      await partialService.syncWindow();

      expect(partial.cancelled, [notificationIdForItem(otherCancel.id)]);
      expect(partial.scheduled.map((n) => n.itemId), [kept.id]);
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
      await brokenService.syncWindow();
      await brokenService.cancelItem(timedItem().id);
      expect(await brokenService.requestPermission(), isTrue);
      expect(await brokenService.notificationsEnabled(), isTrue);
      await brokenService.openSettings();
      await brokenService.deliverLaunchTap(DeepLinkService());

      await broken.dispose();
    });
  });
}
