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
    final now = _now();
    return item.hasDueTime &&
        !item.isCompleted &&
        !item.isArchived &&
        dueAt != null &&
        dueAt.isAfter(now) &&
        !dueAt.isAfter(now.add(reminderWindow));
  }

  ItemDueNotification _notificationFor(String listName, TodoItem item) =>
      ItemDueNotification(
        itemId: item.id,
        listName: listName,
        title: listName,
        body: item.text,
        dueAt: item.dueDate!,
      );

  /// Re-arms the rolling window: the soonest [maxPendingNotifications] items
  /// due within [reminderWindow], soonest first, and cancels reminders for
  /// anything that fell out of it. Every reminder path - app start, resume, an
  /// import, an item edit or a list rename - lands here, so the 64 cap has one
  /// owner. iOS silently drops pending notifications past that cap.
  Future<void> syncWindow() async {
    try {
      final due = <({String listName, TodoItem item})>[];
      // Not earned: an earlier edit may have armed a reminder that the item no
      // longer deserves (completed, archived, past, out of range, or its due
      // date cleared), so everything not kept below is cancelled.
      final notEligible = <String>[];
      for (final list in StorageService().getAllLists()) {
        for (final item in list.items) {
          if (shouldNotify(item)) {
            due.add((listName: list.name, item: item));
          } else {
            notEligible.add(item.id);
          }
        }
      }
      due.sort((a, b) => a.item.dueDate!.compareTo(b.item.dueDate!));
      final kept = due.take(maxPendingNotifications).toList();
      // Past the cap: the OS would evict these itself, and not necessarily the
      // ones kept above, so drop them here to keep the armed set in step.
      final overCap = due
          .skip(maxPendingNotifications)
          .map((entry) => entry.item.id);
      for (final id in [...notEligible, ...overCap]) {
        await _cancelQuietly(notificationIdForItem(id));
      }
      // One platform read for the whole sweep instead of one per reminder.
      final exact = await canScheduleExact();
      for (final entry in kept) {
        await _scheduleQuietly(
          _notificationFor(entry.listName, entry.item),
          exact: exact,
        );
      }
    } on Object catch (error) {
      debugPrint('NotificationService syncWindow failed: $error');
    }
  }

  /// One failing platform call must not abandon the rest of the sweep.
  Future<void> _cancelQuietly(int id) async {
    try {
      await _scheduler.cancel(id);
    } on Object catch (error) {
      debugPrint('NotificationService cancel failed: $error');
    }
  }

  Future<void> _scheduleQuietly(
    ItemDueNotification notification, {
    required bool exact,
  }) async {
    try {
      await _scheduler.schedule(notification, exact: exact);
    } on Object catch (error) {
      debugPrint('NotificationService schedule failed: $error');
    }
  }

  Future<void> cancelItem(String itemId) =>
      _cancelQuietly(notificationIdForItem(itemId));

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
