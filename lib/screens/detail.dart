import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/dialog/clean_dialog.dart';
import 'package:pandoo/dialog/list_name_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/archive_screen.dart';
import 'package:pandoo/services/csv_export.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/shared/add_input_bar.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/hero_title.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    required this.listTitle,
    this.heroTag,
    this.exportCsv,
    this.shareCsv,
    super.key,
  });

  final String listTitle;

  /// Matches the tag on the home card title, so pushing this screen flies the
  /// title across. Null for an entry point that is not a card tap, such as the
  /// first-run sample list or a deep link.
  final Object? heroTag;

  /// Runs the CSV export. Defaults to [exportListCsv]; tests replace it so no
  /// file is written.
  final Future<File> Function(ListModel list)? exportCsv;

  /// Hands the written file to the OS. Defaults to [shareCsvFile]; tests inject
  /// a spy so no platform channel is touched.
  final Future<void> Function(File file)? shareCsv;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late String _currentListTitle;
  final StorageService _storage = StorageService();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _addFocusNode = FocusNode();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _currentListTitle = widget.listTitle;
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _addFocusNode.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.appBarTheme.backgroundColor,
        foregroundColor: theme.appBarTheme.foregroundColor,
        elevation: theme.appBarTheme.elevation,
        centerTitle: theme.appBarTheme.centerTitle,
        title: Semantics(
          button: true,
          header: true,
          label: '${context.l10n.renameList}: $_currentListTitle',
          excludeSemantics: true,
          onTap: () => _showRenameDialog(context),
          child: GestureDetector(
            onTap: () => _showRenameDialog(context),
            child: HeroTitle(
              tag: widget.heroTag,
              child: Text(
                _currentListTitle,
                style: theme.appBarTheme.titleTextStyle,
              ),
            ),
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: theme.appBarTheme.foregroundColor,
          ),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          ValueListenableBuilder<Box<ListModel>>(
            valueListenable: _storage.getBoxNotifier(),
            builder: (context, box, _) {
              final list = _storage.getList(_currentListTitle);
              final hasCompletedItems =
                  list?.items.any(
                    (item) => item.isCompleted && !item.isArchived,
                  ) ??
                  false;

              return IconButton(
                icon: Icon(
                  Icons.cleaning_services_rounded,
                  color: hasCompletedItems
                      ? theme.appBarTheme.foregroundColor
                      : theme.appBarTheme.foregroundColor?.withAlpha(
                          (255 * 0.38).round(),
                        ),
                ),
                tooltip: context.l10n.cleanCompleted,
                onPressed: hasCompletedItems
                    ? () => _showCleanDialog(context, _storage)
                    : null,
              );
            },
          ),
          PopupMenuButton<void>(
            icon: Icon(
              Icons.more_vert,
              color: theme.appBarTheme.foregroundColor,
            ),
            tooltip: context.l10n.moreOptions,
            itemBuilder: (context) => [
              PopupMenuItem<void>(
                onTap: () => unawaited(_exportCsv()),
                child: Text(context.l10n.exportCsv),
              ),
              PopupMenuItem<void>(
                onTap: () => unawaited(_openArchive()),
                child: Text(context.l10n.archive),
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: TextField(
                key: const Key('searchField'),
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: context.l10n.searchItems,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _searchController.clear,
                        )
                      : null,
                ),
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                  ),
                ),
                child: _TodoListView(
                  listTitle: _currentListTitle,
                  storage: _storage,
                  searchQuery: _searchQuery,
                  onAddItem: _addFocusNode.requestFocus,
                  onClearSearch: _clearSearch,
                ),
              ),
            ),
            ColoredBox(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: AddInputBar(
                hintText: context.l10n.addNewItem,
                onSubmit: _addItem,
                focusNode: _addFocusNode,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _addItem(String text) async {
    // A new item that does not match the filter would otherwise be invisible.
    if (_searchQuery.isNotEmpty) {
      _searchController.clear();
      setState(() {
        _searchQuery = '';
      });
    }
    try {
      await _storage.addItemToList(_currentListTitle, text);
    } on Object {
      if (!mounted) return;
      _showStorageError();
      rethrow;
    }
    unawaited(HapticFeedback.lightImpact());
  }

  Future<void> _openArchive() async {
    await Navigator.push(
      context,
      MaterialPageRoute<ArchiveScreen>(
        builder: (context) => ArchiveScreen(listTitle: _currentListTitle),
      ),
    );
  }

  void _showStorageError() {
    showErrorSnackBar(
      context,
      title: context.l10n.storageErrorTitle,
      message: context.l10n.storageErrorMessage,
    );
  }

  Future<void> _exportCsv() async {
    final l10n = context.l10n;
    final File file;
    try {
      final list = _storage.getList(_currentListTitle);
      if (list == null) return;
      file =
          await (widget.exportCsv ??
              (ListModel list) => exportListCsv(list: list))(list);
    } on Object catch (error) {
      debugPrint('DetailScreen failed to export CSV: $error');
      if (mounted) _showCsvError(l10n.exportCsv, l10n.csvFailedMessage);
      return;
    }
    try {
      await (widget.shareCsv ?? shareCsvFile)(file);
    } on Object catch (error) {
      debugPrint('DetailScreen failed to share CSV: $error');
      if (mounted) _showCsvError(l10n.exportCsv, l10n.csvShareFailedMessage);
      return;
    }
    if (!mounted) return;
    showAppSnackBar(
      context,
      title: l10n.exportCsv,
      message: l10n.backupSavedMessage(file.path),
    );
  }

  void _showCsvError(String title, String message) {
    showErrorSnackBar(context, title: title, message: message);
  }

  Future<void> _showCleanDialog(
    BuildContext context,
    StorageService storage,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const CleanDialog(),
    );

    if (!mounted) return;
    if (!(confirmed ?? false)) return;

    final list = storage.getList(_currentListTitle);
    final archived = <TodoItem>[
      if (list != null)
        for (final item in list.items)
          if (item.isCompleted && !item.isArchived) item,
    ];

    try {
      await storage.archiveCompletedItems(_currentListTitle);
    } on Object {
      if (!context.mounted) return;
      showErrorSnackBar(
        context,
        title: context.l10n.storageErrorTitle,
        message: context.l10n.storageErrorMessage,
      );
      return;
    }
    unawaited(HapticFeedback.mediumImpact());
    if (mounted) setState(() {});
    if (!context.mounted || archived.isEmpty) return;

    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 5),
          content: Text(l10n.completedItemsRemoved),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () async {
              try {
                for (final item in archived) {
                  await storage.setItemArchived(
                    _currentListTitle,
                    item.id,
                    archived: false,
                  );
                }
                if (mounted) setState(() {});
              } on Object {
                if (context.mounted) {
                  showErrorSnackBar(
                    context,
                    title: context.l10n.storageErrorTitle,
                    message: context.l10n.storageErrorMessage,
                  );
                }
              }
            },
          ),
        ),
      );
  }

  Future<void> _showRenameDialog(BuildContext context) async {
    final newName = await showDialog<String>(
      context: context,
      builder: (ctx) => ListNameDialog(
        title: ctx.l10n.renameList,
        buttonLabel: ctx.l10n.rename,
        initialValue: _currentListTitle,
      ),
    );

    if (newName != null && newName != _currentListTitle && context.mounted) {
      bool success;
      try {
        success = await _storage.renameList(_currentListTitle, newName);
      } on Object {
        if (context.mounted) {
          showErrorSnackBar(
            context,
            title: context.l10n.storageErrorTitle,
            message: context.l10n.storageErrorMessage,
          );
        }
        return;
      }
      if (!context.mounted) return;
      if (!success) {
        showErrorSnackBar(
          context,
          title: context.l10n.listExists,
          message: context.l10n.listExistsMessage(newName),
        );
      } else {
        setState(() {
          _currentListTitle = newName;
        });
      }
    }
  }
}

