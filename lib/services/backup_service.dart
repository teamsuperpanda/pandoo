import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/l10n/language_options.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// Version of the backup document format, not of the Hive schema.
///
/// Bump this when a backup field is added, renamed or removed, and keep
/// [parseBackup] able to read the previous version.
const int backupSchemaVersion = 2;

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
                'isArchived': item.isArchived,
                'completedAt': item.completedAt?.toUtc().toIso8601String(),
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
    throw const FormatException('Backup file must contain a JSON object');
  }

  final schemaVersion = decoded['schemaVersion'];
  if (schemaVersion == null) {
    throw const FormatException('Backup is missing the schemaVersion field');
  }
  if (schemaVersion is! int) {
    throw const FormatException('Backup schemaVersion must be a number');
  }
  if (schemaVersion < 1) {
    throw const FormatException(
      'Backup schema version 0 or lower is not supported; this app reads '
      'version 1 and later',
    );
  }
  if (schemaVersion > backupSchemaVersion) {
    throw FormatException(
      'Backup schema version $schemaVersion is newer than this app supports '
      '(reads up to $backupSchemaVersion). Update the app to import it.',
    );
  }

  final hiveSchemaRaw = decoded['hiveSchemaVersion'];
  if (hiveSchemaRaw != null && (hiveSchemaRaw is! int || hiveSchemaRaw < 0)) {
    throw const FormatException(
      'Backup hiveSchemaVersion must be a non-negative number',
    );
  }

  final exportedAtRaw = decoded['exportedAt'];
  if (exportedAtRaw == null) {
    throw const FormatException('Backup is missing the exportedAt field');
  }
  if (exportedAtRaw is! String) {
    throw const FormatException('Backup exportedAt must be a string');
  }
  final exportedAt = DateTime.tryParse(exportedAtRaw);
  if (exportedAt == null) {
    throw FormatException('Backup exportedAt is not a date: $exportedAtRaw');
  }

  final listsRaw = decoded['lists'];
  if (listsRaw == null) {
    throw const FormatException('Backup is missing the lists field');
  }
  if (listsRaw is! List) {
    throw const FormatException('Backup lists must be a list');
  }

  final lists = [
    for (final entry in listsRaw) _listFromJson(_asMap(entry, 'list')),
  ];
  final seenNames = <String>{};
  for (final list in lists) {
    if (!seenNames.add(list.name)) {
      throw FormatException(
        'Backup has two lists named "${list.name}". Rename one of them in the '
        'backup file and import it again.',
      );
    }
  }

  return BackupSnapshot(
    schemaVersion: schemaVersion,
    hiveSchemaVersion: hiveSchemaRaw as int? ?? 0,
    exportedAt: exportedAt,
    settings: _settingsFromJson(decoded['settings']),
    lists: lists,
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
    locale: localeRaw == null
        ? null
        : localeFromTag(_asString(localeRaw, 'settings.locale')),
    theme:
        ThemeMode.values.asNameMap()[themeRaw] ??
        (throw FormatException('Unknown backup theme: $themeRaw')),
    fabAnimation: fabAnimation,
  );
}

ListModel _listFromJson(Map<String, Object?> json) {
  final name = _asString(json['name'], 'list name').trim();
  if (name.isEmpty) {
    throw const FormatException('Backup has a list with an empty name');
  }
  if (name.length > ListModel.maxNameLength) {
    throw FormatException(
      'Backup list name "$name" is longer than ${ListModel.maxNameLength} '
      'characters',
    );
  }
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
    name: name,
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
  final text = _asString(json['text'], 'item text').trim();
  if (text.isEmpty) {
    throw const FormatException('Backup has an item with empty text');
  }
  if (text.length > TodoItem.maxTextLength) {
    throw const FormatException(
      'Backup item text is longer than ${TodoItem.maxTextLength} characters',
    );
  }
  final completedAtRaw = json['completedAt'];
  return TodoItem(
    id: _asString(json['id'], 'item id'),
    text: text,
    isCompleted: isCompleted,
    isArchived: _optionalBool(json['isArchived'], 'Backup item isArchived'),
    completedAt: _optionalDate(completedAtRaw, 'Backup item completedAt'),
  );
}

bool _optionalBool(Object? value, String field) {
  if (value == null) return false;
  if (value is! bool) throw FormatException('$field must be a bool');
  return value;
}

DateTime? _optionalDate(Object? value, String field) {
  if (value == null) return null;
  if (value is! String) throw FormatException('$field must be text');
  final parsed = DateTime.tryParse(value);
  if (parsed == null) throw FormatException('$field is not a date: $value');
  return parsed;
}

