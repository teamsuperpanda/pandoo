import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/services/notifications/local_notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:timezone/timezone.dart' as tz;

typedef _Scheduled = ({
  int id,
  String? title,
  String? body,
  String? payload,
  tz.TZDateTime scheduledDate,
  NotificationDetails notificationDetails,
  AndroidScheduleMode androidScheduleMode,
});

/// Records what the scheduler asks the plugin to do.
///
/// The plugin's own methods take non-nullable named arguments, which mockito
/// matchers cannot stand in for, so they are overridden here while the
/// platform-specific implementations stay mockito mocks.
class _MockPlugin extends Mock implements FlutterLocalNotificationsPlugin {
  int initializes = 0;
  final List<_Scheduled> scheduled = [];
  final List<int> cancelled = [];

  Object? backend;

  @override
  T? resolvePlatformSpecificImplementation<
    T extends FlutterLocalNotificationsPlatform
  >() {
    final backend = this.backend;
    return backend is T ? backend : null;
  }

  @override
  Future<bool?> initialize({
    required InitializationSettings settings,
    DidReceiveNotificationResponseCallback? onDidReceiveNotificationResponse,
    DidReceiveBackgroundNotificationResponseCallback?
    onDidReceiveBackgroundNotificationResponse,
  }) async {
    initializes++;
    return true;
  }

  @override
  Future<void> zonedSchedule({
    required int id,
    required tz.TZDateTime scheduledDate,
    required NotificationDetails notificationDetails,
    required AndroidScheduleMode androidScheduleMode,
    String? title,
    String? body,
    String? payload,
    DateTimeComponents? matchDateTimeComponents,
  }) async {
    scheduled.add((
      id: id,
      title: title,
      body: body,
      payload: payload,
      scheduledDate: scheduledDate,
      notificationDetails: notificationDetails,
      androidScheduleMode: androidScheduleMode,
    ));
  }

  @override
  Future<void> cancel({required int id, String? tag}) async =>
      cancelled.add(id);
}

