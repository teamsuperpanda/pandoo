import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/local_notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/storage_service.dart';

/// Owns the app's due-date reminders: which lists get one, and routing a tap
/// back to the list. A failed backend call never breaks the edit it follows.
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
  Future<void>? _tail;

  /// Declined this session, so a timed save does not ask again.
  bool get permissionDeclined => _permissionDeclined;

  void markPermissionDeclined() => _permissionDeclined = true;

  /// Initialises the backend; does not prompt for permission.
  Future<void> init() async {
    try {
      await _scheduler.initialize();
      await _cancelLegacyItemReminders();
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

  bool shouldNotify(ListModel list) {
    final dueAt = list.dueDate;
    final now = _now();
    return list.hasDueTime &&
        dueAt != null &&
        list.items.any((item) => !item.isCompleted && !item.isArchived) &&
        dueAt.isAfter(now) &&
        !dueAt.isAfter(now.add(reminderWindow));
  }

  DueNotification _notificationFor(ListModel list) {
    final open = [
      for (final item in list.items)
        if (!item.isCompleted && !item.isArchived) item.text,
    ];
    return DueNotification(
      listId: list.id,
      listName: list.name,
      title: list.name,
      body: open.join(', '),
      dueAt: list.dueDate!,
    );
  }

  /// One refresh at a time, so each pass reads storage after the previous one
  /// finished and the newest state is applied last. An idle pass starts
  /// synchronously, as callers expect.
  Future<void> _enqueue(Future<void> Function() action) async {
    final previous = _tail;
    final done = Completer<void>();
    final next = done.future;
    _tail = next;
    try {
      if (previous != null) await previous;
      await action();
    } on Object catch (error) {
      debugPrint('NotificationService queued pass failed: $error');
    } finally {
      done.complete();
      if (identical(_tail, next)) _tail = null;
    }
  }

  /// Re-arms the rolling window: the soonest [maxPendingNotifications] lists
  /// due within [reminderWindow], soonest first, and cancels reminders for
  /// anything that fell out of it. Every reminder path - app start, resume, an
  /// import, or a list edit - lands here, so the 64 cap has one owner. iOS
  /// silently drops pending notifications past that cap.
  Future<void> syncWindow() => _enqueue(_syncWindowPass);

  Future<void> _syncWindowPass() async {
    try {
      final due = <ListModel>[];
      // Not earned: an earlier edit may have armed a reminder that the list no
      // longer deserves (past, out of range, or its due date cleared), so
      // everything not kept below is cancelled.
      final notEligible = <String>[];
      for (final list in StorageService().getAllLists()) {
        if (shouldNotify(list)) {
          due.add(list);
        } else {
          notEligible.add(list.id);
        }
      }
      due.sort((a, b) => a.dueDate!.compareTo(b.dueDate!));
      final kept = due.take(maxPendingNotifications).toList();
      // Past the cap: the OS would evict these itself, and not necessarily the
      // ones kept above, so drop them here to keep the armed set in step.
      final overCap = due.skip(maxPendingNotifications).map((list) => list.id);
      final desired = {for (final list in kept) notificationIdForList(list.id)};
      // A removed list is gone from storage, so its pending id is only visible
      // through the platform.
      final stale = (await _pendingIdsQuietly()).difference(desired);
      final toCancel = <int>{
        for (final id in [...notEligible, ...overCap])
          notificationIdForList(id),
        ...stale,
      };
      for (final id in toCancel) {
        await _cancelQuietly(id);
      }
      // One platform read for the whole sweep instead of one per reminder.
      final exact = await canScheduleExact();
      for (final list in kept) {
        await _scheduleQuietly(_notificationFor(list), exact: exact);
      }
    } on Object catch (error) {
      debugPrint('NotificationService syncWindow failed: $error');
    }
  }

  Future<Set<int>> _pendingIdsQuietly() async {
    try {
      return await _scheduler.pendingNotificationIds();
    } on Object catch (error) {
      debugPrint('NotificationService pending query failed: $error');
      return const {};
    }
  }

  /// One failing platform call must not abandon the rest of the sweep.
  Future<bool> _cancelQuietly(int id) async {
    try {
      await _scheduler.cancel(id);
      return true;
    } on Object catch (error) {
      debugPrint('NotificationService cancel failed: $error');
      return false;
    }
  }

  /// A pre-3.0 reminder was scheduled per item, so an upgrade must drop those
  /// ids once before list reminders take over. Any failure leaves the flag
  /// unset so a later init retries.
  Future<void> _cancelLegacyItemReminders() async {
    final storage = StorageService();
    if (storage.legacyItemRemindersSwept) return;
    var allCancelled = true;
    for (final list in storage.getAllLists()) {
      for (final item in list.items) {
        if (!await _cancelQuietly(notificationIdForItem(item.id))) {
          allCancelled = false;
        }
      }
    }
    if (!allCancelled) return;
    try {
      await storage.markLegacyItemRemindersSwept();
    } on Object catch (error) {
      debugPrint('NotificationService legacy sweep failed: $error');
    }
  }

  Future<void> _scheduleQuietly(
    DueNotification notification, {
    required bool exact,
  }) async {
    try {
      await _scheduler.schedule(notification, exact: exact);
    } on Object catch (error) {
      debugPrint('NotificationService schedule failed: $error');
    }
  }

  Future<void> cancelList(String listId) => _enqueue(() async {
    await _cancelQuietly(notificationIdForList(listId));
  });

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