class _TodoListView extends StatefulWidget {
  const _TodoListView({
    required this.listTitle,
    required this.storage,
    required this.searchQuery,
    required this.onAddItem,
    required this.onClearSearch,
  });

  final String listTitle;
  final StorageService storage;
  final String searchQuery;
  final VoidCallback onAddItem;
  final VoidCallback onClearSearch;

  @override
  State<_TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<_TodoListView> {
  /// Bumped after an undo so the restored row is rebuilt from scratch instead
  /// of reusing a Dismissible that has already collapsed.
  int _revision = 0;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<ListModel>>(
      valueListenable: widget.storage.getBoxNotifier(),
      builder: (context, box, _) {
        final list = widget.storage.getList(widget.listTitle);
        if (list == null) return const SizedBox();

        var sortedItems = [
          ...list.items.where((item) => !item.isArchived && !item.isCompleted),
          ...list.items.where((item) => !item.isArchived && item.isCompleted),
        ];

        if (widget.searchQuery.isNotEmpty) {
          final query = widget.searchQuery.trim().toLowerCase();
          sortedItems = sortedItems
              .where((item) => item.text.toLowerCase().contains(query))
              .toList();
          if (sortedItems.isEmpty) {
            return NoResultsState(
              query: widget.searchQuery.trim(),
              onClearSearch: widget.onClearSearch,
            );
          }
        } else if (sortedItems.isEmpty) {
          return EmptyListState(onAddItem: widget.onAddItem);
        }

        return ListView.builder(
          key: ValueKey(_revision),
          itemCount: sortedItems.length,
          itemBuilder: (context, index) {
            final item = sortedItems[index];
            final originalIndex = list.items.indexWhere(
              (candidate) => candidate.id == item.id,
            );
            return _TodoItemTile(
              title: item.text,
              isCompleted: item.isCompleted,
              itemId: item.id,
              listTitle: widget.listTitle,
              storage: widget.storage,
              onDelete: () => _deleteItem(context, list, item, originalIndex),
              onToggle: () async {
                try {
                  await widget.storage.toggleItemCompletion(
                    widget.listTitle,
                    item.id,
                  );
                } on Object {
                  if (!context.mounted) return;
                  showErrorSnackBar(
                    context,
                    title: context.l10n.storageErrorTitle,
                    message: context.l10n.storageErrorMessage,
                  );
                  return;
                }
                unawaited(HapticFeedback.lightImpact());
              },
            );
          },
        );
      },
    );
  }

