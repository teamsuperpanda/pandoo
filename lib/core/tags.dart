// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:pandoo/models/list_model.dart';

/// Longest tag kept, in characters after normalisation.
const int maxTagLength = 24;

/// Most tags one item keeps; anything past this is ignored, never an error, so
/// a pasted list or an old backup cannot make an item unwritable.
const int maxTagsPerItem = 10;

/// The canonical form of one tag: trimmed, inner whitespace collapsed to a
/// single space and lower-cased, so "Work", " work " and "WORK" are one tag.
///
/// Returns null for input that is blank or too long to store.
String? normalizeTag(String raw) {
  final collapsed = raw.trim().replaceAll(RegExp(r'\s+'), ' ').toLowerCase();
  if (collapsed.isEmpty || collapsed.length > maxTagLength) return null;
  return collapsed;
}

/// Splits free-form input on commas only, so a tag may contain spaces.
List<String> parseTags(String input) => normalizeTags(input.split(','));

/// A canonical, de-duplicated, capped copy of [tags], keeping their order.
///
/// Invalid or overflowing entries are dropped rather than throwing, so a list
/// read from an old backup still imports.
List<String> normalizeTags(Iterable<String> tags) {
  final result = <String>[];
  final seen = <String>{};
  for (final raw in tags) {
    final tag = normalizeTag(raw);
    if (tag == null || !seen.add(tag)) continue;
    result.add(tag);
    if (result.length == maxTagsPerItem) break;
  }
  return result;
}

/// Every live item with its list, optionally narrowed to those carrying [tag].
Iterable<(ListModel, TodoItem)> liveTaggedItems(
  Iterable<ListModel> lists, {
  String? tag,
}) sync* {
  for (final list in lists) {
    for (final item in list.items) {
      if (item.isArchived) continue;
      if (tag != null && !item.tags.contains(tag)) continue;
      yield (list, item);
    }
  }
}

/// Every tag on a live item in [lists], de-duplicated.
Set<String> liveTags(Iterable<ListModel> lists) => {
  for (final (_, item) in liveTaggedItems(lists)) ...item.tags,
};

/// Every tag on a live (non-archived) item in [lists], with the number of items
/// carrying it, ordered alphabetically.
Map<String, int> tagCounts(List<ListModel> lists) {
  final counts = <String, int>{};
  for (final (_, item) in liveTaggedItems(lists)) {
    for (final tag in item.tags) {
      counts[tag] = (counts[tag] ?? 0) + 1;
    }
  }
  final ordered = counts.keys.toList()..sort();
  return {for (final tag in ordered) tag: counts[tag]!};
}
