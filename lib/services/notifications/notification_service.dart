import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/local_notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/storage_service.dart';

/// Owns the app's due-date reminders: which items get one, and routing a tap
/// back to its list. A failed backend call never breaks the edit it follows.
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

  /// Declined this session, so a timed save does not ask again.
  bool get permissionDeclined => _permissionDeclined;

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

  Future<bool> canScheduleExact() async {
    try {
      return await _scheduler.canScheduleExact();
    } on Object catch (error) {
      debugPrint('NotificationService exact alarm check failed: $error');
      return false;
    }
  }

  Future<bool> requestExactPermission() async {
    try {
      return await _scheduler.requestExactPermission();
    } on Object catch (error) {
      debugPrint('NotificationService exact alarm request failed: $error');
      return false;
    }
  }

  Future<void> openSettings() async {
    try {
      await _scheduler.openSettings();
    } on Object catch (error) {
      debugPrint('NotificationService openSettings failed: $error');
    }
  }

  bool shouldNotify(TodoItem item) {
    final dueAt = item.dueDate;
    return item.hasDueTime &&
        !item.isCompleted &&
        !item.isArchived &&
        dueAt != null &&
        dueAt.isAfter(_now()) &&
        !dueAt.isAfter(_now().add(reminderWindow));
  }

  ItemDueNotification _notificationFor(String listName, TodoItem item) =>
      ItemDueNotification(
        itemId: item.id,
        listName: listName,
        title: listName,
        body: item.text,
        dueAt: item.dueDate!,
      );

  /// Replaces [item]'s reminder, or cancels it when none is earned.
  Future<void> syncItem({
    required String listName,
    required TodoItem item,
  }) async {
    try {
      if (!shouldNotify(item)) {
        await _scheduler.cancel(notificationIdForItem(item.id));
        return;
      }
      await _scheduler.schedule(_notificationFor(listName, item));
    } on Object catch (error) {
      debugPrint('NotificationService syncItem failed: $error');
    }
  }

  /// Re-arms the rolling window: the soonest [maxPendingNotifications] items
  /// due within [reminderWindow], soonest first, and cancels reminders for
  /// anything that fell out of it. iOS silently drops pending notifications
  /// past its 64 cap, so the cap is applied here rather than left to it.
  Future<void> syncWindow() async {
    try {
      final due = <({String listName, TodoItem item})>[];
      final outside = <String>[];
      for (final list in StorageService().getAllLists()) {
        for (final item in list.items) {
          final dueAt = item.dueDate;
          if (!shouldNotify(item)) {
            if (dueAt != null) outside.add(item.id);
            continue;
          }
          due.add((listName: list.name, item: item));
        }
      }
      due.sort((a, b) => a.item.dueDate!.compareTo(b.item.dueDate!));
      final kept = due.take(maxPendingNotifications).toList();
      for (final entry in due.skip(maxPendingNotifications)) {
        outside.add(entry.item.id);
      }
      for (final id in outside) {
        await _scheduler.cancel(notificationIdForItem(id));
      }
      for (final entry in kept) {
        await _scheduler.schedule(_notificationFor(entry.listName, entry.item));
      }
    } on Object catch (error) {
      debugPrint('NotificationService syncWindow failed: $error');
    }
  }

  /// Re-syncs every item so a rename moves each reminder's list name.
  Future<void> syncList(ListModel list) async {
    for (final item in list.items) {
      await syncItem(listName: list.name, item: item);
    }
  }

  /// Sweeps every stored item once per launch, so items that predate reminders
  /// (an upgrade, an import or a restore) get one without being edited again.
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
