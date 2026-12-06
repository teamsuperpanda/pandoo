import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/l10n/language_options.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:path_provider/path_provider.dart';

/// Version of the backup document format, not of the Hive schema.
///
/// Bump this when a backup field is added, renamed or removed, and keep
/// [parseBackup] able to read the previous version.
const int backupSchemaVersion = 1;

/// File name for a backup taken on [date], for example
/// `pandoo-backup-2026-12-06.json`.
String backupFileName(DateTime date) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return 'pandoo-backup-${local.year}-$month-$day.json';
}

/// Builds the backup document for [lists] and [settings].
///
/// The result holds only values that are JSON-encodable, so it can be sent to
/// [encodeBackup] and encoded on a background isolate.
Map<String, Object?> buildBackupDocument({
  required List<ListModel> lists,
  required Settings settings,
  required DateTime exportedAt,
}) {
  return <String, Object?>{
    'schemaVersion': backupSchemaVersion,
    'exportedAt': exportedAt.toUtc().toIso8601String(),
    'settings': <String, Object?>{
      'locale': settings.locale == null
          ? null
          : tagFromLocale(settings.locale!),
      'theme': settings.theme.name,
      'fabAnimation': settings.fabAnimation,
    },
    'lists': [
      for (final list in lists)
        <String, Object?>{
          'name': list.name,
          'order': list.order,
          'pinned': list.pinned,
          'items': [
            for (final item in list.items)
              <String, Object?>{
                'id': item.id,
                'text': item.text,
                'isCompleted': item.isCompleted,
              },
          ],
        },
    ],
  };
}

/// Encodes [document] as pretty JSON on a background isolate.
///
/// The document is plain data, so a large library never blocks the UI thread.
Future<String> encodeBackup(Map<String, Object?> document) {
  return compute(_encodeDocument, document);
}

String _encodeDocument(Map<String, Object?> document) {
  return const JsonEncoder.withIndent('  ').convert(document);
}

/// Writes a date-named backup of [lists] and [settings] and returns the file.
///
/// [now] and [directory] exist for tests; in the app the file lands in the
/// documents directory.
Future<File> exportBackup({
  required List<ListModel> lists,
  required Settings settings,
  DateTime? now,
  Directory? directory,
}) async {
  final exportedAt = now ?? DateTime.now();
  final document = buildBackupDocument(
    lists: lists,
    settings: settings,
    exportedAt: exportedAt,
  );
  final json = await encodeBackup(document);
  final targetDirectory = directory ?? await getApplicationDocumentsDirectory();
  final file = File('${targetDirectory.path}/${backupFileName(exportedAt)}');
  await file.writeAsString(json, flush: true);
  return file;
}

/// A parsed backup document.
class BackupSnapshot {
  const BackupSnapshot({
    required this.schemaVersion,
    required this.exportedAt,
    required this.settings,
    required this.lists,
  });

  final int schemaVersion;
  final DateTime exportedAt;
  final Settings settings;
  final List<ListModel> lists;
}

/// Parses a backup document, throwing [FormatException] on malformed input.
///
/// Backs the round-trip test today and the import flow later.
BackupSnapshot parseBackup(String source) {
  final decoded = jsonDecode(source);
  if (decoded is! Map<String, Object?>) {
    throw const FormatException('Backup root must be a JSON object');
  }

  final schemaVersion = decoded['schemaVersion'];
  if (schemaVersion is! int) {
    throw const FormatException('Backup schemaVersion must be a number');
  }
  if (schemaVersion > backupSchemaVersion) {
    throw FormatException(
      'Backup schema version $schemaVersion is newer than this app supports '
      '($backupSchemaVersion)',
    );
  }

  final exportedAtRaw = decoded['exportedAt'];
  if (exportedAtRaw is! String) {
    throw const FormatException('Backup exportedAt must be a string');
  }
  final exportedAt = DateTime.tryParse(exportedAtRaw);
  if (exportedAt == null) {
    throw FormatException('Backup exportedAt is not a date: $exportedAtRaw');
  }

  final listsRaw = decoded['lists'];
  if (listsRaw is! List) {
    throw const FormatException('Backup lists must be a list');
  }

  return BackupSnapshot(
    schemaVersion: schemaVersion,
    exportedAt: exportedAt,
    settings: _settingsFromJson(decoded['settings']),
    lists: [for (final entry in listsRaw) _listFromJson(_asMap(entry, 'list'))],
  );
}

Settings _settingsFromJson(Object? value) {
  final json = _asMap(value, 'settings');
  final localeRaw = json['locale'];
  final themeRaw = json['theme'];
  if (themeRaw is! String) {
    throw const FormatException('Backup settings.theme must be a string');
  }
  final fabAnimation = json['fabAnimation'];
  if (fabAnimation is! bool) {
    throw const FormatException('Backup settings.fabAnimation must be a bool');
  }
  return Settings(
    locale: localeRaw == null ? null : localeFromTag(_asString(localeRaw)),
    theme:
        ThemeMode.values.asNameMap()[themeRaw] ??
        (throw FormatException('Unknown backup theme: $themeRaw')),
    fabAnimation: fabAnimation,
  );
}

ListModel _listFromJson(Map<String, Object?> json) {
  final order = json['order'];
  if (order is! int) {
    throw const FormatException('Backup list order must be a number');
  }
  final pinned = json['pinned'];
  if (pinned is! bool) {
    throw const FormatException('Backup list pinned must be a bool');
  }
  final itemsRaw = json['items'];
  if (itemsRaw is! List) {
    throw const FormatException('Backup list items must be a list');
  }
  return ListModel(
    name: _asString(json['name']),
    order: order,
    pinned: pinned,
    items: [for (final entry in itemsRaw) _itemFromJson(_asMap(entry, 'item'))],
  );
}

TodoItem _itemFromJson(Map<String, Object?> json) {
  final isCompleted = json['isCompleted'];
  if (isCompleted is! bool) {
    throw const FormatException('Backup item isCompleted must be a bool');
  }
  return TodoItem(
    id: _asString(json['id']),
    text: _asString(json['text']),
    isCompleted: isCompleted,
  );
}

Map<String, Object?> _asMap(Object? value, String what) {
  if (value is! Map<String, Object?>) {
    throw FormatException('Backup $what must be an object');
  }
  return value;
}

String _asString(Object? value) {
  if (value is! String) {
    throw const FormatException('Backup string field is missing or not text');
  }
  return value;
}