  Future<bool> _deleteItem(
    BuildContext context,
    ListModel list,
    TodoItem item,
    int originalIndex,
  ) async {
    try {
      await widget.storage.deleteItemFromList(widget.listTitle, item.id);
    } on Object {
      if (context.mounted) {
        showErrorSnackBar(
          context,
          title: context.l10n.storageErrorTitle,
          message: context.l10n.storageErrorMessage,
        );
      }
      return false;
    }
    unawaited(HapticFeedback.mediumImpact());
    if (!context.mounted) return false;
    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 5),
          content: Text(l10n.itemDeleted),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () async {
              try {
                await widget.storage.restoreItem(
                  widget.listTitle,
                  item,
                  originalIndex < 0 ? list.items.length : originalIndex,
                );
              } on Object {
                if (context.mounted) {
                  showErrorSnackBar(
                    context,
                    title: context.l10n.storageErrorTitle,
                    message: context.l10n.storageErrorMessage,
                  );
                }
                return;
              }
              if (mounted) setState(() => _revision++);
            },
          ),
        ),
      );
    return true;
  }
}

class _TodoItemTile extends StatelessWidget {
  const _TodoItemTile({
    required this.title,
    required this.isCompleted,
    required this.itemId,
    required this.listTitle,
    required this.storage,
    required this.onToggle,
    required this.onDelete,
  });

  final String title;
  final bool isCompleted;
  final String itemId;
  final String listTitle;
  final StorageService storage;
  final VoidCallback onToggle;
  final Future<bool> Function() onDelete;

  /// Long-press deletes only after a confirmation, because a held finger on a
  /// row (or a screen-reader long-press) is easy to trigger by accident.
  Future<void> _confirmDelete(BuildContext context) async {
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Semantics(header: true, child: Text(context.l10n.delete)),
            content: Text(
              context.l10n.deleteConfirmation(title),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(context.l10n.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                style: FilledButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError,
                ),
                child: Text(context.l10n.delete),
              ),
            ],
          ),
        ) ??
        false;
    if (confirmed) await onDelete();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Dismissible(
      key: ValueKey(itemId),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(color: theme.colorScheme.error.withAlpha(26)),
        child: Icon(Icons.delete, color: theme.colorScheme.error),
      ),
      confirmDismiss: (_) => onDelete(),
      child: Semantics(
        label: isCompleted
            ? context.l10n.completedItemLabel(title)
            : context.l10n.incompleteItemLabel(title),
        checked: isCompleted,
        onTap: onToggle,
        onLongPress: () => unawaited(_confirmDelete(context)),
        excludeSemantics: true,
        child: Material(
          type: MaterialType.transparency,
          child: ListTile(
            onTap: onToggle,
            onLongPress: () => unawaited(_confirmDelete(context)),
            leading: Checkbox(value: isCompleted, onChanged: (_) => onToggle()),
            title: Text(
              title,
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                decoration: isCompleted ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
