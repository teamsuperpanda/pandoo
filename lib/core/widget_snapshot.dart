// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:convert';

import 'package:pandoo/core/agenda.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/models/list_model.dart';

/// Most items a widget shows. A larger snapshot gains nothing: both native
/// layouts clip what does not fit.
const int widgetMaxItems = 5;

/// One item line in a [WidgetSnapshot].
class WidgetSnapshotItem {
  const WidgetSnapshotItem({
    required this.id,
    required this.text,
    required this.completeUri,
    this.due,
  });

  factory WidgetSnapshotItem.fromJson(Map<String, Object?> json) {
    return WidgetSnapshotItem(
      id: json['id']! as String,
      text: json['text']! as String,
      due: json['due'] as String?,
      completeUri: Uri.parse(json['completeUri']! as String),
    );
  }

  final String id;
  final String text;

  /// ISO-8601 UTC instant, or null when the item has no due date.
  final String? due;

  /// The link a widget opens to complete this item.
  final Uri completeUri;

  Map<String, Object?> toJson() => {
    'id': id,
    'text': text,
    'due': due,
    'completeUri': completeUri.toString(),
  };
}

/// The data contract between the app and both home-screen widgets.
///
/// Dart renders this document and writes it to the platform store the widget
/// process can read: Android `SharedPreferences` and the iOS App Group
/// defaults. The native code only formats it, so both widgets show the same
/// title, order and links without reimplementing any selection logic.
class WidgetSnapshot {
  const WidgetSnapshot({
    required this.title,
    required this.openUri,
    required this.items,
    this.listName,
  });

  factory WidgetSnapshot.fromJson(Map<String, Object?> json) {
    return WidgetSnapshot(
      title: json['title']! as String,
      listName: json['listName'] as String?,
      openUri: Uri.parse(json['openUri']! as String),
      items: [
        for (final item in json['items']! as List<Object?>)
          WidgetSnapshotItem.fromJson(item! as Map<String, Object?>),
      ],
    );
  }

  /// The header: the list name, or the localized "Today".
  final String title;

  /// The list shown, or null when the widget mirrors Today.
  final String? listName;

  /// Opens the list this widget mirrors.
  final Uri openUri;

  final List<WidgetSnapshotItem> items;

  String encode() => jsonEncode(toJson());

  Map<String, Object?> toJson() => {
    'title': title,
    'listName': listName,
    'openUri': openUri.toString(),
    'items': [for (final item in items) item.toJson()],
  };

  /// Reads a document back, or null when it is missing or malformed. A widget
  /// left holding an old half-written document shows its empty state instead
  /// of crashing.
  static WidgetSnapshot? decode(String? json) {
    if (json == null) return null;
    try {
      final decoded = jsonDecode(json);
      if (decoded is! Map<String, Object?>) return null;
      return WidgetSnapshot.fromJson(decoded);
    } on Object {
      return null;
    }
  }
}

/// Builds the snapshot for [listName], or for Today when it is null. [title] is
/// the localized label the widget header shows.
///
/// Today is the same set the Today tab lists: open items due on [now]'s local
/// day. A list shows its open items in manual order. Only open items appear,
/// so a widget check-off always completes rather than reopens.
WidgetSnapshot buildWidgetSnapshot({
  required List<ListModel> lists,
  required String? listName,
  required String title,
  required DateTime now,
}) {
  if (listName == null) {
    return WidgetSnapshot(
      title: title,
      openUri: Uri(scheme: deepLinkScheme, host: 'today'),
      items: [
        for (final entry in dueToday(lists, now).take(widgetMaxItems))
          WidgetSnapshotItem(
            id: entry.item.id,
            text: entry.item.text,
            due: entry.item.dueDate?.toUtc().toIso8601String(),
            completeUri: buildCompleteItemLink(
              listName: entry.list.name,
              itemId: entry.item.id,
            ),
          ),
      ],
    );
  }

  ListModel? list;
  for (final candidate in lists) {
    if (candidate.name == listName) {
      list = candidate;
      break;
    }
  }
  final open = [
    for (final item in list?.items ?? const <TodoItem>[])
      if (!item.isCompleted && !item.isArchived) item,
  ]..sort((a, b) => a.order.compareTo(b.order));

  return WidgetSnapshot(
    title: title,
    listName: listName,
    openUri: Uri(
      scheme: deepLinkScheme,
      host: 'list',
      pathSegments: [listName],
    ),
    items: [
      for (final item in open.take(widgetMaxItems))
        WidgetSnapshotItem(
          id: item.id,
          text: item.text,
          due: item.dueDate?.toUtc().toIso8601String(),
          completeUri: buildCompleteItemLink(
            listName: listName,
            itemId: item.id,
          ),
        ),
    ],
  );
}
