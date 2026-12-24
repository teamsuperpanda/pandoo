import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:pandoo/core/action_icons.dart';
import 'package:pandoo/core/due_date.dart';
import 'package:pandoo/core/item_order.dart';
import 'package:pandoo/core/priority.dart';
import 'package:pandoo/core/subtasks.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/dialog/clean_dialog.dart';
import 'package:pandoo/dialog/list_name_dialog.dart';
import 'package:pandoo/dialog/notification_permission_dialog.dart';
import 'package:pandoo/dialog/recurrence_dialog.dart';
import 'package:pandoo/dialog/subtask_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/archive_screen.dart';
import 'package:pandoo/screens/tag_list_screen.dart';
import 'package:pandoo/services/csv_export.dart';
import 'package:pandoo/services/haptics.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/shared/add_input_bar.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/content_width.dart';
import 'package:pandoo/widgets/shared/hero_title.dart';
import 'package:pandoo/widgets/shared/list_icon_badge.dart';

/// `DateFormat.yMMMd` for a locale, built once and reused by every due-date
/// label rather than per row per frame.
final _dateFormats = <String, DateFormat>{};

DateFormat _dateFormatFor(String locale) =>
    _dateFormats.putIfAbsent(locale, () => DateFormat.yMMMd(locale));

String _priorityLabel(BuildContext context, ItemPriority priority) =>
    switch (priority) {
      ItemPriority.none => context.l10n.priorityNone,
      ItemPriority.low => context.l10n.priorityLow,
      ItemPriority.medium => context.l10n.priorityMedium,
      ItemPriority.high => context.l10n.priorityHigh,
    };

/// The priorities a list holds, so a chip only appears when selecting it can
/// show something and a filter never outlives the items it matched.
Set<ItemPriority> _prioritiesIn(ListModel? list) {
  if (list == null) return const {};
  return {
    for (final item in list.items)
      if (!item.isArchived && item.priority != ItemPriority.none) item.priority,
  };
}