class _MockAndroid extends Mock
    implements AndroidFlutterLocalNotificationsPlugin {
  @override
  Future<bool?> requestNotificationsPermission() =>
      super.noSuchMethod(
            Invocation.method(#requestNotificationsPermission, const []),
            returnValue: Future<bool?>.value(),
          )
          as Future<bool?>;

  @override
  Future<bool?> areNotificationsEnabled() =>
      super.noSuchMethod(
            Invocation.method(#areNotificationsEnabled, const []),
            returnValue: Future<bool?>.value(),
          )
          as Future<bool?>;

  @override
  Future<bool?> canScheduleExactNotifications() =>
      super.noSuchMethod(
            Invocation.method(#canScheduleExactNotifications, const []),
            returnValue: Future<bool?>.value(),
          )
          as Future<bool?>;

  @override
  Future<bool?> requestExactAlarmsPermission() =>
      super.noSuchMethod(
            Invocation.method(#requestExactAlarmsPermission, const []),
            returnValue: Future<bool?>.value(),
          )
          as Future<bool?>;
}

class _MockIos extends Mock implements IOSFlutterLocalNotificationsPlugin {
  @override
  Future<bool?> requestPermissions({
    bool sound = false,
    bool alert = false,
    bool badge = false,
    bool provisional = false,
    bool critical = false,
    bool carPlay = false,
    bool providesAppNotificationSettings = false,
  }) =>
      super.noSuchMethod(
            Invocation.method(#requestPermissions, const [], {
              #sound: sound,
              #alert: alert,
              #badge: badge,
              #provisional: provisional,
              #critical: critical,
              #carPlay: carPlay,
              #providesAppNotificationSettings: providesAppNotificationSettings,
            }),
            returnValue: Future<bool?>.value(),
          )
          as Future<bool?>;
}

void main() {
  late _MockPlugin plugin;
  late LocalNotificationScheduler scheduler;

  setUp(() {
    plugin = _MockPlugin();
    scheduler = LocalNotificationScheduler(plugin: plugin);
  });

  ItemDueNotification notification() => ItemDueNotification(
    itemId: 'item_1',
    listName: 'Groceries',
    title: 'Groceries',
    body: 'Milk',
    dueAt: DateTime(2026, 12, 10, 14, 30),
  );

  group('schedule', () {
    test('schedules the absolute instant in UTC as an inexact alarm', () async {
      await scheduler.schedule(notification(), exact: false);

      final scheduled = plugin.scheduled.single;
      expect(scheduled.id, notificationIdForItem('item_1'));
      expect(scheduled.title, 'Groceries');
      expect(scheduled.body, 'Milk');
      expect(scheduled.payload, 'pandoo://list/Groceries');
      expect(
        scheduled.androidScheduleMode,
        AndroidScheduleMode.inexactAllowWhileIdle,
      );
      expect(
        scheduled.notificationDetails.android?.channelId,
        'pandoo_due_items',
      );
      expect(scheduled.scheduledDate.location, tz.UTC);
      expect(
        scheduled.scheduledDate.millisecondsSinceEpoch,
        DateTime(2026, 12, 10, 14, 30).toUtc().millisecondsSinceEpoch,
      );
    });

    test('initialises the plugin once across schedules', () async {
      await scheduler.schedule(notification(), exact: false);
      await scheduler.schedule(notification(), exact: false);

      expect(plugin.initializes, 1);
    });

    test('an exact-alarm grant schedules an exact alarm', () async {
      await scheduler.schedule(notification(), exact: true);

      expect(
        plugin.scheduled.single.androidScheduleMode,
        AndroidScheduleMode.exactAllowWhileIdle,
      );
    });

    test('a denied exact-alarm grant falls back to inexact', () async {
      await scheduler.schedule(notification(), exact: false);

      expect(
        plugin.scheduled.single.androidScheduleMode,
        AndroidScheduleMode.inexactAllowWhileIdle,
      );
    });

    test(
      'a sweep does not re-read the exact-alarm state per reminder',
      () async {
        final android = _MockAndroid();
        plugin.backend = android;

        await scheduler.schedule(notification(), exact: true);
        await scheduler.schedule(notification(), exact: true);

        verifyNever(android.canScheduleExactNotifications());
      },
    );

    test('cancels the id derived from the item id', () async {
      await scheduler.cancel(notificationIdForItem('item_1'));

      expect(plugin.cancelled, [notificationIdForItem('item_1')]);
    });
  });

  group('permission', () {
    test('an android grant is reported', () async {
      final android = _MockAndroid();
      plugin.backend = android;
      when(
        android.requestNotificationsPermission(),
      ).thenAnswer((_) async => true);

      expect(await scheduler.requestPermission(), isTrue);
    });

    test('an android denial is reported', () async {
      final android = _MockAndroid();
      plugin.backend = android;
      when(
        android.requestNotificationsPermission(),
      ).thenAnswer((_) async => false);

      expect(await scheduler.requestPermission(), isFalse);
    });

    test('an iOS grant is reported', () async {
      final ios = _MockIos();
      plugin.backend = ios;
      when(
        ios.requestPermissions(alert: true, badge: true, sound: true),
      ).thenAnswer((_) async => true);

      expect(await scheduler.requestPermission(), isTrue);
    });

    test('an iOS denial is reported', () async {
      final ios = _MockIos();
      plugin.backend = ios;
      when(
        ios.requestPermissions(alert: true, badge: true, sound: true),
      ).thenAnswer((_) async => false);

      expect(await scheduler.requestPermission(), isFalse);
    });

    test('a missing platform backend counts as granted', () async {
      expect(await scheduler.requestPermission(), isTrue);
    });

    test('notificationsEnabled reads the android state', () async {
      final android = _MockAndroid();
      plugin.backend = android;
      when(android.areNotificationsEnabled()).thenAnswer((_) async => false);

      expect(await scheduler.notificationsEnabled(), isFalse);
    });

    test('canScheduleExact reads the android exact-alarm state', () async {
      final android = _MockAndroid();
      plugin.backend = android;
      when(
        android.canScheduleExactNotifications(),
      ).thenAnswer((_) async => true);

      expect(await scheduler.canScheduleExact(), isTrue);
    });

    test('requestExactPermission asks android for the grant', () async {
      final android = _MockAndroid();
      plugin.backend = android;
      when(
        android.requestExactAlarmsPermission(),
      ).thenAnswer((_) async => true);

      expect(await scheduler.requestExactPermission(), isTrue);
    });

    test('exact alarms are unavailable without an android backend', () async {
      expect(await scheduler.canScheduleExact(), isFalse);
      expect(await scheduler.requestExactPermission(), isFalse);
    });
  });
}
