// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

/// Every tag in the library with the number of items carrying it.
///
/// Tapping one opens the items that carry it across all lists.
class TagListScreen extends StatelessWidget {
  const TagListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Semantics(header: true, child: Text(context.l10n.tags)),
      ),
      body: ValueListenableBuilder<Box<ListModel>>(
        valueListenable: StorageService().getBoxNotifier(),
        builder: (context, _, _) {
          final counts = tagCounts(StorageService().getAllLists());
          if (counts.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  context.l10n.noTagsYet,
                  key: const Key('noTagsYet'),
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
            );
          }
          return ContentWidth(
            child: ListView(
              children: [
                for (final entry in counts.entries)
                  ListTile(
                    key: Key('tagTile-${entry.key}'),
                    leading: const Icon(Icons.sell_outlined),
                    title: Text(entry.key),
                    trailing: Text(context.l10n.itemsCount(entry.value)),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) => TaggedItemsScreen(tag: entry.key),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// The live items carrying [tag] across every list.
class TaggedItemsScreen extends StatelessWidget {
  const TaggedItemsScreen({required this.tag, super.key});

  final String tag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Semantics(header: true, child: Text(tag))),
      body: ValueListenableBuilder<Box<ListModel>>(
        valueListenable: StorageService().getBoxNotifier(),
        builder: (context, _, _) {
          final matches = <(ListModel, TodoItem)>[
            for (final list in StorageService().getAllLists())
              for (final item in list.items)
                if (!item.isArchived && item.tags.contains(tag)) (list, item),
          ];
          return ContentWidth(
            child: ListView(
              children: [
                for (final (list, item) in matches)
                  ListTile(
                    key: Key('taggedItem-${item.id}'),
                    leading: Icon(
                      item.isCompleted
                          ? Icons.check_circle_outline
                          : Icons.radio_button_unchecked,
                    ),
                    title: Text(
                      item.text,
                      style: item.isCompleted
                          ? const TextStyle(
                              decoration: TextDecoration.lineThrough,
                            )
                          : null,
                    ),
                    subtitle: Text(list.name),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (context) =>
                            DetailScreen(listTitle: list.name),
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
