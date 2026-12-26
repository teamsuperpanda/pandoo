import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/global_search.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

/// Searches every list by list name and item text.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  static const _debounce = Duration(milliseconds: 150);

  final TextEditingController _controller = TextEditingController();
  Timer? _debounceTimer;
  String _query = '';
  bool _includeArchived = false;
  SearchIndex _index = SearchIndex(const []);
  late final ValueListenable<Box<ListModel>> _notifier;

  @override
  void initState() {
    super.initState();
    _notifier = StorageService().getBoxNotifier()..addListener(_rebuildIndex);
    _rebuildIndex();
    _controller.addListener(_onQueryChanged);
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    _notifier.removeListener(_rebuildIndex);
    _controller.dispose();
    super.dispose();
  }

  void _rebuildIndex() {
    _index = SearchIndex(StorageService().getAllLists());
    if (mounted) setState(() {});
  }

  /// Searches only once typing pauses: every keystroke would otherwise re-run
  /// the search over the whole library.
  void _onQueryChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(_debounce, () {
      if (!mounted) return;
      final query = _controller.text.trim();
      if (query == _query) return;
      setState(() => _query = query);
    });
  }

  void _clear() {
    _controller.clear();
  }

  void _openList(String listName, {String? itemId}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) =>
            DetailScreen(listTitle: listName, focusItemId: itemId),
        settings: RouteSettings(name: '/detail/$listName'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          key: const Key('globalSearchField'),
          controller: _controller,
          autofocus: true,
          decoration: InputDecoration(
            hintText: context.l10n.searchItems,
            border: InputBorder.none,
          ),
          textInputAction: TextInputAction.search,
        ),
        actions: [
          if (_query.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear),
              tooltip: context.l10n.clearSearch,
              onPressed: _clear,
            ),
        ],
      ),
      body: SafeArea(
        child: ContentWidth(
          child: Column(
            children: [
              SwitchListTile(
                key: const Key('includeArchivedToggle'),
                title: Text(context.l10n.showArchived),
                value: _includeArchived,
                onChanged: (value) => setState(() => _includeArchived = value),
              ),
              Expanded(child: _results(context)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _results(BuildContext context) {
    if (_query.isEmpty) return const SizedBox.shrink();
    final groups = _index.search(
      query: _query,
      includeArchived: _includeArchived,
    );
    if (groups.isEmpty) {
      return NoResultsState(query: _query, onClearSearch: _clear);
    }
    final entries = <_SearchEntry>[
      for (final group in groups) ...[
        _GroupEntry(group),
        for (final match in group.items)
          _ItemEntry(group.list.name, match.item),
      ],
    ];
    return ListView.builder(
      itemCount: entries.length,
      itemBuilder: (context, index) {
        final entry = entries[index];
        return switch (entry) {
          _GroupEntry(:final group) => ListTile(
            leading: const Icon(Icons.list_alt),
            title: _HighlightedText(text: group.list.name, query: _query),
            onTap: () => _openList(group.list.name),
          ),
          _ItemEntry(:final listName, :final item) => ListTile(
            contentPadding: const EdgeInsetsDirectional.only(
              start: 32,
              end: 16,
            ),
            leading: Icon(
              item.isCompleted
                  ? Icons.check_circle_outline
                  : Icons.radio_button_unchecked,
            ),
            title: _HighlightedText(text: item.text, query: _query),
            onTap: () => _openList(listName, itemId: item.id),
          ),
        };
      },
    );
  }
}

sealed class _SearchEntry {}

class _GroupEntry extends _SearchEntry {
  _GroupEntry(this.group);

  final SearchGroup group;
}

class _ItemEntry extends _SearchEntry {
  _ItemEntry(this.listName, this.item);

  final String listName;
  final TodoItem item;
}

/// Draws [text] with the query tokens on a soft tertiaryContainer wash.
class _HighlightedText extends StatelessWidget {
  const _HighlightedText({required this.text, required this.query});

  final String text;
  final String query;

  @override
  Widget build(BuildContext context) {
    final ranges = highlightRanges(text, query);
    if (ranges.isEmpty) return Text(text);

    final highlight = TextStyle(
      backgroundColor: Theme.of(
        context,
      ).colorScheme.tertiaryContainer.withValues(alpha: 0.5),
    );
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final range in ranges) {
      if (range[0] > cursor) {
        spans.add(TextSpan(text: text.substring(cursor, range[0])));
      }
      spans.add(
        TextSpan(text: text.substring(range[0], range[1]), style: highlight),
      );
      cursor = range[1];
    }
    if (cursor < text.length) {
      spans.add(TextSpan(text: text.substring(cursor)));
    }
    return Text.rich(TextSpan(children: spans));
  }
}
