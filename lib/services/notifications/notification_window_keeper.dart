import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';

/// Re-arms the rolling reminder window when the app returns to the foreground.
///
/// A resume can happen days after the window was last armed, so reminders for
/// items that have since come into range would otherwise wait for the next
/// edit.
class NotificationWindowKeeper extends StatefulWidget {
  const NotificationWindowKeeper({
    required this.child,
    this.service,
    super.key,
  });

  final Widget child;

  /// Overrides the singleton in tests.
  final NotificationService? service;

  @override
  State<NotificationWindowKeeper> createState() =>
      _NotificationWindowKeeperState();
}

class _NotificationWindowKeeperState extends State<NotificationWindowKeeper>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) return;
    unawaited(_rearm());
  }

  /// The app runs no background work, so a repeat that lapsed while it was
  /// closed is only rolled forward here, on resume, and the next occurrence it
  /// creates is armed by the same sweep.
  Future<void> _rearm() async {
    final rollResult = await StorageService().rollOverdueRecurringItems();
    if (rollResult case StorageFailure(:final error)) {
      debugPrint('Recurring rollover failed: $error');
    }
    await (widget.service ?? NotificationService()).syncWindow();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