Set<String> _tagsIn(ListModel? list) =>
    list == null ? const {} : liveTags([list]);

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    required this.listTitle,
    this.heroTag,
    this.focusItemId,
    this.exportCsv,
    this.shareCsv,
    this.embedded = false,
    super.key,
  });

  final String listTitle;

  /// Matches the tag on the home card title, so pushing this screen flies the
  /// title across. Null for an entry point that is not a card tap, such as the
  /// first-run sample list or a deep link.
  final Object? heroTag;

  /// When set, the list scrolls to this item after its first frame. Global
  /// search uses it to land on the item the user tapped.
  final String? focusItemId;

  /// Runs the CSV export. Defaults to [exportListCsv]; tests replace it so no
  /// file is written.
  final Future<File> Function(ListModel list)? exportCsv;

  /// Hands the written file to the OS. Defaults to [shareCsvFile]; tests inject
  /// a spy so no platform channel is touched.
  final Future<void> Function(File file)? shareCsv;

  /// Renders inside the two-pane layout: no [Scaffold] and no back button,
  /// because the home screen owns the pane and the list sits beside it.
  final bool embedded;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late String _currentListTitle;
  final StorageService _storage = StorageService();
  late final ValueListenable<Box<ListModel>> _boxNotifier = _storage
      .getBoxNotifier();
  final TextEditingController _searchController = TextEditingController();
  final FocusNode _addFocusNode = FocusNode();
  String _searchQuery = '';
  bool _searchIncludesNotes = false;
  bool _sortByDueDate = false;
  bool _sortByPriority = false;

  /// Replaced rather than mutated so the list view can tell a filter change
  /// from a rebuild with the same filter.
  Set<ItemPriority> _priorityFilter = <ItemPriority>{};

  /// Tags selected in the filter row; an item matches when it carries any of
  /// them.
  Set<String> _tagFilter = <String>{};

  @override
  void initState() {
    super.initState();
    _currentListTitle = widget.listTitle;
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
    _boxNotifier.addListener(_pruneFilters);
  }

  @override
  void didUpdateWidget(covariant DetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    // The list pane resolves the open list by id, so a rename made on a card
    // arrives as a new title on the same state rather than a new screen.
    if (oldWidget.listTitle != widget.listTitle) {
      _currentListTitle = widget.listTitle;
    }
  }

  @override
  void dispose() {
    _boxNotifier.removeListener(_pruneFilters);
    _searchController.dispose();
    _addFocusNode.dispose();
    super.dispose();
  }

  /// A selection whose chip no longer exists would otherwise hide in the filter
  /// and re-engage when an item with that priority or tag comes back.
  void _pruneFilters() {
    if (_priorityFilter.isEmpty && _tagFilter.isEmpty) return;
    final list = _storage.getList(_currentListTitle);
    final priorities = _priorityFilter.intersection(_prioritiesIn(list));
    final tags = _tagFilter.intersection(_tagsIn(list));
    if (priorities.length == _priorityFilter.length &&
        tags.length == _tagFilter.length) {
      return;
    }
    setState(() {
      _priorityFilter = priorities;
      _tagFilter = tags;
    });
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() => _searchQuery = '');
  }

  void _toggleSortByDueDate() {
    setState(() => _sortByDueDate = !_sortByDueDate);
  }

  void _toggleSortByPriority() {
    setState(() => _sortByPriority = !_sortByPriority);
  }

  void _toggleSearchIncludesNotes() {
    setState(() => _searchIncludesNotes = !_searchIncludesNotes);
  }

  void _toggleTagFilter(String tag) {
    setState(() {
      _tagFilter = _tagFilter.contains(tag)
          ? ({..._tagFilter}..remove(tag))
          : {..._tagFilter, tag};
    });
  }

  void _togglePriorityFilter(ItemPriority priority) {
    setState(() {
      _priorityFilter = _priorityFilter.contains(priority)
          ? ({..._priorityFilter}..remove(priority))
          : {..._priorityFilter, priority};
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final appBar = AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: theme.appBarTheme.elevation,
      centerTitle: theme.appBarTheme.centerTitle,
      title: ValueListenableBuilder<Box<ListModel>>(
        valueListenable: _boxNotifier,
        builder: (context, box, _) {
          final list = _storage.getList(_currentListTitle);
          final heroTag = widget.heroTag;
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (list != null && list.hasStyle) ...[
                ListIconBadge(
                  icon: list.icon,
                  color: list.color,
                  heroTag: heroTag == null ? null : '$heroTag-icon',
                  size: 32,
                ),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Semantics(
                  button: true,
                  header: true,
                  label: '${context.l10n.renameList}: $_currentListTitle',
                  excludeSemantics: true,
                  onTap: () => _showRenameDialog(context),
                  child: GestureDetector(
                    onTap: () => _showRenameDialog(context),
                    child: HeroTitle(
                      tag: heroTag,
                      text: _currentListTitle,
                      style: theme.appBarTheme.titleTextStyle,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      leading: widget.embedded
          ? null
          : IconButton(
              icon: Icon(
                // The back arrow is a directional glyph: it points right in RTL.
                Directionality.of(context) == ui.TextDirection.rtl
                    ? Icons.arrow_forward
                    : Icons.arrow_back,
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
          icon: Icon(Icons.more_vert, color: theme.appBarTheme.foregroundColor),
          tooltip: context.l10n.moreOptions,
          itemBuilder: (context) => [
            CheckedPopupMenuItem<void>(
              checked: _sortByDueDate,
              onTap: _toggleSortByDueDate,
              child: Text(context.l10n.sortByDueDate),
            ),
            CheckedPopupMenuItem<void>(
              checked: _sortByPriority,
              onTap: _toggleSortByPriority,
              child: Text(context.l10n.sortByPriority),
            ),
            PopupMenuItem<void>(
              onTap: () => unawaited(_exportCsv()),
              child: Text(context.l10n.exportCsv),
            ),
            PopupMenuItem<void>(
              onTap: () => unawaited(_openTags()),
              child: Text(context.l10n.tags),
            ),
            PopupMenuItem<void>(
              onTap: () => unawaited(_openArchive()),
              child: Text(context.l10n.archive),
            ),
          ],
        ),
      ],
    );

    final body = SafeArea(
      child: ContentWidth(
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
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        key: const Key('searchNotesToggle'),
                        tooltip: context.l10n.searchIncludeNotes,
                        isSelected: _searchIncludesNotes,
                        icon: const Icon(Icons.sticky_note_2_outlined),
                        selectedIcon: const Icon(Icons.sticky_note_2),
                        onPressed: _toggleSearchIncludesNotes,
                      ),
                      if (_searchQuery.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: _searchController.clear,
                        ),
                    ],
                  ),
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
                  searchIncludesNotes: _searchIncludesNotes,
                  sortByDueDate: _sortByDueDate,
                  sortByPriority: _sortByPriority,
                  priorityFilter: _priorityFilter,
                  onTogglePriorityFilter: _togglePriorityFilter,
                  tagFilter: _tagFilter,
                  onToggleTagFilter: _toggleTagFilter,
                  focusItemId: widget.focusItemId,
                  onAddItem: _addFocusNode.requestFocus,
                  onClearSearch: _clearSearch,
                  onClearView: _clearView,
                  onViewArchive: _openArchive,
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

    if (!widget.embedded) return Scaffold(appBar: appBar, body: body);

    return Column(
      children: [
        SizedBox(height: appBar.preferredSize.height, child: appBar),
        Expanded(child: body),
      ],
    );
  }

  /// Clears the search and the filter chips, so a new row is never added out of
  /// sight of the current view.
  void _clearView() {
    if (_searchQuery.isEmpty && _priorityFilter.isEmpty && _tagFilter.isEmpty) {
      return;
    }
    _searchController.clear();
    setState(() {
      _searchQuery = '';
      _priorityFilter = <ItemPriority>{};
      _tagFilter = <String>{};
    });
  }

  Future<bool> _addItem(String text) async {
    _clearView();
    final result = await _storage.addItemToList(_currentListTitle, text);
    if (result is StorageFailure) {
      if (!mounted) return false;
      _showStorageError();
      return false;
    }
    lightHaptic();
    return result is StorageSuccess;
  }

  Future<void> _openTags() async {
    await Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => const TagListScreen()),
    );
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

    final cleanResult = await storage.archiveCompletedItems(_currentListTitle);
    if (cleanResult is StorageFailure) {
      if (!context.mounted) return;
      showErrorSnackBar(
        context,
        title: context.l10n.storageErrorTitle,
        message: context.l10n.storageErrorMessage,
      );
      return;
    }
    lightHaptic();
    if (mounted) setState(() {});
    if (!context.mounted || archived.isEmpty) return;

    final l10n = context.l10n;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 5),
          content: Row(
            children: [
              Expanded(child: Text(l10n.completedItemsArchived)),
              Flexible(
                child: TextButton(
                  onPressed: () {
                    if (!mounted) return;
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                    unawaited(_openArchive());
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: Theme.of(
                      context,
                    ).colorScheme.inversePrimary,
                  ),
                  child: Text(l10n.showArchived, textAlign: TextAlign.end),
                ),
              ),
            ],
          ),
          action: SnackBarAction(
            label: l10n.undo,
            onPressed: () async {
              for (final item in archived) {
                final result = await storage.setItemArchived(
                  _currentListTitle,
                  item.id,
                  archived: false,
                );
                if (result is StorageFailure) {
                  if (context.mounted) {
                    showErrorSnackBar(
                      context,
                      title: context.l10n.storageErrorTitle,
                      message: context.l10n.storageErrorMessage,
                    );
                  }
                  return;
                }
              }
              if (mounted) setState(() {});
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
      final result = await _storage.renameList(_currentListTitle, newName);
      if (!context.mounted) return;
      switch (result) {
        case StorageFailure():
          showErrorSnackBar(
            context,
            title: context.l10n.storageErrorTitle,
            message: context.l10n.storageErrorMessage,
          );
        case StorageRejected():
          showErrorSnackBar(
            context,
            title: context.l10n.listExists,
            message: context.l10n.listExistsMessage(newName),
          );
        case StorageSuccess():
          setState(() {
            _currentListTitle = newName;
          });
          await NotificationService().syncWindow();
      }
    }
  }
}

class _TodoListView extends StatefulWidget {
  const _TodoListView({
    required this.listTitle,
    required this.storage,
    required this.searchQuery,
    required this.searchIncludesNotes,
    required this.sortByDueDate,
    required this.sortByPriority,
    required this.priorityFilter,
    required this.onTogglePriorityFilter,
    required this.tagFilter,
    required this.onToggleTagFilter,
    required this.onAddItem,
    required this.onClearSearch,
    required this.onClearView,
    required this.onViewArchive,
    this.focusItemId,
  });

  final String listTitle;
  final StorageService storage;
  final String searchQuery;
  final bool searchIncludesNotes;
  final bool sortByDueDate;
  final bool sortByPriority;
  final Set<ItemPriority> priorityFilter;
  final void Function(ItemPriority) onTogglePriorityFilter;
  final Set<String> tagFilter;
  final void Function(String) onToggleTagFilter;
  final String? focusItemId;
  final VoidCallback onAddItem;
  final VoidCallback onClearSearch;
  final VoidCallback onClearView;
  final VoidCallback onViewArchive;

  @override
  State<_TodoListView> createState() => _TodoListViewState();
}

class _TodoListViewState extends State<_TodoListView> {
  static const _duration = Duration(milliseconds: 300);

  /// Replaced on every non-animated sync: a new key remounts the list so it
  /// starts at the new contents instead of animating a bulk change.
  GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _focusKey = GlobalKey();
  late final ValueListenable<Box<ListModel>> _notifier;
  List<TodoItem> _items = const [];

  /// The priorities the list holds, refreshed with [_items] so the chips do not
  /// recompute them on every build.
  Set<ItemPriority> _present = const {};

  /// The tags the list holds, refreshed with [_items] like [_present].
  Set<String> _presentTags = const {};

  /// Which rows have their note open. Held here because [_reset] remounts the
  /// rows, which would otherwise lose the expansion.
  final Set<String> _expandedNotes = <String>{};

  @override
  void initState() {
    super.initState();
    _notifier = widget.storage.getBoxNotifier()..addListener(_onItemsChanged);
    _items = _visibleItems();
    _scheduleFocus();
  }

  @override
  void didUpdateWidget(covariant _TodoListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.listTitle != widget.listTitle ||
        oldWidget.searchQuery != widget.searchQuery ||
        oldWidget.searchIncludesNotes != widget.searchIncludesNotes ||
        oldWidget.sortByDueDate != widget.sortByDueDate ||
        oldWidget.sortByPriority != widget.sortByPriority ||
        !setEquals(oldWidget.priorityFilter, widget.priorityFilter) ||
        !setEquals(oldWidget.tagFilter, widget.tagFilter)) {
      _reset(_visibleItems());
    }
  }

  @override
  void dispose() {
    _notifier.removeListener(_onItemsChanged);
    _scrollController.dispose();
    super.dispose();
  }

  /// Brings the focused item into view once the list has laid out. Rows wrap,
  /// so their height varies: jump on the height the list has measured and
  /// repeat until the row is built, then align it.
  void _scheduleFocus() {
    final id = widget.focusItemId;
    if (id == null) return;
    final index = _items.indexWhere((item) => item.id == id);
    if (index < 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealAt(index));
  }

  Future<void> _revealAt(int index) async {
    for (var attempt = 0; attempt < 8; attempt++) {
      if (!mounted) return;
      final built = _focusKey.currentContext;
      if (built != null && built.mounted) {
        await Scrollable.ensureVisible(built, alignment: 0.2);
        return;
      }
      if (!_scrollController.hasClients) return;
      final position = _scrollController.position;
      final extent = position.maxScrollExtent + position.viewportDimension;
      final height = extent / _items.length;
      final target = (index * height).clamp(0.0, position.maxScrollExtent);
      if ((target - position.pixels).abs() < 1) return;
      _scrollController.jumpTo(target);
      await WidgetsBinding.instance.endOfFrame;
    }
  }

  /// Which rows are rendered as children of the row above them.
  Set<String> _childIds = const {};

  /// Completed and total child counts keyed by parent id, for the progress
  /// line. Empty for an item without children.
  Map<String, ({int completed, int total})> _progress = const {};

  List<TodoItem> _visibleItems() {
    final list = widget.storage.getList(widget.listTitle);
    _present = _prioritiesIn(list);
    _presentTags = _tagsIn(list);
    _childIds = const {};
    _progress = const {};
    if (list == null) return const [];
    // The item global search landed on stays visible even when it is archived,
    // so the tap always has a row to land on.
    final activeFilter = widget.priorityFilter.intersection(_present);
    final activeTags = widget.tagFilter.intersection(_presentTags);
    final filtered = [
      for (final item in list.items)
        if ((!item.isArchived || item.id == widget.focusItemId) &&
            (activeFilter.isEmpty || activeFilter.contains(item.priority)) &&
            (activeTags.isEmpty || item.tags.any(activeTags.contains)))
          item,
    ];
    final byId = {for (final item in filtered) item.id: item};

    final query = widget.searchQuery.trim().toLowerCase();
    bool matches(TodoItem item) =>
        query.isEmpty ||
        item.text.toLowerCase().contains(query) ||
        (widget.searchIncludesNotes && item.note.toLowerCase().contains(query));

    final childIds = <String>{};
    final shown = <String, List<TodoItem>>{};
    final progress = <String, ({int completed, int total})>{};
    final roots = <TodoItem>[];
    for (final block in itemBlocks(filtered)) {
      final root = byId[block.first]!;
      final family = [
        for (final child in _sortGroup([
          for (final id in block.skip(1)) byId[id]!,
        ]))
          if (matches(child)) child,
      ];
      // A parent that does not match stays as the container of a matching
      // child, so a search never hides where the child belongs.
      if (query.isNotEmpty && !matches(root) && family.isEmpty) continue;
      childIds.addAll(family.map((child) => child.id));
      shown[root.id] = family;
      roots.add(root);
      final counts = subtaskProgress(list.items, root.id);
      if (counts.total > 0) progress[root.id] = counts;
    }

    final open = [
      for (final root in roots)
        if (!root.isCompleted) root,
    ];
    final completed = [
      for (final root in roots)
        if (root.isCompleted) root,
    ];
    final rows = <TodoItem>[];
    for (final root in [..._sortGroup(open), ..._sortGroup(completed)]) {
      rows
        ..add(root)
        ..addAll(shown[root.id]!);
    }
    _childIds = childIds;
    _progress = progress;
    return rows;
  }

  Iterable<TodoItem> _sortGroup(Iterable<TodoItem> items) {
    if (!widget.sortByPriority && !widget.sortByDueDate) {
      return sortedByOrder(items);
    }
    var ordered = items;
    if (widget.sortByPriority) ordered = sortedByPriority(ordered);
    if (widget.sortByDueDate) ordered = sortedByDueDate(ordered);
    return ordered;
  }

  void _reset(List<TodoItem> items) {
    _items = items;
    _listKey = GlobalKey<AnimatedListState>();
  }

  void _toggleNote(String itemId) {
    setState(() {
      if (!_expandedNotes.remove(itemId)) _expandedNotes.add(itemId);
    });
  }

  void _onItemsChanged() {
    if (!mounted) return;
    final next = _visibleItems();
    final state = _listKey.currentState;
    if (state == null || _items.isEmpty || next.isEmpty) {
      setState(() => _reset(next));
      return;
    }

    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.reduceMotionOf(context);
    final duration = reduceMotion ? Duration.zero : _duration;

    // Remove rows that left the list before placing the rest, so the indexes
    // used below line up with the shrinking logical list.
    for (var index = _items.length - 1; index >= 0; index--) {
      final item = _items[index];
      if (next.any((candidate) => candidate.id == item.id)) continue;
      _items.removeAt(index);
      state.removeItem(
        index,
        (context, animation) => _animateRemoved(item, animation),
        duration: duration,
      );
    }

    // Completing a row moves only that row, so only it is removed and
    // re-inserted. Re-inserting every shifted row rebuilt each of them
    // mid-animation and made the completed row appear to jump.
    final moved = _movedRow(_items, next);
    if (moved != null) {
      final item = next[moved.to];
      _items.removeAt(moved.from);
      state.removeItem(
        moved.from,
        (context, animation) => _animateRemoved(item, animation),
        duration: duration,
      );
      _items.insert(moved.to, item);
      state.insertItem(moved.to, duration: duration);
    }

    for (var index = 0; index < next.length; index++) {
      final item = next[index];
      if (index < _items.length && _items[index].id == item.id) {
        _items[index] = item;
        continue;
      }
      final current = _items.indexWhere((candidate) => candidate.id == item.id);
      if (current != -1) {
        // Any other reorder remounts the list rather than animating rows twice.
        setState(() => _reset(next));
        return;
      }
      _items.insert(index, item);
      state.insertItem(index, duration: duration);
    }
    setState(() {});
  }

  /// The row that changed slot between [current] and [next], when the only
  /// order change is that single row shifting. Null for any other difference.
  static ({int from, int to})? _movedRow(
    List<TodoItem> current,
    List<TodoItem> next,
  ) {
    final currentIds = current.map((item) => item.id).toList();
    final nextIds = next.map((item) => item.id).toList();
    final before = [
      for (final id in currentIds)
        if (nextIds.contains(id)) id,
    ];
    final after = [
      for (final id in nextIds)
        if (currentIds.contains(id)) id,
    ];
    final offset = _firstDifference(before, after);
    if (offset == -1) return null;
    final id = before[offset];
    final withoutBefore = [...before]..removeAt(offset);
    final withoutAfter = [...after]..removeAt(after.indexOf(id));
    if (!listEquals(withoutBefore, withoutAfter)) return null;
    return (from: currentIds.indexOf(id), to: nextIds.indexOf(id));
  }

  static int _firstDifference(List<String> before, List<String> after) {
    for (var index = 0; index < before.length; index++) {
      if (before[index] != after[index]) return index;
    }
    return -1;
  }

  Widget _animate(TodoItem item, Animation<double> animation) {
    return FadeTransition(opacity: animation, child: _buildTile(item));
  }

  /// Collapses the removed row's height so the rows below close the gap.
  /// Size transitions on incoming rows make the sliver lay out every row to an
  /// inserted index, so only removals resize.
  Widget _animateRemoved(TodoItem item, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation,
      axisAlignment: -1,
      child: FadeTransition(opacity: animation, child: _buildTile(item)),
    );
  }

  Widget _buildTile(TodoItem item) {
    final isSubtask = _childIds.contains(item.id);
    // A row with a parent never takes part in a drag or owns a subtask, even
    // when its parent is filtered out and it renders as a top-level row.
    final hasParent = item.parentId != null;
    final counts = _progress[item.id];
    final tile = _TodoItemTile(
      key: item.id == widget.focusItemId ? _focusKey : ValueKey(item.id),
      title: item.text,
      isCompleted: item.isCompleted,
      dueDate: item.dueDate,
      hasDueTime: item.hasDueTime,
      priority: item.priority,
      tags: item.tags,
      note: item.note,
      recurrence: item.recurrence,
      recurrenceInterval: item.recurrenceInterval,
      isSubtask: isSubtask,
      progressLabel: counts == null
          ? null
          : context.l10n.listProgress(counts.completed, counts.total),
      isNoteExpanded: _expandedNotes.contains(item.id),
      onToggleNote: () => _toggleNote(item.id),
      dragHandle: _canReorder && !hasParent ? _buildDragHandle(item) : null,
      onAddSubtask: hasParent ? null : () => unawaited(_addSubtask(item)),
      itemId: item.id,
      listTitle: widget.listTitle,
      storage: widget.storage,
      onDelete: () => _deleteItem(item),
      onSaveText: (newText) => _saveItemText(item, newText),
      onSaveNote: (note) => _saveItemNote(item, note),
      onSaveTags: (tags) => _saveItemTags(item, tags),
      onToggle: () => _toggleItem(item),
      onSetDueDate: (dueDate, {required hasTime}) =>
          _setDueDate(item, dueDate, hasTime: hasTime),
      onSetPriority: (priority) => _setPriority(item, priority),
      onSetRecurrence: (recurrence, {required interval}) =>
          _setRecurrence(item, recurrence, interval: interval),
    );
    if (!_canReorder || hasParent) return tile;
    return DragTarget<String>(
      onWillAcceptWithDetails: (details) => _canDropOn(details.data, item.id),
      onAcceptWithDetails: (details) =>
          unawaited(_moveItem(details.data, item.id)),
      builder: (context, candidate, rejected) => tile,
    );
  }

  /// Manual drag order only applies while the list shows it. A due-date or
  /// priority sort, or a search result, has no single insertion point.
  bool get _canReorder =>
      !widget.sortByDueDate &&
      !widget.sortByPriority &&
      widget.searchQuery.trim().isEmpty;

  Widget _buildDragHandle(TodoItem item) {
    final handle = Tooltip(
      message: context.l10n.dragToReorder,
      child: Icon(
        Icons.drag_handle,
        key: Key('dragHandle-${item.id}'),
        size: 20,
      ),
    );
    return Draggable<String>(
      data: item.id,
      feedback: Material(
        elevation: 4,
        borderRadius: BorderRadius.circular(8),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 240),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(item.text, maxLines: 1),
          ),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: handle),
      // Swallows the tap so it does not fall through to the row's editor.
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _absorbDragHandleTap,
        child: handle,
      ),
    );
  }

  void _absorbDragHandleTap() {
    return;
  }

  bool _canDropOn(String draggedId, String targetId) {
    if (draggedId == targetId) return false;
    TodoItem? dragged;
    TodoItem? target;
    for (final item in _items) {
      if (item.id == draggedId) dragged = item;
      if (item.id == targetId) target = item;
    }
    if (dragged == null || target == null) return false;
    // A child keeps its stored order inside its parent, so only top-level rows
    // take part in a drag. A row with a parent stays out even when its parent is
    // filtered out and it renders as a top-level row.
    if (dragged.parentId != null || target.parentId != null) return false;
    return dragged.isCompleted == target.isCompleted;
  }

  /// Moves the block holding [draggedId] next to [targetId]'s block, so a
  /// parent travels with its children. Rows a filter hides keep their slots.
  Future<void> _moveItem(String draggedId, String targetId) async {
    if (!_canDropOn(draggedId, targetId)) return;
    final list = widget.storage.getList(widget.listTitle);
    if (list == null) return;
    final visibleIds = [for (final item in _items) item.id];
    if (!visibleIds.contains(draggedId) || !visibleIds.contains(targetId)) {
      return;
    }

    final merged = movedBlockOrder(
      list.items,
      draggedId: draggedId,
      targetId: targetId,
      // A drop on a row inserts before it when moving up, so dragging downward
      // lands after the target and the last slot of a section is reachable.
      after: visibleIds.indexOf(draggedId) < visibleIds.indexOf(targetId),
    );

    final result = await widget.storage.reorderItems(widget.listTitle, merged);
    if (result is! StorageSuccess) {
      _showStorageError();
      return;
    }
    lightHaptic();
  }

  Future<bool> _setPriority(TodoItem item, ItemPriority priority) async {
    final result = await widget.storage.setItemPriority(
      widget.listTitle,
      item.id,
      priority,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    return true;
  }

  /// Saves a repeat rule; the next occurrence is created when the item is
  /// completed or when its due date lapses on the next launch or resume.
  Future<bool> _setRecurrence(
    TodoItem item,
    RecurrenceFrequency recurrence, {
    required int interval,
  }) async {
    final result = await widget.storage.setItemRecurrence(
      widget.listTitle,
      item.id,
      recurrence,
      interval: interval,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    return true;
  }

  Future<bool> _setDueDate(
    TodoItem item,
    DateTime? dueDate, {
    required bool hasTime,
  }) async {
    final result = await widget.storage.setItemDueDate(
      widget.listTitle,
      item.id,
      dueDate,
      hasTime: hasTime,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    await _syncNotification();
    if (hasTime && dueDate != null) await _promptForNotifications();
    return true;
  }

  /// Re-arms the whole window: an edit adds or drops one reminder, and the
  /// sweep is the one place the 64 cap is applied.
  Future<void> _syncNotification() => NotificationService().syncWindow();

  /// Asks once a timed item is saved, unless the user has already declined.
  Future<void> _promptForNotifications() async {
    if (NotificationService().permissionDeclined) return;
    await promptForNotificationPermission(context);
  }

  Widget _buildState() {
    final query = widget.searchQuery.trim();
    if (query.isNotEmpty) {
      return NoResultsState(query: query, onClearSearch: widget.onClearSearch);
    }
    final list = widget.storage.getList(widget.listTitle);
    if (list != null &&
        list.items.isNotEmpty &&
        list.items.every((item) => item.isArchived)) {
      return AllArchivedState(onViewArchive: widget.onViewArchive);
    }
    return EmptyListState(onAddItem: widget.onAddItem);
  }

  /// The priorities the list currently holds, so a chip only appears when
  /// selecting it can show something.
  List<ItemPriority> _filterChips() {
    return [
      for (final priority in ItemPriority.values)
        if (_present.contains(priority)) priority,
    ];
  }

  /// The tags the list currently holds, alphabetically.
  List<String> _tagChips() => _presentTags.toList()..sort();

  Widget _buildFilterChips(List<ItemPriority> priorities, List<String> tags) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          for (final priority in priorities)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: FilterChip(
                key: Key('priorityFilter-${priority.name}'),
                label: Text(_priorityLabel(context, priority)),
                selected: widget.priorityFilter.contains(priority),
                onSelected: (_) => widget.onTogglePriorityFilter(priority),
              ),
            ),
          for (final tag in tags)
            Padding(
              padding: const EdgeInsetsDirectional.only(end: 8),
              child: FilterChip(
                key: Key('tagFilter-$tag'),
                avatar: const Icon(Icons.sell_outlined, size: 18),
                label: Text(tag),
                selected: widget.tagFilter.contains(tag),
                onSelected: (_) => widget.onToggleTagFilter(tag),
              ),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final content = _items.isEmpty
        ? _buildState()
        : AnimatedList(
            key: _listKey,
            controller: _scrollController,
            initialItemCount: _items.length,
            itemBuilder: (context, index, animation) =>
                _animate(_items[index], animation),
          );
    final chips = _filterChips();
    final tags = _tagChips();
    if (chips.isEmpty && tags.isEmpty) return content;
    return Column(
      children: [
        _buildFilterChips(chips, tags),
        Expanded(child: content),
      ],
    );
  }

  /// Ids with a completion write in flight, and how many taps arrived while
  /// it ran. A queued tap re-reads the stored item, so rapid taps keep their
  /// parity instead of writing the same state twice from a stale row.
  final Set<String> _toggling = <String>{};
  final Map<String, int> _queuedToggles = <String, int>{};

  TodoItem? _storedItem(String id) {
    final list = widget.storage.getList(widget.listTitle);
    if (list == null) return null;
    for (final item in list.items) {
      if (item.id == id) return item;
    }
    return null;
  }

  Future<bool> _toggleItem(TodoItem item) async {
    if (_toggling.contains(item.id)) {
      _queuedToggles.update(item.id, (count) => count + 1, ifAbsent: () => 1);
      return false;
    }
    _toggling.add(item.id);
    try {
      var current = _storedItem(item.id) ?? item;
      var outcome = await _toggleStoredItem(current);
      while (outcome.replayQueued && (_queuedToggles[item.id] ?? 0) > 0) {
        _queuedToggles.update(item.id, (count) => count - 1);
        current = _storedItem(item.id) ?? current;
        outcome = await _toggleStoredItem(current);
      }
      return outcome.saved;
    } finally {
      _queuedToggles.remove(item.id);
      _toggling.remove(item.id);
    }
  }

  Future<({bool saved, bool replayQueued})> _toggleStoredItem(
    TodoItem item,
  ) async {
    if (item.isCompleted) {
      final saved = await _setCompletion(item, completed: false);
      return (saved: saved, replayQueued: saved);
    }
    final list = widget.storage.getList(widget.listTitle);
    final openChildren = list == null
        ? const <TodoItem>[]
        : [
            for (final child in childrenOf(list.items, item.id))
              if (!child.isCompleted && !child.isArchived) child,
          ];
    var includeChildren = false;
    if (openChildren.isNotEmpty) {
      final choice = await _askAboutChildren();
      if (choice == null) return (saved: false, replayQueued: false);
      includeChildren = choice;
    }
    final saved = await _setCompletion(
      item,
      completed: true,
      includeChildren: includeChildren,
    );
    return (
      saved: saved,
      replayQueued: saved && openChildren.isEmpty && !item.isRecurring,
    );
  }

  /// Asks how far a completion reaches. Null means the user cancelled.
  Future<bool?> _askAboutChildren() {
    final l10n = context.l10n;
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Semantics(header: true, child: Text(l10n.completeSubtasksTitle)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.completeOnlyItem),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.completeSubtasksAll),
          ),
        ],
      ),
    );
  }

  Future<bool> _setCompletion(
    TodoItem item, {
    required bool completed,
    bool includeChildren = false,
  }) async {
    final result = await widget.storage.setItemCompletion(
      widget.listTitle,
      item.id,
      completed: completed,
      includeChildren: includeChildren,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    lightHaptic();
    await _syncNotification();
    return true;
  }

  Future<void> _addSubtask(TodoItem parent) async {
    final text = await showDialog<String>(
      context: context,
      builder: (context) => const SubtaskDialog(),
    );
    if (text == null || !mounted) return;
    // A child with no priority or tags would otherwise land behind a filter.
    widget.onClearView();
    final result = await widget.storage.addSubtask(
      widget.listTitle,
      parent.id,
      text,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return;
    }
    lightHaptic();
  }

  Future<bool> _deleteItem(TodoItem item) async {
    final list = widget.storage.getList(widget.listTitle);
    final children = list == null
        ? const <TodoItem>[]
        : childrenOf(list.items, item.id);
    if (children.isNotEmpty) {
      final confirmed = await _confirmDeleteWithChildren(
        item.text,
        children.length,
      );
      if (!mounted || !confirmed) return false;
    }
    final originalIndex =
        list?.items.indexWhere((candidate) => candidate.id == item.id) ?? -1;
    final result = await widget.storage.deleteItemFromList(
      widget.listTitle,
      item.id,
    );
    if (result is StorageFailure) {
      if (mounted) {
        showErrorSnackBar(
          context,
          title: context.l10n.storageErrorTitle,
          message: context.l10n.storageErrorMessage,
        );
      }
      return false;
    }
    await NotificationService().cancelItem(item.id);
    for (final child in children) {
      await NotificationService().cancelItem(child.id);
    }
    lightHaptic();
    if (!mounted) return false;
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
              // Restoring in reverse puts the parent and its children back in
              // their original slots.
              for (final deleted in [item, ...children].reversed) {
                final index = originalIndex < 0
                    ? widget.storage.getList(widget.listTitle)?.items.length ??
                          0
                    : originalIndex;
                final result = await widget.storage.restoreItem(
                  widget.listTitle,
                  deleted,
                  index,
                );
                if (result is StorageFailure) {
                  if (mounted) {
                    showErrorSnackBar(
                      context,
                      title: context.l10n.storageErrorTitle,
                      message: context.l10n.storageErrorMessage,
                    );
                  }
                  return;
                }
              }
              await _syncNotification();
            },
          ),
        ),
      );
    return true;
  }

  /// Names how many subtasks a delete removes with their parent.
  Future<bool> _confirmDeleteWithChildren(String title, int count) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Semantics(header: true, child: Text(l10n.delete)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.deleteConfirmation(title)),
            const SizedBox(height: 8),
            Text(l10n.subtasksWillBeDeleted(count)),
          ],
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
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    return confirmed ?? false;
  }

  void _showStorageError() {
    if (!mounted) return;
    showErrorSnackBar(
      context,
      title: context.l10n.storageErrorTitle,
      message: context.l10n.storageErrorMessage,
    );
  }

  /// Saves an inline edit and offers an undo that restores the previous text.
  Future<bool> _saveItemText(TodoItem item, String newText) async {
    final previousText = item.text;
    final result = await widget.storage.updateItemText(
      widget.listTitle,
      item.id,
      newText,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    lightHaptic();
    if (!mounted) return false;
    setState(() {});
    final l10n = context.l10n;
    showAppSnackBar(
      context,
      title: l10n.rename,
      message: newText,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () async {
          final restored = await widget.storage.updateItemText(
            widget.listTitle,
            item.id,
            previousText,
          );
          if (restored is! StorageSuccess) {
            _showStorageError();
            return;
          }
          if (mounted) setState(() {});
        },
      ),
    );
    return true;
  }

  /// Saves an item's tags and offers an undo that restores the previous set.
  Future<bool> _saveItemTags(TodoItem item, List<String> tags) async {
    final previousTags = item.tags;
    final result = await widget.storage.setItemTags(
      widget.listTitle,
      item.id,
      tags,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    lightHaptic();
    if (!mounted) return false;
    setState(() {});
    final l10n = context.l10n;
    showAppSnackBar(
      context,
      title: l10n.tags,
      message: tags.join(', '),
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () async {
          final restored = await widget.storage.setItemTags(
            widget.listTitle,
            item.id,
            previousTags,
          );
          if (restored is! StorageSuccess) {
            _showStorageError();
            return;
          }
          if (mounted) setState(() {});
        },
      ),
    );
    return true;
  }

  /// Saves a note and offers an undo that restores the previous one.
  Future<bool> _saveItemNote(TodoItem item, String note) async {
    final previousNote = item.note;
    final result = await widget.storage.setItemNote(
      widget.listTitle,
      item.id,
      note,
    );
    if (result is! StorageSuccess) {
      _showStorageError();
      return false;
    }
    lightHaptic();
    if (!mounted) return false;
    setState(() {});
    final l10n = context.l10n;
    showAppSnackBar(
      context,
      title: l10n.note,
      message: note,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () async {
          final restored = await widget.storage.setItemNote(
            widget.listTitle,
            item.id,
            previousNote,
          );
          if (restored is! StorageSuccess) {
            _showStorageError();
            return;
          }
          if (mounted) setState(() {});
        },
      ),
    );
    return true;
  }
}

