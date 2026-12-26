import 'dart:async';

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/dialog/list_due_date.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/haptics.dart';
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
    showAppSnackBar(context, message: context.l10n.pinnedBoundaryMessage);
  }

  Future<void> _move(int oldIndex, int newIndex) async {
    final result = await _storage.reorderLists(oldIndex, newIndex);
    if (result is StorageFailure) {
      if (!mounted) return;
      showErrorSnackBar(context, message: context.l10n.storageErrorMessage);
    }
  }

  Future<void> _customize(ListModel list) async {
    final selection = await showDialog<ListStyleSelection>(
      context: context,
      builder: (context) => ListStyleDialog(initialColor: list.color),
    );
    if (selection == null) return;
    final result = await _storage.setListColor(list.name, selection.color);
    if (result is StorageFailure && mounted) {
      showErrorSnackBar(context, message: context.l10n.storageErrorMessage);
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
            return ReorderableDelayedDragStartListener(
              key: ValueKey(list.name),
              index: index,
              enabled: !list.pinned,
              child: ListCard(
                title: list.name,
                heroTag: list.id,
                color: list.color,
                dueDate: list.dueDate,
                hasDueTime: list.hasDueTime,
                onCustomize: () => _customize(list),
                onDueDate: () => unawaited(editListDueDate(context, list)),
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
                      message: this.context.l10n.storageErrorMessage,
                    );
                    return;
                  }
                  if (removed != null) {
                    await NotificationService().cancelList(removed.id);
                  }
                  lightHaptic();
                  if (!mounted || removed == null) return;
                  setState(() {});
                  final l10n = this.context.l10n;
                  showAppSnackBar(
                    this.context,
                    message: l10n.listDeleted,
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
                            message: this.context.l10n.storageErrorMessage,
                          );
                          return;
                        }
                        await NotificationService().syncWindow();
                        if (mounted) setState(() {});
                      },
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
                        message: l10n.storageErrorMessage,
                      );
                    case StorageRejected():
                      showErrorSnackBar(
                        this.context,
                        message: l10n.listExistsMessage(newName),
                      );
                    case StorageSuccess():
                      await NotificationService().syncWindow();
                  }
                },
              ),
            );
          },
        );
      },
    );
  }
}
