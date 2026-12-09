import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/global_search.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

/// Searches every list by list name and item text.
class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';
  bool _includeArchived = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() => _query = _controller.text);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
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
        child: Column(
          children: [
            SwitchListTile(
              key: const Key('includeArchivedToggle'),
              title: Text(context.l10n.archive),
              value: _includeArchived,
              onChanged: (value) => setState(() => _includeArchived = value),
            ),
            Expanded(
              child: ValueListenableBuilder<Box<ListModel>>(
                valueListenable: StorageService().getBoxNotifier(),
                builder: (context, _, _) {
                  final query = _query.trim();
                  if (query.isEmpty) return const SizedBox.shrink();
                  final groups = searchLists(
                    lists: StorageService().getAllLists(),
                    query: query,
                    includeArchived: _includeArchived,
                  );
                  if (groups.isEmpty) {
                    return NoResultsState(query: query, onClearSearch: _clear);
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
                          title: _HighlightedText(
                            text: group.list.name,
                            query: _query,
                          ),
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
                          title: _HighlightedText(
                            text: item.text,
                            query: _query,
                          ),
                          onTap: () => _openList(listName, itemId: item.id),
                        ),
                      };
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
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

/// Draws [text] with the query tokens shown in the primary colour.
class _HighlightedText extends StatelessWidget {
  const _HighlightedText({required this.text, required this.query});

  final String text;
  final String query;

  @override
  Widget build(BuildContext context) {
    final lower = text.toLowerCase();
    final ranges = <List<int>>[];
    for (final raw in query.trim().split(RegExp(r'\s+'))) {
      if (raw.isEmpty) continue;
      final token = raw.toLowerCase();
      var start = 0;
      while (true) {
        final found = lower.indexOf(token, start);
        if (found < 0) break;
        ranges.add([found, found + token.length]);
        start = found + token.length;
      }
    }
    if (ranges.isEmpty) return Text(text);
    ranges.sort((a, b) => a[0].compareTo(b[0]));

    final merged = <List<int>>[];
    for (final range in ranges) {
      if (merged.isNotEmpty && range[0] <= merged.last[1]) {
        if (range[1] > merged.last[1]) merged.last[1] = range[1];
      } else {
        merged.add(range);
      }
    }

    final highlight = TextStyle(
      color: Theme.of(context).colorScheme.primary,
      fontWeight: FontWeight.bold,
    );
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final range in merged) {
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
