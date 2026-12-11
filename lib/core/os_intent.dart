// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:pandoo/core/agenda.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/models/list_model.dart';

/// The `pandoo://` link an OS add-item intent opens. It lands in the same
/// quick-add preview as the in-app button and the Android shortcuts.
Uri buildIntentAddLink(String text) => buildQuickAddLink(text);

/// The link that opens [listName]. The handler resolves it with
/// [findListByName], so a spoken name does not have to match the case.
Uri buildIntentListLink(String listName) =>
    Uri(scheme: deepLinkScheme, host: 'list', pathSegments: [listName]);

/// The link that opens the Today agenda.
Uri buildIntentTodayLink() => Uri(scheme: deepLinkScheme, host: 'today');

/// The list called [name], ignoring case and surrounding space, or null.
///
/// Intents take a spoken or typed name, so they cannot rely on the exact match
/// `StorageService.getList` does.
ListModel? findListByName(Iterable<ListModel> lists, String name) {
  final key = name.trim().toLowerCase();
  if (key.isEmpty) return null;
  for (final list in lists) {
    if (list.name.trim().toLowerCase() == key) return list;
  }
  return null;
}

/// The open items due today as `- item (list)` lines, in Today tab order.
///
/// This is what the iOS Read Today intent speaks, so it stays a plain string
/// that a Shortcuts dialog can show; an empty result means nothing is due.
String todaySummary(Iterable<ListModel> lists, DateTime now) => [
  for (final entry in dueToday(lists, now))
    '- ${entry.item.text} (${entry.list.name})',
].join('\n');