class _TodoItemTile extends StatefulWidget {
  const _TodoItemTile({
    required this.title,
    required this.isCompleted,
    required this.itemId,
    required this.listTitle,
    required this.storage,
    required this.onToggle,
    required this.onDelete,
    required this.onSaveText,
    required this.onSaveNote,
    required this.onSaveTags,
    required this.onToggleNote,
    required this.onSetDueDate,
    required this.onSetPriority,
    required this.onSetRecurrence,
    this.dragHandle,
    this.onAddSubtask,
    this.progressLabel,
    this.isSubtask = false,
    this.dueDate,
    this.hasDueTime = false,
    this.priority = ItemPriority.none,
    this.tags = const [],
    this.note = '',
    this.recurrence = RecurrenceFrequency.none,
    this.recurrenceInterval = 1,
    this.isNoteExpanded = false,
    super.key,
  });

  final String title;
  final bool isCompleted;
  final DateTime? dueDate;
  final bool hasDueTime;
  final ItemPriority priority;
  final List<String> tags;
  final String note;
  final RecurrenceFrequency recurrence;
  final int recurrenceInterval;
  final bool isNoteExpanded;

  /// Rendered indented under its parent. A subtask never offers a subtask of
  /// its own, and it keeps its stored order, so it has no drag handle.
  final bool isSubtask;

