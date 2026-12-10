import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Explains why Pandoo wants to notify before the OS prompt appears.
///
/// Returns true when the user chooses to turn notifications on. The caller
/// requests permission and falls back to the OS settings when it is denied.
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
