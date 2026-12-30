import 'dart:async';

import 'package:pandoo/services/notifications/notification_scheduler.dart';

/// In-memory [NotificationScheduler]: no device or platform channel needed.
class FakeNotificationScheduler implements NotificationScheduler {
  final List<DueNotification> scheduled = [];
  final List<bool> scheduledExact = [];
  final List<int> cancelled = [];
  final Set<int> pending = <int>{};
  final StreamController<String> _taps = StreamController<String>.broadcast();

  bool initialized = false;
  bool permissionGranted = true;
  bool enabled = true;
  bool exactAllowed = false;
  int exactChecks = 0;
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
  Future<bool> canScheduleExact() async {
    exactChecks++;
    return exactAllowed;
  }

  @override
  Future<bool> requestExactPermission() async {
    exactPermissionRequested = true;
    return exactAllowed;
  }

  @override
  Future<bool> notificationsEnabled() async => enabled;

  @override
  Future<void> schedule(
    DueNotification notification, {
    required bool exact,
  }) async {
    scheduled.add(notification);
    scheduledExact.add(exact);
    pending.add(notification.id);
  }

  @override
  Future<void> cancel(int id) async {
    cancelled.add(id);
    pending.remove(id);
  }

  @override
  Future<Set<int>> pendingNotificationIds() async => Set.of(pending);

  @override
  Future<void> openSettings() async => settingsOpened = true;

  @override
  Future<String?> takeLaunchPayload() async => launchPayload;

  /// Simulates the user tapping a delivered notification.
  void tap(String payload) => _taps.add(payload);

  Future<void> dispose() => _taps.close();
}
