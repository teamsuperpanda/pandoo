import 'dart:async';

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
    DueNotification notification, {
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
  _OneCallFailsScheduler({this.failCancelId, this.failScheduleListId});

  final int? failCancelId;
  final String? failScheduleListId;

  @override
  Future<void> cancel(int id) async {
    if (id == failCancelId) throw StateError('plugin missing');
    cancelled.add(id);
  }

  @override
  Future<void> schedule(
    DueNotification notification, {
    required bool exact,
  }) async {
    if (notification.listId == failScheduleListId) {
      throw StateError('plugin missing');
    }
    scheduled.add(notification);
    scheduledExact.add(exact);
  }
}

/// Holds the first exact-alarm check until [release] is called, so a refresh
/// can be paused between reading storage and scheduling.
class _GatedExactScheduler extends FakeNotificationScheduler {
  final Completer<void> _entered = Completer<void>();
  final Completer<void> _gate = Completer<void>();
  bool _blocked = false;

  Future<void> get entered => _entered.future;

  void release() => _gate.complete();

  @override
  Future<bool> canScheduleExact() async {
    exactChecks++;
    if (!_blocked) {
      _blocked = true;
      _entered.complete();
      await _gate.future;
    }
    return exactAllowed;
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

  ListModel timedList({
    String name = 'Groceries',
    String? id,
    DateTime? dueDate,
    bool hasDueTime = true,
    List<TodoItem>? items,
  }) {
    return ListModel(
      id: id,
      name: name,
      order: 0,
      items: items ?? [TodoItem(text: 'Milk')],
      dueDate: dueDate ?? DateTime(2026, 12, 10, 10),
      hasDueTime: hasDueTime,
    );
  }

  group('cancelList', () {
    test('deleting a list cancels its reminder', () async {
      await service.cancelList('list_a');

      expect(scheduler.cancelled, [notificationIdForList('list_a')]);
    });
  });

  group('syncWindow', () {
    late MockBox mockBox;

    setUp(() async {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      await StorageService().markLegacyItemRemindersSwept();
    });

    ListModel dueAt(String name, DateTime due) => ListModel(
      name: name,
      order: 0,
      items: [TodoItem(text: 'Item')],
      dueDate: due,
      hasDueTime: true,
    );

    test('schedules a list with a timed due date inside the window', () async {
      final list = timedList();
      await mockBox.putList(list);

      await service.syncWindow();

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForList(list.id));
      expect(notification.listId, list.id);
      expect(notification.listName, 'Groceries');
      expect(notification.title, 'Groceries');
      expect(notification.body, 'Milk');
      expect(notification.dueAt, DateTime(2026, 12, 10, 10));
      expect(notification.payload, 'pandoo://list/Groceries');
    });

    test('the payload routes back to the list', () async {
      await mockBox.putList(timedList(name: 'My List'));

      await service.syncWindow();

      final uri = Uri.parse(scheduler.scheduled.single.payload);
      final link = parseDeepLink(uri);
      expect(link, isA<OpenListLink>());
      expect((link! as OpenListLink).listName, 'My List');
    });

    test('the body is the open item texts joined by commas', () async {
      await mockBox.putList(
        timedList(
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread', isCompleted: true),
            TodoItem(text: 'Eggs', isArchived: true),
            TodoItem(text: 'Jam'),
          ],
        ),
      );

      await service.syncWindow();

      expect(scheduler.scheduled.single.body, 'Milk, Jam');
    });

    test('a timed list with no open items gets no reminder', () async {
      final empty = timedList(name: 'Empty', items: []);
      final finished = timedList(
        name: 'Finished',
        items: [
          TodoItem(text: 'Done', isCompleted: true),
          TodoItem(text: 'Old', isArchived: true),
        ],
      );
      await mockBox.putList(empty);
      await mockBox.putList(finished);

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(
        scheduler.cancelled,
        unorderedEquals([
          notificationIdForList(empty.id),
          notificationIdForList(finished.id),
        ]),
      );
    });

    test('a list with only a date and no time gets no reminder', () async {
      final list = timedList(hasDueTime: false);
      await mockBox.putList(list);

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    test('a list due in the past gets no reminder and is cancelled', () async {
      final list = timedList(dueDate: DateTime(2026, 12, 10, 8));
      await mockBox.putList(list);

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    test('an undated list has any stale reminder cancelled', () async {
      final list = ListModel(
        name: 'Groceries',
        order: 0,
        items: [TodoItem(text: 'Milk')],
      );
      await mockBox.putList(list);

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    test('clearing a due date cancels the armed reminder', () async {
      final list = timedList();
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled.single.listId, list.id);
      scheduler.scheduled.clear();

      await mockBox.putList(list.copyWith(clearDueDate: true));
      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    test('an overlapping refresh cannot re-arm a cleared due date', () async {
      final list = timedList();
      await mockBox.putList(list);
      final gated = _GatedExactScheduler();
      addTearDown(gated.dispose);
      final gatedService = NotificationService.withScheduler(
        gated,
        now: () => now,
      );

      final stale = gatedService.syncWindow();
      await gated.entered;
      await mockBox.putList(list.copyWith(clearDueDate: true));
      final fresh = gatedService.syncWindow();
      gated.release();
      await Future.wait([stale, fresh]);

      expect(gated.pending, isEmpty);
      expect(gated.cancelled, contains(notificationIdForList(list.id)));
    });

    test('replacing the library cancels reminders for removed lists', () async {
      final oldList = dueAt('Old', now.add(const Duration(hours: 1)));
      await mockBox.putList(oldList);
      await service.syncWindow();
      expect(scheduler.pending, contains(notificationIdForList(oldList.id)));
      scheduler.scheduled.clear();
      scheduler.cancelled.clear();

      final imported = dueAt('Imported', now.add(const Duration(hours: 2)));
      final result = await StorageService().importLists([
        imported,
      ], replace: true);
      expect(result, isA<StorageSuccess>());

      await service.syncWindow();

      expect(scheduler.cancelled, contains(notificationIdForList(oldList.id)));
      expect(scheduler.scheduled.map((n) => n.title), ['Imported']);
      expect(scheduler.pending, {notificationIdForList(imported.id)});
    });

    test('a list due beyond the 14-day window is cancelled', () async {
      final list = dueAt('late', now.add(const Duration(days: 15)));
      await mockBox.putList(list);

      await service.syncWindow();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    test('schedules only lists due inside the 14-day window', () async {
      final soon = dueAt('soon', now.add(const Duration(days: 1)));
      final edge = dueAt('edge', now.add(const Duration(days: 13)));
      final late = dueAt('late', now.add(const Duration(days: 15)));
      await mockBox.putList(soon);
      await mockBox.putList(edge);
      await mockBox.putList(late);

      await service.syncWindow();

      expect(
        scheduler.scheduled.map((n) => n.title),
        unorderedEquals(['soon', 'edge']),
      );
      expect(scheduler.cancelled, [notificationIdForList(late.id)]);
    });

    test('keeps the soonest 64 and cancels the rest', () async {
      final lists = [
        for (var i = 0; i < maxPendingNotifications + 6; i++)
          dueAt('list$i', now.add(Duration(minutes: i + 1))),
      ];
      for (final list in lists) {
        await mockBox.putList(list);
      }

      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.scheduled.first.title, 'list0');
      expect(scheduler.scheduled.last.title, 'list63');
      expect(scheduler.cancelled, [
        for (var i = 64; i < 70; i++) notificationIdForList(lists[i].id),
      ]);
    });

    test('an edit that arms a 65th list keeps the 64 soonest', () async {
      final lists = [
        for (var i = 0; i < maxPendingNotifications; i++)
          dueAt('list$i', now.add(Duration(minutes: i + 1))),
      ];
      final edited = dueAt('edited', now.add(const Duration(days: 15)));
      for (final list in [...lists, edited]) {
        await mockBox.putList(list);
      }
      await service.syncWindow();
      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.cancelled, [notificationIdForList(edited.id)]);
      scheduler.scheduled.clear();
      scheduler.cancelled.clear();

      // The edit moves the 65th list into the window, sooner than all 64.
      await mockBox.putList(
        edited.copyWith(dueDate: now.add(const Duration(seconds: 30))),
      );
      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(maxPendingNotifications));
      expect(scheduler.scheduled.first.title, 'edited');
      expect(
        scheduler.scheduled.map((n) => n.title),
        containsAll(['list0', 'list62']),
      );
      expect(scheduler.cancelled, [notificationIdForList(lists.last.id)]);
    });

    test('a rename moves the reminder to the new list name', () async {
      final list = timedList();
      await mockBox.putList(list);

      await service.syncWindow();
      await mockBox.putList(list.copyWith(name: 'Shopping'));
      await service.syncWindow();

      expect(scheduler.scheduled.last.title, 'Shopping');
      expect(scheduler.scheduled.last.payload, 'pandoo://list/Shopping');
    });

    test('schedules the soonest first across lists', () async {
      await mockBox.putList(dueAt('One', now.add(const Duration(hours: 3))));
      await mockBox.putList(dueAt('Two', now.add(const Duration(hours: 1))));
      await mockBox.putList(dueAt('Three', now.add(const Duration(hours: 2))));

      await service.syncWindow();

      expect(scheduler.scheduled.map((n) => n.title), ['Two', 'Three', 'One']);
    });

    test('re-arming reschedules the same window', () async {
      await mockBox.putList(
        timedList(dueDate: now.add(const Duration(hours: 1))),
      );

      await service.syncWindow();
      await service.syncWindow();

      expect(scheduler.scheduled, hasLength(2));
      expect(scheduler.scheduled.map((n) => n.title), [
        'Groceries',
        'Groceries',
      ]);
    });

    test('reads the exact-alarm state once per sweep', () async {
      for (var i = 0; i < 3; i++) {
        await mockBox.putList(
          dueAt('list$i', now.add(Duration(minutes: i + 1))),
        );
      }
      scheduler.exactAllowed = true;

      await service.syncWindow();

      expect(scheduler.exactChecks, 1);
      expect(scheduler.scheduledExact, [true, true, true]);
    });

    test('a list that predates reminders gets one on the sweep', () async {
      final list = timedList();
      await mockBox.putList(list);

      await service.syncWindow();

      expect(scheduler.scheduled.single.id, notificationIdForList(list.id));
    });

    test('one failing platform call does not abandon the sweep', () async {
      final brokenCancel = dueAt('brokenCancel', DateTime(2026, 12, 1, 9));
      final otherCancel = dueAt('otherCancel', DateTime(2026, 12, 2, 9));
      final brokenSchedule = dueAt(
        'brokenSchedule',
        now.add(const Duration(hours: 1)),
      );
      final kept = dueAt('kept', now.add(const Duration(hours: 2)));
      final partial = _OneCallFailsScheduler(
        failCancelId: notificationIdForList(brokenCancel.id),
        failScheduleListId: brokenSchedule.id,
      );
      addTearDown(partial.dispose);
      final partialService = NotificationService.withScheduler(
        partial,
        now: () => now,
      );
      for (final list in [brokenCancel, otherCancel, brokenSchedule, kept]) {
        await mockBox.putList(list);
      }

      await partialService.syncWindow();

      expect(partial.cancelled, [notificationIdForList(otherCancel.id)]);
      expect(partial.scheduled.map((n) => n.title), ['kept']);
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

    test('cancels a pre-3.0 item reminder once and marks the sweep', () async {
      final item = TodoItem(id: 'legacy_item', text: 'Milk');
      final list = timedList(items: [item]);
      final freshBox = MockBox();
      StorageService.setTestInstance(freshBox);
      await freshBox.putList(list);

      await service.init();

      expect(scheduler.cancelled, [notificationIdForItem(item.id)]);
      expect(StorageService().legacyItemRemindersSwept, isTrue);
      scheduler.cancelled.clear();

      await service.init();

      expect(scheduler.cancelled, isEmpty);
    });

    test('a failed legacy sweep retries on the next init', () async {
      final item = TodoItem(id: 'legacy_item', text: 'Milk');
      final list = timedList(items: [item]);
      final freshBox = MockBox();
      StorageService.setTestInstance(freshBox);
      await freshBox.putList(list);
      final failing = _OneCallFailsScheduler(
        failCancelId: notificationIdForItem(item.id),
      );
      addTearDown(failing.dispose);
      final failingService = NotificationService.withScheduler(
        failing,
        now: () => now,
      );

      await failingService.init();

      expect(StorageService().legacyItemRemindersSwept, isFalse);

      final retry = FakeNotificationScheduler();
      addTearDown(retry.dispose);
      final retryService = NotificationService.withScheduler(
        retry,
        now: () => now,
      );
      await retryService.init();

      expect(retry.cancelled, [notificationIdForItem(item.id)]);
      expect(StorageService().legacyItemRemindersSwept, isTrue);

      retry.cancelled.clear();
      await retryService.init();

      expect(retry.cancelled, isEmpty);
    });

    test('a failing backend never breaks the caller', () async {
      final broken = _FailingScheduler();
      final brokenService = NotificationService.withScheduler(broken);

      await brokenService.init();
      await brokenService.syncWindow();
      await brokenService.cancelList('list_a');
      expect(await brokenService.requestPermission(), isTrue);
      expect(await brokenService.notificationsEnabled(), isTrue);
      await brokenService.openSettings();
      await brokenService.deliverLaunchTap(DeepLinkService());

      await broken.dispose();
    });
  });
}
