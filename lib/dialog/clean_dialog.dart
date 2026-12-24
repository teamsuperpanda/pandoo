import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';

class CleanDialog extends StatelessWidget {
  const CleanDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Semantics(header: true, child: Text(context.l10n.cleanCompleted)),
      content: Text(
        context.l10n.cleanConfirmation,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      actions: [
        Semantics(
          button: true,
          label: context.l10n.cancel,
          child: TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.cancel),
          ),
        ),
        Semantics(
          button: true,
          label: context.l10n.archive,
          child: TextButton(
            onPressed: () => Navigator.pop(context, true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: Text(context.l10n.archive),
          ),
        ),
      ],
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
    );
  }
}
