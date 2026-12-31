import 'dart:async';

import 'package:pandoo/core/deep_link.dart';

/// A reminder to show when a list's due time arrives.
class DueNotification {
  const DueNotification({
    required this.listId,
    required this.listName,
    required this.title,
    required this.body,
    required this.dueAt,
  });

  final String listId;
  final String listName;

  final String title;
  final String body;
  final DateTime dueAt;

  /// The platform id, stable across restarts so a stale reminder can be
  /// cancelled after the app relaunches.
  int get id => notificationIdForList(listId);

  /// `pandoo://list/<name>`, so a tap reuses the deep link routing.
  String get payload => Uri(
    scheme: deepLinkScheme,
    host: 'list',
    pathSegments: [listName],
  ).toString();
}

/// A stable 31-bit notification id for [listId].
///
/// `String.hashCode` is not stable between process runs, so a cancel after a
/// restart would miss the reminder it scheduled. FNV-1a is.
int notificationIdForList(String listId) => _notificationId(listId);

/// The id a pre-3.0 install used for an item reminder. Kept so an upgrade can
/// cancel reminders that are still pending under the old id.
int notificationIdForItem(String itemId) => _notificationId(itemId);

int _notificationId(String id) {
  var hash = 0x811c9dc5;
  for (final unit in id.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash & 0x7FFFFFFF;
}

/// iOS keeps only the 64 soonest pending notifications per app, so the window
/// never schedules more than this.
const int maxPendingNotifications = 64;

/// Reminders are only scheduled this far ahead. The window is re-armed on each
/// open, so a list due later still gets a reminder once it comes into range.
const Duration reminderWindow = Duration(days: 14);

/// Everything the app needs from the notification backend.
abstract class NotificationScheduler {
  Future<void> initialize();

  Future<bool> requestPermission();

  /// Whether the platform can deliver exact alarms. Android denies this by
  /// default on API 31+, so a sweep reads it once and passes the answer to
  /// [schedule], which falls back to inexact when it is false.
  Future<bool> canScheduleExact();

  /// Asks Android for the exact-alarm permission; a no-op elsewhere.
  Future<bool> requestExactPermission();

  Future<bool> notificationsEnabled();

  /// [exact] is [canScheduleExact]'s answer for the sweep this reminder
  /// belongs to, so a batch costs one platform read rather than one each.
  Future<void> schedule(DueNotification notification, {required bool exact});

  Future<void> cancel(int id);

  /// Ids the platform still holds as pending, so a sweep can cancel reminders
  /// whose list is no longer in storage.
  Future<Set<int>> pendingNotificationIds();

  Future<void> openSettings();

  Stream<String> get taps;

  Future<String?> takeLaunchPayload();
}
