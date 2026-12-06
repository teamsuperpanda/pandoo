import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/l10n/language_options.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Version of the backup document format, not of the Hive schema.
///
/// Bump this when a backup field is added, renamed or removed, and keep
/// [parseBackup] able to read the previous version.
const int backupSchemaVersion = 1;

/// File name for a backup taken on [date], for example
/// `pandoo-backup-2026-12-06.json`.
///
/// A second export on the same day passes [sequence] 2 and gets
/// `pandoo-backup-2026-12-06-2.json`, so an earlier backup is never replaced.
String backupFileName(DateTime date, {int? sequence}) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  final suffix = sequence == null || sequence <= 1 ? '' : '-$sequence';
  return 'pandoo-backup-${local.year}-$month-$day$suffix.json';
}

/// Builds the backup document for [lists] and [settings].
///
/// [hiveSchemaVersion] records the schema version the data was stored under so
/// an import can start its migrations from there instead of from 0.
Map<String, Object?> buildBackupDocument({
  required List<ListModel> lists,
  required Settings settings,
  required DateTime exportedAt,
  required int hiveSchemaVersion,
}) {
  return <String, Object?>{
    'schemaVersion': backupSchemaVersion,
    'hiveSchemaVersion': hiveSchemaVersion,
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

/// Builds and encodes the backup on a background isolate.
///
/// Mapping the lists and items to JSON maps happens inside the isolate too, so
/// a large library never blocks the UI thread.
Future<String> encodeBackup({
  required List<ListModel> lists,
  required Settings settings,
  required DateTime exportedAt,
  required int hiveSchemaVersion,
}) {
  return compute(_buildAndEncode, <String, Object?>{
    'lists': lists,
    'settings': settings,
    'exportedAt': exportedAt,
    'hiveSchemaVersion': hiveSchemaVersion,
  });
}

String _buildAndEncode(Map<String, Object?> input) {
  final document = buildBackupDocument(
    lists: (input['lists']! as List).cast<ListModel>(),
    settings: input['settings']! as Settings,
    exportedAt: input['exportedAt']! as DateTime,
    hiveSchemaVersion: input['hiveSchemaVersion']! as int,
  );
  return const JsonEncoder.withIndent('  ').convert(document);
}

/// Writes a date-named backup of [lists] and [settings] and returns the file.
///
/// A second export on the same day gets a `-2` (then `-3`, ...) suffix rather
/// than overwriting the earlier backup. [now], [directory] and
/// [hiveSchemaVersion] exist for tests; in the app the file lands in the
/// documents directory under the storage schema version.
Future<File> exportBackup({
  required List<ListModel> lists,
  required Settings settings,
  DateTime? now,
  Directory? directory,
  int hiveSchemaVersion = 0,
}) async {
  final exportedAt = now ?? DateTime.now();
  final json = await encodeBackup(
    lists: lists,
    settings: settings,
    exportedAt: exportedAt,
    hiveSchemaVersion: hiveSchemaVersion,
  );
  final targetDirectory = directory ?? await getApplicationDocumentsDirectory();
  final file = _unusedBackupFile(targetDirectory, exportedAt);
  await file.writeAsString(json, flush: true);
  return file;
}

File _unusedBackupFile(Directory directory, DateTime date) {
  for (var sequence = 1; ; sequence++) {
    final candidate = File(
      '${directory.path}/${backupFileName(date, sequence: sequence)}',
    );
    if (!candidate.existsSync()) return candidate;
  }
}

/// Hands [file] to the OS share sheet.
///
/// The settings dialog calls this after writing the backup, so the user can
/// send the file somewhere they can reach it. Tests inject their own function
/// in the dialog instead.
Future<void> shareBackupFile(File file) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'application/json')],
      subject: file.uri.pathSegments.last,
    ),
  );
}

/// A parsed backup document.
class BackupSnapshot {
  const BackupSnapshot({
    required this.schemaVersion,
    required this.hiveSchemaVersion,
    required this.exportedAt,
    required this.settings,
    required this.lists,
  });

  final int schemaVersion;

  /// Hive schema version the source data was stored under; 0 when absent.
  final int hiveSchemaVersion;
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
  if (schemaVersion < 1) {
    throw FormatException(
      'Backup schema version $schemaVersion is unknown; the oldest supported '
      'version is 1',
    );
  }
  if (schemaVersion > backupSchemaVersion) {
    throw FormatException(
      'Backup schema version $schemaVersion is newer than this app supports '
      '($backupSchemaVersion)',
    );
  }

  final hiveSchemaRaw = decoded['hiveSchemaVersion'];
  if (hiveSchemaRaw != null && (hiveSchemaRaw is! int || hiveSchemaRaw < 0)) {
    throw const FormatException(
      'Backup hiveSchemaVersion must be a non-negative number',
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
    hiveSchemaVersion: hiveSchemaRaw as int? ?? 0,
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