  /// How many children are complete, shown on a parent row.
  final String? progressLabel;

  /// Adds a subtask to this row. Null on a row that is already a subtask.
  final VoidCallback? onAddSubtask;

  /// The manual-order drag handle, shown only while the list is in manual
  /// order.
  final Widget? dragHandle;
  final String itemId;
  final String listTitle;
  final StorageService storage;
  final Future<bool> Function() onToggle;
  final Future<bool> Function() onDelete;
  final Future<bool> Function(String newText) onSaveText;
  final Future<bool> Function(String note) onSaveNote;
  final Future<bool> Function(List<String> tags) onSaveTags;
  final VoidCallback onToggleNote;
  final Future<bool> Function(DateTime? dueDate, {required bool hasTime})
  onSetDueDate;
  final Future<bool> Function(ItemPriority priority) onSetPriority;

  final Future<bool> Function(
    RecurrenceFrequency recurrence, {
    required int interval,
  })
  onSetRecurrence;

  @override
  State<_TodoItemTile> createState() => _TodoItemTileState();
}

class _TodoItemTileState extends State<_TodoItemTile> {
  static const _completionDuration = Duration(milliseconds: 250);

  bool _isEditing = false;
  late final TextEditingController _controller;
  late final TextEditingController _noteController;
  late final TextEditingController _tagsController;