Map<String, Object?> _asMap(Object? value, String what) {
  if (value == null) {
    throw FormatException('Backup is missing the $what field');
  }
  if (value is! Map<String, Object?>) {
    throw FormatException('Backup $what must be an object');
  }
  return value;
}

String _asString(Object? value, String field) {
  if (value is! String) {
    throw FormatException('Backup $field must be text');
  }
  return value;
}

/// A user-facing import error that already names the offending file.
class BackupImportException implements Exception {
  const BackupImportException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// A backup file the user chose, read as text.
class PickedBackup {
  const PickedBackup({required this.name, required this.contents});

  final String name;
  final String contents;
}

/// Opens the platform file picker and reads the chosen backup.
///
/// Returns null when the user cancels. Any read failure is reported as a
/// [BackupImportException] so the dialog can name the file.
Future<PickedBackup?> pickBackupFile() async {
  final file = await FilePicker.pickFile(
    type: FileType.custom,
    allowedExtensions: const ['json'],
  );
  if (file == null) return null;
  try {
    final contents = utf8.decode(await file.readAsBytes());
    return PickedBackup(name: file.name, contents: contents);
  } on Object catch (error) {
    throw BackupImportException('${file.name} could not be read: $error');
  }
}

/// Parses [source], prefixing any validation error with [fileName].
BackupSnapshot parseBackupFile(String fileName, String source) {
  try {
    return parseBackup(source);
  } on FormatException catch (error) {
    throw BackupImportException('$fileName: ${error.message}');
  }
}

/// How an imported backup is applied to the current library.
enum BackupImportMode { merge, replace }

/// Counts of what importing a backup would add or replace.
class BackupImportPreview {
  const BackupImportPreview({
    required this.snapshot,
    required this.newLists,
    required this.replacedLists,
    required this.newItems,
    required this.replacedItems,
  });

  final BackupSnapshot snapshot;
  final int newLists;
  final int replacedLists;
  final int newItems;
  final int replacedItems;
}

/// Compares [snapshot] against the [current] lists and counts the changes.
BackupImportPreview previewBackup(
  BackupSnapshot snapshot,
  List<ListModel> current,
) {
  final byName = {for (final list in current) list.name: list};
  var newLists = 0;
  var replacedLists = 0;
  var newItems = 0;
  var replacedItems = 0;
  for (final list in snapshot.lists) {
    final existing = byName[list.name];
    if (existing == null) {
      newLists++;
      newItems += list.items.length;
      continue;
    }
    replacedLists++;
    final ids = {for (final item in existing.items) item.id};
    for (final item in list.items) {
      if (ids.contains(item.id)) {
        replacedItems++;
      } else {
        newItems++;
      }
    }
  }
  return BackupImportPreview(
    snapshot: snapshot,
    newLists: newLists,
    replacedLists: replacedLists,
    newItems: newItems,
    replacedItems: replacedItems,
  );
}

/// What an import did, plus the safety copy written before a replace.
class BackupImportResult {
  const BackupImportResult({required this.preview, this.preImportBackup});

  final BackupImportPreview preview;

  /// The backup of the previous library, written in replace mode; null in
  /// merge mode. The dialog shares it so the user can reach the file.
  final File? preImportBackup;
}

/// Validates [picked] and writes it to [storage].
///
/// Replace mode first writes a pre-import backup of the current lists and
/// settings, so the previous library is recoverable if the user changes their
/// mind. [StorageService.importLists] rolls back on a partial write.
Future<BackupImportResult> importBackup({
  required PickedBackup picked,
  required StorageService storage,
  required Settings settings,
  BackupImportMode mode = BackupImportMode.merge,
  Directory? backupDirectory,
  DateTime? now,
}) async {
  final snapshot = parseBackupFile(picked.name, picked.contents);
  final replace = mode == BackupImportMode.replace;
  if (replace && snapshot.lists.isEmpty) {
    throw BackupImportException(
      '${picked.name} has no lists, so there is nothing to replace. '
      'Choose merge instead, or import a backup that contains lists.',
    );
  }
  final current = storage.getAllLists();
  final preview = previewBackup(snapshot, current);
  File? preImportBackup;
  if (replace) {
    preImportBackup = await exportBackup(
      lists: current,
      settings: settings,
      directory: backupDirectory,
      now: now,
      hiveSchemaVersion: storage.schemaVersion ?? 0,
    );
  }
  await storage.importLists(snapshot.lists, replace: replace);
  return BackupImportResult(preview: preview, preImportBackup: preImportBackup);
}
