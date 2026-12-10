import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/local_notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/storage_service.dart';

/// Owns the app's due-date reminders: which items get one, and routing a tap
/// back to its list.
///
/// Notification failures are best effort and never break the item edit they
/// follow, so every backend call is guarded.
class NotificationService {
  factory NotificationService() => _instance;

  NotificationService.withScheduler(this._scheduler, {DateTime Function()? now})
    : _now = now ?? DateTime.now;

  static NotificationService _instance = NotificationService.withScheduler(
    LocalNotificationScheduler(),
  );

  @visibleForTesting
  static NotificationService get overrideInstance => _instance;

  @visibleForTesting
  static set overrideInstance(NotificationService instance) =>
      _instance = instance;

  final NotificationScheduler _scheduler;
  final DateTime Function() _now;
  StreamSubscription<String>? _taps;
  bool _permissionDeclined = false;

  /// Whether the user has declined the reminder prompt this session, so a
  /// timed save does not ask again. Settings can still offer it.
  bool get permissionDeclined => _permissionDeclined;

  /// Records a declined prompt or a denied permission.
  void markPermissionDeclined() => _permissionDeclined = true;

  /// Initialises the backend; does not prompt for permission.
  Future<void> init() async {
    try {
      await _scheduler.initialize();
    } on Object catch (error) {
      debugPrint('NotificationService init failed: $error');
    }
  }

  Future<bool> requestPermission() async {
    try {
      return await _scheduler.requestPermission();
    } on Object catch (error) {
      debugPrint('NotificationService permission request failed: $error');
      return true;
    }
  }

  Future<bool> notificationsEnabled() async {
    try {
      return await _scheduler.notificationsEnabled();
    } on Object catch (error) {
      debugPrint('NotificationService permission check failed: $error');
      return true;
    }
  }

  Future<void> openSettings() async {
    try {
      await _scheduler.openSettings();
    } on Object catch (error) {
      debugPrint('NotificationService openSettings failed: $error');
    }
  }

  /// Whether [item] earns a reminder: open, timed and still ahead.
  bool shouldNotify(TodoItem item) {
    final dueAt = item.dueDate;
    return item.hasDueTime &&
        !item.isCompleted &&
        !item.isArchived &&
        dueAt != null &&
        dueAt.isAfter(_now());
  }

  /// Replaces whatever reminder [item] held with the one it now earns, or
  /// cancels it when it has none.
  Future<void> syncItem({
    required String listName,
    required TodoItem item,
  }) async {
    try {
      if (!shouldNotify(item)) {
        await _scheduler.cancel(notificationIdForItem(item.id));
        return;
      }
      await _scheduler.schedule(
        ItemDueNotification(
          itemId: item.id,
          listName: listName,
          title: listName,
          body: item.text,
          dueAt: item.dueDate!,
        ),
      );
    } on Object catch (error) {
      debugPrint('NotificationService syncItem failed: $error');
    }
  }

  /// Re-syncs every item in [list], so a rename moves each reminder's list
  /// name and payload.
  Future<void> syncList(ListModel list) async {
    for (final item in list.items) {
      await syncItem(listName: list.name, item: item);
    }
  }

  /// Sweeps every stored item once per launch, so an item that already had a
  /// due time before reminders existed (an upgrade, an import or a restore)
  /// gets one without being edited again.
  Future<void> syncAll() async {
    try {
      for (final list in StorageService().getAllLists()) {
        await syncList(list);
      }
    } on Object catch (error) {
      debugPrint('NotificationService syncAll failed: $error');
    }
  }

  Future<void> cancelItem(String itemId) async {
    try {
      await _scheduler.cancel(notificationIdForItem(itemId));
    } on Object catch (error) {
      debugPrint('NotificationService cancelItem failed: $error');
    }
  }

  /// Routes tapped notifications through the same handler as `pandoo://` links.
  void attach(DeepLinkService links) {
    unawaited(_taps?.cancel());
    _taps = _scheduler.taps.listen((payload) {
      final uri = Uri.tryParse(payload);
      if (uri != null) unawaited(links.handleUri(uri));
    });
  }

  /// Handles a notification that launched a cold start, if any.
  Future<void> deliverLaunchTap(DeepLinkService links) async {
    try {
      final payload = await _scheduler.takeLaunchPayload();
      final uri = payload == null ? null : Uri.tryParse(payload);
      if (uri != null) await links.handleUri(uri);
    } on Object catch (error) {
      debugPrint('NotificationService launch tap failed: $error');
    }
  }

  Future<void> dispose() async {
    await _taps?.cancel();
    _taps = null;
  }
}
