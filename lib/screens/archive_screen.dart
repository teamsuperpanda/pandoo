import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/haptics.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

/// Archived items of one list, with restore and permanent delete.
class ArchiveScreen extends StatelessWidget {
  const ArchiveScreen({required this.listTitle, super.key});

  final String listTitle;

  StorageService get _storage => StorageService();

  Future<void> _restore(BuildContext context, TodoItem item) async {
    final result = await _storage.setItemArchived(
      listTitle,
      item.id,
      archived: false,
    );
    if (result is StorageFailure) {
      if (context.mounted) _showStorageError(context);
      return;
    }
    await NotificationService().syncWindow();
  }

  Future<void> _delete(BuildContext context, TodoItem item) async {
    final l10n = context.l10n;
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Semantics(header: true, child: Text(l10n.permanentDelete)),
            content: Text(
              l10n.permanentDeleteConfirmation(item.text),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: Text(l10n.permanentDelete),
              ),
            ],
          ),
        ) ??
        false;
    if (!confirmed || !context.mounted) return;
    final result = await _storage.deleteItemFromList(listTitle, item.id);
    if (result is StorageFailure) {
      if (context.mounted) _showStorageError(context);
      return;
    }
    await NotificationService().syncWindow();
    lightHaptic();
  }

  void _showStorageError(BuildContext context) {
    showErrorSnackBar(context, message: context.l10n.storageErrorMessage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.archive)),
      body: SafeArea(
        child: ContentWidth(
          child: ValueListenableBuilder<Box<ListModel>>(
            valueListenable: _storage.getBoxNotifier(),
            builder: (context, box, _) {
              final list = _storage.getList(listTitle);
              final archived =
                  list?.items.where((item) => item.isArchived).toList() ??
                  const <TodoItem>[];
              if (archived.isEmpty) {
                return EmptyState(
                  icon: Icons.archive_outlined,
                  title: context.l10n.archiveEmpty,
                );
              }
              return ListView.builder(
                itemCount: archived.length,
                itemBuilder: (context, index) {
                  final item = archived.elementAt(index);
                  return ListTile(
                    title: Text(
                      item.text,
                      style: const TextStyle(
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.unarchive_outlined),
                          tooltip: context.l10n.restore,
                          onPressed: () => unawaited(_restore(context, item)),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_outline),
                          tooltip: context.l10n.delete,
                          onPressed: () => unawaited(_delete(context, item)),
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
