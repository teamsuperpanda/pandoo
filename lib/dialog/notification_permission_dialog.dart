import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/notifications/notification_service.dart';

/// Explains why Pandoo wants to notify before the OS prompt appears.
class NotificationPermissionDialog extends StatelessWidget {
  const NotificationPermissionDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Semantics(
        header: true,
        child: Text(context.l10n.notificationPermissionTitle),
      ),
      content: Text(
        context.l10n.notificationPermissionMessage,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(context.l10n.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(context.l10n.notificationPermissionAction),
        ),
      ],
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    );
  }
}

/// Shows the explanation, requests the permission and falls back to the OS
/// settings when denied. A decline is remembered so timed saves stop asking.
Future<bool> promptForNotificationPermission(BuildContext context) async {
  final notifications = NotificationService();
  if (await notifications.notificationsEnabled()) return true;
  if (!context.mounted) return false;
  final turnOn = await showDialog<bool>(
    context: context,
    builder: (_) => const NotificationPermissionDialog(),
  );
  if (turnOn != true) {
    notifications.markPermissionDeclined();
    return false;
  }
  if (await notifications.requestPermission()) {
    if (!await notifications.canScheduleExact()) {
      await notifications.requestExactPermission();
    }
    return true;
  }
  notifications.markPermissionDeclined();
  await notifications.openSettings();
  return false;
}
