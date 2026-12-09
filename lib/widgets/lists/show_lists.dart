import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

class ShowLists extends StatefulWidget {
  const ShowLists({super.key});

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
    try {
      await _storage.reorderLists(oldIndex, newIndex);
    } on Object {
      if (!mounted) return;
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
            await _storage.reorderLists(oldIndex, newIndex);
          },
          itemBuilder: (context, index) {
            final list = lists[index];
            final visibleItems = list.items.where((item) => !item.isArchived);
            final totalItems = visibleItems.length;
            final completedItems = visibleItems
                .where((item) => item.isCompleted)
                .length;
            // Pinned lists are sorted first, so a non-pinned card can move up
            // only while the card above it is unpinned too.
            final canMoveUp = !list.pinned && index > pinnedCount;
            final canMoveDown = !list.pinned && index < lists.length - 1;
            return ListCard(
              key: ValueKey(list.name),
              title: list.name,
              heroTag: list.id,
              itemCount: totalItems,
              completedCount: completedItems,
              index: index,
              pinned: list.pinned,
              onMoveUp: canMoveUp ? () => _move(index, index - 1) : null,
              onMoveDown: canMoveDown ? () => _move(index, index + 2) : null,
              onTap: () {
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
                try {
                  await _storage.deleteList(list.name);
                } on Object {
                  if (!mounted) return;
                  showErrorSnackBar(
                    this.context,
                    title: this.context.l10n.storageErrorTitle,
                    message: this.context.l10n.storageErrorMessage,
                  );
                  return;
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
                          try {
                            await _storage.restoreList(removed);
                            if (mounted) setState(() {});
                          } on Object {
                            if (!mounted) return;
                            showErrorSnackBar(
                              this.context,
                              title: this.context.l10n.storageErrorTitle,
                              message: this.context.l10n.storageErrorMessage,
                            );
                          }
                        },
                      ),
                    ),
                  );
              },
              onRename: (newName) async {
                final l10n = context.l10n;
                bool success;
                try {
                  success = await _storage.renameList(list.name, newName);
                } on Object {
                  if (mounted) {
                    showErrorSnackBar(
                      this.context,
                      title: l10n.storageErrorTitle,
                      message: l10n.storageErrorMessage,
                    );
                  }
                  return;
                }
                if (!success && mounted) {
                  showErrorSnackBar(
                    this.context,
                    title: l10n.listExists,
                    message: l10n.listExistsMessage(newName),
                  );
                }
              },
            );
          },
        );
      },
    );
  }
}
