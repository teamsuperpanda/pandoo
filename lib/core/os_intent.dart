// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:pandoo/core/agenda.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/models/list_model.dart';

/// The `pandoo://` link an OS add-item intent opens. It lands in the same
/// quick-add preview as the in-app button and the Android shortcuts.
Uri buildIntentAddLink(String text) => buildQuickAddLink(text);

/// The link that opens [listName]. The handler resolves it with
/// [findListByName], so a spoken name does not have to match the case, and
/// [Uri] percent-encodes a slash so a name like "Home/Work" stays one segment.
Uri buildIntentListLink(String listName) =>
    Uri(scheme: deepLinkScheme, host: 'list', pathSegments: [listName]);

/// The link that opens the Today and Upcoming agenda.
Uri buildIntentTodayLink() => Uri(scheme: deepLinkScheme, host: 'today');

/// The list called [name], preferring an exact name before ignoring case and
/// surrounding space.
///
/// Intents take a spoken or typed name, so they cannot rely on the exact match
/// `StorageService.getList` does. An exact name wins even when another list
/// differs only by case, so a typed link never lands in the wrong list.
ListModel? findListByName(Iterable<ListModel> lists, String name) {
  final trimmed = name.trim();
  if (trimmed.isEmpty) return null;
  for (final list in lists) {
    if (list.name == trimmed) return list;
  }
  final key = trimmed.toLowerCase();
  for (final list in lists) {
    if (list.name.trim().toLowerCase() == key) return list;
  }
  return null;
}

/// The open items due today as `- item (list)` lines, in Today tab order.
///
/// This is what an OS Read Today intent speaks, so it stays a plain string
/// that a Shortcuts dialog can show; an empty result means nothing is due.
String todaySummary(Iterable<ListModel> lists, DateTime now) => [
  for (final entry in dueToday(lists, now))
    '- ${entry.item.text} (${entry.list.name})',
].join('\n');

/// Prefix of the date stamp on the `today.txt` snapshot.
const String todaySnapshotDatePrefix = 'date=';

/// The local calendar day of [now] as `YYYY-MM-DD`, the snapshot's date stamp.
String todaySnapshotDate(DateTime now) {
  final local = now.toLocal();
  String two(int value) => value.toString().padLeft(2, '0');
  return '${local.year.toString().padLeft(4, '0')}-'
      '${two(local.month)}-${two(local.day)}';
}

/// The `today.txt` document: a `date=YYYY-MM-DD` stamp followed by the
/// [todaySummary] lines.
///
/// The stamp lets a native reader reject yesterday's snapshot instead of
/// answering the first Read Today of a new day with stale items. An empty day
/// still writes the stamp, so the reader can tell "nothing due" from "no file".
String buildTodaySnapshot(Iterable<ListModel> lists, DateTime now) {
  final stamp = '$todaySnapshotDatePrefix${todaySnapshotDate(now)}';
  final summary = todaySummary(lists, now);
  return summary.isEmpty ? stamp : '$stamp\n$summary';
}
