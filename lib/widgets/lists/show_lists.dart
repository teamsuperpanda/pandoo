import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

class ShowLists extends StatefulWidget {
  const ShowLists({this.onOpenList, super.key});

  /// Opens a list in place instead of pushing its detail screen. Set by the
  /// two-pane layout, where the detail screen already sits beside the list.
  final ValueChanged<String>? onOpenList;

  @override
  State<ShowLists> createState() => ShowListsState();
}

class ShowListsState extends State<ShowLists> {
  final StorageService _storage = StorageService();

  void _showPinnedBoundaryMessage() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(context.l10n.pinnedBoundaryMessage)),
      );
  }

  Future<void> _move(int oldIndex, int newIndex) async {
    final result = await _storage.reorderLists(oldIndex, newIndex);
    if (result is StorageFailure) {
      if (!mounted) return;
      showErrorSnackBar(
        context,
        title: context.l10n.storageErrorTitle,
        message: context.l10n.storageErrorMessage,
      );
    }
  }

  Future<void> _customize(ListModel list) async {
    final selection = await showDialog<ListStyleSelection>(
      context: context,
      builder: (context) =>
          ListStyleDialog(initialIcon: list.icon, initialColor: list.color),
    );
    if (selection == null) return;
    final result = await _storage.setListStyle(
      list.name,
      icon: selection.icon,
      color: selection.color,
    );
    if (result is StorageFailure && mounted) {
      showErrorSnackBar(
        context,
        title: context.l10n.storageErrorTitle,
        message: context.l10n.storageErrorMessage,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<ListModel>>(
      valueListenable: _storage.getBoxNotifier(),
      builder: (context, box, _) {
        final lists = _storage.getAllLists();
        final pinnedCount = lists.where((list) => list.pinned).length;

        return ReorderableListView.builder(
          buildDefaultDragHandles: false,
          itemCount: lists.length,
          onReorderItem: (oldIndex, newIndex) async {
            if (oldIndex < pinnedCount || newIndex < pinnedCount) {
              _showPinnedBoundaryMessage();
              return;
            }
            await _move(oldIndex, newIndex);
          },
          itemBuilder: (context, index) {
            final list = lists[index];
            final visibleItems = list.items.where((item) => !item.isArchived);
            final totalItems = visibleItems.length;
            final completedItems = visibleItems
                .where((item) => item.isCompleted)
                .length;
            final archivedCount = list.items.length - totalItems;
            // Pinned lists are sorted first, so a non-pinned card can move up
            // only while the card above it is unpinned too.
            final canMoveUp = !list.pinned && index > pinnedCount;
            final canMoveDown = !list.pinned && index < lists.length - 1;
            return ListCard(
              key: ValueKey(list.name),
              title: list.name,
              heroTag: list.id,
              icon: list.icon,
              color: list.color,
              onCustomize: () => _customize(list),
              itemCount: totalItems,
              completedCount: completedItems,
              archivedCount: archivedCount,
              index: index,
              pinned: list.pinned,
              onMoveUp: canMoveUp ? () => _move(index, index - 1) : null,
              onMoveDown: canMoveDown ? () => _move(index, index + 2) : null,
              onTap: () {
                final onOpenList = widget.onOpenList;
                if (onOpenList != null) {
                  onOpenList(list.name);
                  return;
                }
                Navigator.push(
                  context,
                  MaterialPageRoute<DetailScreen>(
                    builder: (context) =>
                        DetailScreen(listTitle: list.name, heroTag: list.id),
                    settings: RouteSettings(name: '/detail/${list.name}'),
                  ),
                );
              },
              onDelete: () async {
                final removed = _storage.getList(list.name);
                final deleteResult = await _storage.deleteList(list.name);
                if (deleteResult is StorageFailure) {
                  if (!mounted) return;
                  showErrorSnackBar(
                    this.context,
                    title: this.context.l10n.storageErrorTitle,
                    message: this.context.l10n.storageErrorMessage,
                  );
                  return;
                }
                if (removed != null) {
                  final notifications = NotificationService();
                  for (final item in removed.items) {
                    await notifications.cancelItem(item.id);
                  }
                }
                unawaited(HapticFeedback.mediumImpact());
                if (!mounted || removed == null) return;
                setState(() {});
                final l10n = this.context.l10n;
                ScaffoldMessenger.of(this.context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      duration: const Duration(seconds: 5),
                      content: Text(l10n.listDeleted),
                      action: SnackBarAction(
                        label: l10n.undo,
                        onPressed: () async {
                          final restoreResult = await _storage.restoreList(
                            removed,
                          );
                          if (restoreResult is StorageFailure) {
                            if (!mounted) return;
                            showErrorSnackBar(
                              this.context,
                              title: this.context.l10n.storageErrorTitle,
                              message: this.context.l10n.storageErrorMessage,
                            );
                            return;
                          }
                          if (mounted) setState(() {});
                        },
                      ),
                    ),
                  );
              },
              onRename: (newName) async {
                final l10n = context.l10n;
                final result = await _storage.renameList(list.name, newName);
                if (!mounted) return;
                switch (result) {
                  case StorageFailure():
                    showErrorSnackBar(
                      this.context,
                      title: l10n.storageErrorTitle,
                      message: l10n.storageErrorMessage,
                    );
                  case StorageRejected():
                    showErrorSnackBar(
                      this.context,
                      title: l10n.listExists,
                      message: l10n.listExistsMessage(newName),
                    );
                  case StorageSuccess():
                    await NotificationService().syncWindow();
                }
              },
            );
          },
        );
      },
    );
  }
}