  /// The tags the open editor shows; the text field feeds new ones in and the
  /// chips remove them, and the whole set is written on save.
  List<String> _draftTags = const [];
  late final FocusNode _editFocusNode;
  Timer? _dayChangeTimer;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.title);
    _noteController = TextEditingController(text: widget.note);
    _tagsController = TextEditingController();
    _editFocusNode = FocusNode();
    _scheduleDayChange();
  }

  @override
  void didUpdateWidget(covariant _TodoItemTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dueDate != widget.dueDate ||
        oldWidget.hasDueTime != widget.hasDueTime) {
      _scheduleDayChange();
    }
  }

  /// The due-date colour is judged against today, so a row left open past
  /// midnight has to repaint itself rather than wait for a rebuild.
  void _scheduleDayChange() {
    _dayChangeTimer?.cancel();
    if (widget.dueDate == null) return;
    final now = DateTime.now();
    _dayChangeTimer = Timer(
      DateTime(now.year, now.month, now.day + 1).difference(now),
      () {
        if (mounted) setState(() {});
        _scheduleDayChange();
      },
    );
  }

  @override
  void dispose() {
    _dayChangeTimer?.cancel();
    _controller.dispose();
    _noteController.dispose();
    _tagsController.dispose();
    _editFocusNode.dispose();
    super.dispose();
  }

  Future<void> _toggle() => widget.onToggle();

  void _startEditing() {
    _controller.text = widget.title;
    _controller.selection = TextSelection(
      baseOffset: 0,
      extentOffset: _controller.text.length,
    );
    _noteController.text = widget.note;
    _tagsController.clear();
    _draftTags = widget.tags;
    setState(() => _isEditing = true);
  }

  void _cancel() {
    _editFocusNode.unfocus();
    setState(() => _isEditing = false);
  }

  Future<void> _save() async {
    final text = _controller.text.trim();
    if (!_isValid(text)) return;
    final note = _noteController.text.trim();
    final tags = normalizeTags([
      ..._draftTags,
      ...parseTags(_tagsController.text),
    ]);
    final textChanged = text != widget.title;
    final noteChanged = note != widget.note;
    final tagsChanged = !listEquals(tags, widget.tags);
    // An unchanged edit is a no-op: close the editor without writing or undo.
    if (!textChanged && !noteChanged && !tagsChanged) {
      _cancel();
      return;
    }
    if (textChanged) {
      final saved = await widget.onSaveText(text);
      if (!mounted || !saved) return;
    }
    if (noteChanged) {
      final saved = await widget.onSaveNote(note);
      if (!mounted || !saved) return;
    }
    if (tagsChanged) {
      final saved = await widget.onSaveTags(tags);
      if (!mounted || !saved) return;
    }
    _cancel();
  }

  bool _isValid(String text) =>
      text.isNotEmpty && text.length <= TodoItem.maxTextLength;

  String _formatDueDate(BuildContext context) {
    final local = widget.dueDate!.toLocal();
    final date = _dateFormatFor(
      Localizations.localeOf(context).toString(),
    ).format(local);
    if (!widget.hasDueTime) return date;
    final time = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(local));
    return '$date $time';
  }

  Color _dueDateColor(ColorScheme colors) {
    return switch (dueDateStatus(
      widget.dueDate!,
      DateTime.now(),
      hasTime: widget.hasDueTime,
    )) {
      DueDateStatus.overdue => colors.error,
      DueDateStatus.today => colors.primary,
      DueDateStatus.upcoming => colors.onSurfaceVariant,
    };
  }

  Color _priorityColor(ColorScheme colors) {
    return switch (widget.priority) {
      ItemPriority.none => colors.onSurfaceVariant,
      ItemPriority.low => colors.onSurfaceVariant,
      ItemPriority.medium => colors.tertiary,
      ItemPriority.high => colors.error,
    };
  }

  /// High is a filled flag and everything else an outline, so the top level is
  /// not told apart from medium by colour alone.
  IconData get _priorityIcon => switch (widget.priority) {
    ItemPriority.high => Icons.flag,
    _ => Icons.flag_outlined,
  };

  Widget _buildPriorityPicker(BuildContext context) {
    final l10n = context.l10n;
    return PopupMenuButton<ItemPriority>(
      key: Key('priorityButton-${widget.itemId}'),
      tooltip: l10n.priority,
      initialValue: widget.priority,
      onSelected: (priority) => unawaited(widget.onSetPriority(priority)),
      itemBuilder: (context) => [
        for (final priority in ItemPriority.values)
          CheckedPopupMenuItem<ItemPriority>(
            value: priority,
            checked: widget.priority == priority,
            child: Text(_priorityLabel(context, priority)),
          ),
      ],
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              _priorityIcon,
              color: widget.priority == ItemPriority.none
                  ? null
                  : _priorityColor(Theme.of(context).colorScheme),
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                _priorityLabel(context, widget.priority),
                softWrap: true,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final current = widget.dueDate?.toLocal();
    final firstDate = DateTime(now.year - 5);
    final lastDate = DateTime(now.year + 20);
    // An item can hold a date outside the picker window; the picker asserts on
    // an initial date it would not let the user scroll to.
    final initialDate = current == null
        ? now
        : current.isBefore(firstDate)
        ? firstDate
        : current.isAfter(lastDate)
        ? lastDate
        : current;
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null || !mounted) return;
    // A due date earns a reminder only with a time, so the picker asks for one
    // next and drops the edit when either step is cancelled.
    final time = await showTimePicker(
      context: context,
      initialTime: widget.hasDueTime && current != null
          ? TimeOfDay.fromDateTime(current)
          : const TimeOfDay(hour: 9, minute: 0),
    );
    if (time == null || !mounted) return;
    await widget.onSetDueDate(
      DateTime(picked.year, picked.month, picked.day, time.hour, time.minute),
      hasTime: true,
    );
  }

  Future<void> _pickDueTime() async {
    final current = widget.dueDate!.toLocal();
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
    );
    if (picked == null || !mounted) return;
    await widget.onSetDueDate(
      DateTime(
        current.year,
        current.month,
        current.day,
        picked.hour,
        picked.minute,
      ),
      hasTime: true,
    );
  }

  Future<void> _clearDueDate() => widget.onSetDueDate(null, hasTime: false);

  Future<void> _pickRecurrence() async {
    final picked = await showDialog<(RecurrenceFrequency, int)>(
      context: context,
      builder: (context) => RecurrenceDialog(
        frequency: widget.recurrence,
        interval: widget.recurrenceInterval,
      ),
    );
    if (picked == null || !mounted) return;
    await widget.onSetRecurrence(picked.$1, interval: picked.$2);
  }

  Future<void> _confirmDelete() async {
    final confirmed =
        await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Semantics(header: true, child: Text(context.l10n.delete)),
            content: Text(
              context.l10n.deleteConfirmation(widget.title),
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(context.l10n.cancel),
              ),
              TextButton(
                onPressed: () => Navigator.pop(context, true),
                style: TextButton.styleFrom(
                  foregroundColor: Theme.of(context).colorScheme.error,
                ),
                child: Text(context.l10n.delete),
              ),
            ],
          ),
        ) ??
        false;
    if (confirmed) unawaited(widget.onDelete());
  }

  void _addTagsFromField(String value) {
    final parsed = normalizeTags([..._draftTags, ...parseTags(value)]);
    if (parsed.length == _draftTags.length) return;
    _tagsController.clear();
    setState(() => _draftTags = parsed);
  }

  void _removeTag(String tag) {
    setState(() => _draftTags = [..._draftTags]..remove(tag));
  }

  Widget _buildTagEditor(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          key: Key('editTagsField-${widget.itemId}'),
          controller: _tagsController,
          decoration: InputDecoration(hintText: l10n.addTagsHint),
          textInputAction: TextInputAction.done,
          onSubmitted: _addTagsFromField,
        ),
        if (_draftTags.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final tag in _draftTags)
                  InputChip(
                    key: Key('editTagChip-${widget.itemId}-$tag'),
                    label: Text(tag),
                    onDeleted: () => _removeTag(tag),
                  ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildEditor(BuildContext context) {
    final l10n = context.l10n;
    final localizations = MaterialLocalizations.of(context);
    return Material(
      type: MaterialType.transparency,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: Key('editItemField-${widget.itemId}'),
                    controller: _controller,
                    focusNode: _editFocusNode,
                    autofocus: true,
                    maxLength: TodoItem.maxTextLength,
                    buildCounter:
                        (
                          context, {
                          required currentLength,
                          required isFocused,
                          required maxLength,
                        }) => null,
                    onSubmitted: (_) => unawaited(_save()),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.cancel,
                  onPressed: _cancel,
                ),
                ListenableBuilder(
                  listenable: _controller,
                  builder: (context, _) => IconButton(
                    icon: const Icon(ActionIcons.save),
                    tooltip: localizations.saveButtonLabel,
                    onPressed: _isValid(_controller.text.trim())
                        ? () => unawaited(_save())
                        : null,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Flexible(
                  child: TextButton.icon(
                    key: Key('dueDateButton-${widget.itemId}'),
                    onPressed: () => unawaited(_pickDueDate()),
                    icon: const Icon(ActionIcons.date),
                    label: Text(
                      widget.dueDate == null
                          ? l10n.dueDate
                          : _formatDueDate(context),
                      // Shrinks and wraps beside the two buttons instead of
                      // overflowing at a large text scale.
                      softWrap: true,
                      style: widget.dueDate == null
                          ? null
                          : TextStyle(
                              color: _dueDateColor(
                                Theme.of(context).colorScheme,
                              ),
                            ),
                    ),
                  ),
                ),
                if (widget.dueDate != null) ...[
                  IconButton(
                    key: Key('dueTimeButton-${widget.itemId}'),
                    icon: const Icon(ActionIcons.time),
                    tooltip: l10n.dueTime,
                    onPressed: () => unawaited(_pickDueTime()),
                  ),
                  IconButton(
                    key: Key('clearDueDateButton-${widget.itemId}'),
                    icon: const Icon(Icons.clear),
                    tooltip: l10n.clearDueDate,
                    onPressed: () => unawaited(_clearDueDate()),
                  ),
                ],
              ],
            ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: _buildPriorityPicker(context),
            ),
            if (!widget.isCompleted && !widget.isSubtask)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  key: Key('repeatButton-${widget.itemId}'),
                  onPressed: () => unawaited(_pickRecurrence()),
                  icon: const Icon(Icons.repeat),
                  label: Text(
                    recurrenceLabel(
                      l10n,
                      widget.recurrence,
                      widget.recurrenceInterval,
                    ),
                    softWrap: true,
                  ),
                ),
              ),
            TextField(
              key: Key('editNoteField-${widget.itemId}'),
              controller: _noteController,
              minLines: 1,
              maxLines: 4,
              maxLength: TodoItem.maxNoteLength,
              keyboardType: TextInputType.multiline,
              decoration: InputDecoration(hintText: l10n.note),
              buildCounter:
                  (
                    context, {
                    required currentLength,
                    required isFocused,
                    required maxLength,
                  }) => null,
            ),
            _buildTagEditor(context),
          ],
        ),
      ),
    );
  }

  /// The due date and, while the note is expanded, the note itself.
  Widget? _buildSubtitle(
    BuildContext context,
    bool completed,
    ThemeData theme,
  ) {
    final lines = <Widget>[
      if (widget.progressLabel != null)
        Text(
          widget.progressLabel!,
          key: Key('subtaskProgress-${widget.itemId}'),
          style: TextStyle(
            color: theme.colorScheme.onSurfaceVariant,
            decoration: completed ? TextDecoration.lineThrough : null,
          ),
        ),
      if (widget.dueDate != null)
        Text(
          _formatDueDate(context),
          key: Key('dueDateLabel-${widget.itemId}'),
          style: TextStyle(
            color: _dueDateColor(theme.colorScheme),
            decoration: completed ? TextDecoration.lineThrough : null,
          ),
        ),
      if (widget.recurrence != RecurrenceFrequency.none)
        Text(
          recurrenceLabel(
            context.l10n,
            widget.recurrence,
            widget.recurrenceInterval,
          ),
          key: Key('repeatLabel-${widget.itemId}'),
          style: TextStyle(
            color: theme.colorScheme.onSurfaceVariant,
            decoration: completed ? TextDecoration.lineThrough : null,
          ),
        ),
      if (widget.tags.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Wrap(
            spacing: 6,
            runSpacing: 4,
            children: [
              for (final tag in widget.tags)
                Chip(
                  key: Key('tagChip-${widget.itemId}-$tag'),
                  label: Text(tag),
                  labelStyle: theme.textTheme.labelSmall,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  padding: EdgeInsets.zero,
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
            ],
          ),
        ),
      if (widget.isNoteExpanded && widget.note.isNotEmpty)
        Text(
          widget.note,
          key: Key('noteText-${widget.itemId}'),
          style: TextStyle(
            color: theme.colorScheme.onSurfaceVariant,
            decoration: completed ? TextDecoration.lineThrough : null,
          ),
        ),
    ];
    if (lines.isEmpty) return null;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: lines,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isEditing) return _buildEditor(context);

    final theme = Theme.of(context);
    final completed = widget.isCompleted;
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        MediaQuery.reduceMotionOf(context);
    final l10n = context.l10n;
    final localizations = MaterialLocalizations.of(context);
    final showNote = widget.isNoteExpanded;
    final subtitle = _buildSubtitle(context, completed, theme);
    return Dismissible(
      key: ValueKey(widget.itemId),
      direction: DismissDirection.endToStart,
      // The list owns the removal animation; the tile only reports the delete.
      resizeDuration: null,
      background: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 24),
        decoration: BoxDecoration(color: theme.colorScheme.error.withAlpha(26)),
        child: Icon(Icons.delete, color: theme.colorScheme.error),
      ),
      confirmDismiss: (_) => widget.onDelete(),
      child: Semantics(
        // The row carries the details and opens the editor on tap, while the
        // checkbox stays its own control for completion. The note toggle is a
        // custom action instead, and Delete is Dismissible-only otherwise.
        label: [
          if (completed)
            l10n.completedItemLabel(widget.title)
          else
            l10n.incompleteItemLabel(widget.title),
          if (widget.progressLabel != null) widget.progressLabel!,
          if (widget.dueDate != null)
            '${l10n.dueDate} ${_formatDueDate(context)}',
          if (widget.recurrence != RecurrenceFrequency.none)
            recurrenceLabel(l10n, widget.recurrence, widget.recurrenceInterval),
          if (widget.priority != ItemPriority.none)
            '${l10n.priority} ${_priorityLabel(context, widget.priority)}',
          if (widget.tags.isNotEmpty) '${l10n.tags} ${widget.tags.join(', ')}',
          if (widget.note.isNotEmpty)
            if (showNote) widget.note else l10n.note,
        ].join(', '),
        onTap: _startEditing,
        customSemanticsActions: {
          if (widget.note.isNotEmpty)
            CustomSemanticsAction(
              label:
                  '${showNote ? localizations.expandedIconTapHint : localizations.collapsedIconTapHint} ${l10n.note}: ${widget.note}',
            ): widget.onToggleNote,
          CustomSemanticsAction(label: l10n.delete): () =>
              unawaited(_confirmDelete()),
        },
        child: Material(
          type: MaterialType.transparency,
          child: Padding(
            padding: widget.isSubtask
                ? const EdgeInsetsDirectional.only(start: 32)
                : EdgeInsets.zero,
            child: ListTile(
              onTap: _startEditing,
              leading: Checkbox(
                value: completed,
                semanticLabel: completed
                    ? l10n.completedItemLabel(widget.title)
                    : l10n.incompleteItemLabel(widget.title),
                onChanged: (_) => unawaited(_toggle()),
              ),
              title: ExcludeSemantics(
                child: Builder(
                  builder: (titleContext) => AnimatedDefaultTextStyle(
                    duration: reduceMotion
                        ? Duration.zero
                        : _completionDuration,
                    style: DefaultTextStyle.of(titleContext).style.copyWith(
                      decoration: completed
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                    child: Text(widget.title),
                  ),
                ),
              ),
              subtitle: subtitle == null
                  ? null
                  : ExcludeSemantics(child: subtitle),
              trailing:
                  widget.dragHandle == null &&
                      widget.note.isEmpty &&
                      widget.priority == ItemPriority.none &&
                      widget.onAddSubtask == null
                  ? null
                  : ExcludeSemantics(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ?widget.dragHandle,
                          if (widget.note.isNotEmpty)
                            IconButton(
                              key: Key('noteToggle-${widget.itemId}'),
                              icon: Icon(
                                showNote ? Icons.expand_less : Icons.notes,
                              ),
                              tooltip: l10n.note,
                              onPressed: widget.onToggleNote,
                            ),
                          if (widget.priority != ItemPriority.none)
                            Icon(
                              _priorityIcon,
                              key: Key('priorityMarker-${widget.itemId}'),
                              size: 20,
                              color: _priorityColor(
                                theme.colorScheme,
                              ).withValues(alpha: completed ? 0.5 : 1),
                            ),
                          if (widget.onAddSubtask != null)
                            IconButton(
                              key: Key('itemMenu-${widget.itemId}'),
                              icon: const Icon(
                                Icons.subdirectory_arrow_right,
                                size: 20,
                              ),
                              tooltip: l10n.addSubtask,
                              onPressed: widget.onAddSubtask,
                            ),
                        ],
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
