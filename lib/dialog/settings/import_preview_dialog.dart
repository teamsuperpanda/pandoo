import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/backup_service.dart';

/// Shows what an import would change and returns the chosen
/// [BackupImportMode], or null when the user cancels.
class ImportPreviewDialog extends StatelessWidget {
  const ImportPreviewDialog({super.key, required this.preview});

  final BackupImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.importPreviewTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.importPreviewMessage(
                preview.newLists + preview.replacedLists,
                preview.newItems + preview.replacedItems,
                preview.newLists,
                preview.replacedLists,
                preview.newItems,
                preview.replacedItems,
              ),
            ),
            const SizedBox(height: 12),
            Text(l10n.importReplaceHint),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, BackupImportMode.merge),
          child: Text(l10n.importMerge),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, BackupImportMode.replace),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          ),
          child: Text(l10n.importReplace),
        ),
      ],
    );
  }
}
