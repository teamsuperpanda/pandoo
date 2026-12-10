import 'dart:async';

import 'package:pandoo/services/notifications/notification_scheduler.dart';

/// In-memory [NotificationScheduler]: no device or platform channel needed.
class FakeNotificationScheduler implements NotificationScheduler {
  final List<ItemDueNotification> scheduled = [];
  final List<int> cancelled = [];
  final StreamController<String> _taps = StreamController<String>.broadcast();

  bool initialized = false;
  bool permissionGranted = true;
  bool enabled = true;
  bool exactAllowed = false;
  bool exactPermissionRequested = false;
  bool settingsOpened = false;
  String? launchPayload;

  @override
  Stream<String> get taps => _taps.stream;

  @override
  Future<void> initialize() async => initialized = true;

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<bool> canScheduleExact() async => exactAllowed;

  @override
  Future<bool> requestExactPermission() async {
    exactPermissionRequested = true;
    return exactAllowed;
  }

  @override
  Future<bool> notificationsEnabled() async => enabled;

  @override
  Future<void> schedule(ItemDueNotification notification) async =>
      scheduled.add(notification);

  @override
  Future<void> cancel(int id) async => cancelled.add(id);

  @override
  Future<void> openSettings() async => settingsOpened = true;

  @override
  Future<String?> takeLaunchPayload() async => launchPayload;

  /// Simulates the user tapping a delivered notification.
  void tap(String payload) => _taps.add(payload);

  Future<void> dispose() => _taps.close();
}
