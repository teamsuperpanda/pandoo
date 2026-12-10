import 'dart:async';

import 'package:pandoo/core/deep_link.dart';

/// A reminder to show when one item's due time arrives.
class ItemDueNotification {
  const ItemDueNotification({
    required this.itemId,
    required this.listName,
    required this.title,
    required this.body,
    required this.dueAt,
  });

  final String itemId;
  final String listName;

  final String title;
  final String body;
  final DateTime dueAt;

  /// The platform id, stable across restarts so a stale reminder can be
  /// cancelled after the app relaunches.
  int get id => notificationIdForItem(itemId);

  /// `pandoo://list/<name>`, so a tap reuses the deep link routing.
  String get payload => Uri(
    scheme: deepLinkScheme,
    host: 'list',
    pathSegments: [listName],
  ).toString();
}

/// A stable 31-bit notification id for [itemId].
///
/// `String.hashCode` is not stable between process runs, so a cancel after a
/// restart would miss the reminder it scheduled. FNV-1a is.
int notificationIdForItem(String itemId) {
  var hash = 0x811c9dc5;
  for (final unit in itemId.codeUnits) {
    hash ^= unit;
    hash = (hash * 0x01000193) & 0xFFFFFFFF;
  }
  return hash & 0x7FFFFFFF;
}

/// Everything the app needs from the notification backend.
abstract class NotificationScheduler {
  Future<void> initialize();

  Future<bool> requestPermission();

  Future<bool> notificationsEnabled();

  Future<void> schedule(ItemDueNotification notification);

  Future<void> cancel(int id);

  Future<void> openSettings();

  Stream<String> get taps;

  Future<String?> takeLaunchPayload();
}
