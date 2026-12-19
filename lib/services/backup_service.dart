import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cryptography/cryptography.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/core/due_date.dart';
import 'package:pandoo/core/recurrence.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/core/theme/app_accent.dart';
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
const int backupSchemaVersion = 10;

/// Marks the JSON wrapper of a password-protected backup.
const String encryptedBackupFormat = 'pandoo-encrypted-backup';

/// Version of the encrypted wrapper format.
const int encryptedBackupVersion = 1;

/// PBKDF2-HMAC-SHA256 work factor used for the export passphrase.
///
/// Written into every encrypted file, so raising it never breaks old backups.
const int backupKdfIterations = 600000;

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
      'accent': settings.accent,
    },
    'lists': [
      for (final list in lists)
        <String, Object?>{
          'name': list.name,
          'order': list.order,
          'pinned': list.pinned,
          'icon': list.icon,
          'color': list.color,
          'items': [
            for (final item in list.items)
              <String, Object?>{
                'id': item.id,
                'text': item.text,
                'isCompleted': item.isCompleted,
                'isArchived': item.isArchived,
                'completedAt': item.completedAt?.toUtc().toIso8601String(),
                'dueDate': serializeDueDate(
                  item.dueDate,
                  hasTime: item.hasDueTime,
                ),
                'hasDueTime': item.hasDueTime,
                'priority': item.priority.name,
                'note': item.note,
                'order': item.order,
                'tags': item.tags,
                'parentId': item.parentId,
                'repeat': item.recurrence.name,
                'repeatInterval': item.recurrenceInterval,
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

/// Encrypts a plain backup [json] with [passphrase] and returns the wrapper.
///
/// The wrapper is JSON so an import can recognise it before asking for the
/// passphrase. AES-256-GCM authenticates the content, so a wrong passphrase
/// fails instead of yielding garbage.
Future<String> encryptBackup(String json, String passphrase) async {
  if (passphrase.trim().isEmpty) {
    throw ArgumentError.value(
      passphrase,
      'passphrase',
      'An encrypted backup needs a non-blank passphrase',
    );
  }
  final random = Random.secure();
  final salt = List<int>.generate(16, (_) => random.nextInt(256));
  final key = await Pbkdf2.hmacSha256(
    iterations: backupKdfIterations,
    bits: 256,
  ).deriveKeyFromPassword(password: passphrase, nonce: salt);
  final cipher = AesGcm.with256bits();
  final secretBox = await cipher.encrypt(
    utf8.encode(json),
    secretKey: key,
    nonce: cipher.newNonce(),
  );
  return const JsonEncoder.withIndent('  ').convert(<String, Object?>{
    'format': encryptedBackupFormat,
    'version': encryptedBackupVersion,
    'kdf': 'PBKDF2-HMAC-SHA256',
    'iterations': backupKdfIterations,
    'cipher': 'AES-256-GCM',
    'salt': base64Encode(salt),
    'nonce': base64Encode(secretBox.nonce),
    'mac': base64Encode(secretBox.mac.bytes),
    'cipherText': base64Encode(secretBox.cipherText),
  });
}

/// True when [source] is an encrypted backup wrapper.
bool isEncryptedBackup(String source) {
  try {
    final decoded = jsonDecode(source);
    return decoded is Map<String, Object?> &&
        decoded['format'] == encryptedBackupFormat;
  } on FormatException {
    return false;
  }
}

/// Decrypts [source] with [passphrase], returning the plain backup JSON.
///
/// Throws [BackupImportException] naming [fileName] when the passphrase is
/// wrong or the file is damaged. Nothing is written, so a wrong passphrase
/// cannot leave a partial backup behind.
Future<String> decryptBackup(
  String fileName,
  String source,
  String passphrase,
) async {
  try {
    return await _decryptBackup(source, passphrase);
  } on BackupImportException catch (error) {
    throw BackupImportException('$fileName: ${error.message}');
  } on FormatException catch (error) {
    throw BackupImportException('$fileName: ${error.message}');
  }
}

Future<String> _decryptBackup(String source, String passphrase) async {
  final wrapper = jsonDecode(source);
  if (wrapper is! Map<String, Object?>) {
    throw const FormatException('Encrypted backup must be a JSON object');
  }
  if (wrapper['version'] != encryptedBackupVersion) {
    throw FormatException(
      'Encrypted backup version ${wrapper['version']} is not supported',
    );
  }
  if (wrapper['kdf'] != 'PBKDF2-HMAC-SHA256' ||
      wrapper['cipher'] != 'AES-256-GCM') {
    throw const FormatException('Unsupported encrypted backup algorithm');
  }
  final iterations = wrapper['iterations'];
  if (iterations is! int || iterations < 1 || iterations > 1000000) {
    throw const FormatException('Encrypted backup has invalid KDF parameters');
  }
  final key = await Pbkdf2.hmacSha256(iterations: iterations, bits: 256)
      .deriveKeyFromPassword(
        password: passphrase,
        nonce: _base64Field(wrapper, 'salt'),
      );
  final secretBox = SecretBox(
    _base64Field(wrapper, 'cipherText'),
    nonce: _base64Field(wrapper, 'nonce'),
    mac: Mac(_base64Field(wrapper, 'mac')),
  );
  try {
    return utf8.decode(
      await AesGcm.with256bits().decrypt(secretBox, secretKey: key),
    );
  } on SecretBoxAuthenticationError {
    throw const BackupImportException(
      'The passphrase is wrong or the file is damaged. Nothing was imported.',
    );
  }
}

List<int> _base64Field(Map<String, Object?> wrapper, String name) {
  final value = wrapper[name];
  if (value is! String) {
    throw FormatException('Encrypted backup is missing $name');
  }
  try {
    return base64Decode(value);
  } on FormatException {
    throw FormatException('Encrypted backup $name is not base64');
  }
}

/// Writes a date-named backup of [lists] and [settings] and returns the file.
///
/// A second export on the same day gets a `-2` (then `-3`, ...) suffix rather
/// than overwriting the earlier backup. [now], [directory] and
/// [hiveSchemaVersion] exist for tests; in the app the file lands in the
/// documents directory under the storage schema version. When [passphrase] is
/// given the document is encrypted with AES-256-GCM; the passphrase is never
/// stored, so a lost passphrase means a lost backup.
Future<File> exportBackup({
  required List<ListModel> lists,
  required Settings settings,
  DateTime? now,
  Directory? directory,
  int hiveSchemaVersion = 0,
  String? passphrase,
}) async {
  if (passphrase != null && passphrase.trim().isEmpty) {
    throw ArgumentError.value(
      passphrase,
      'passphrase',
      'A blank passphrase would make an unopenable file; pass null for a '
          'plain backup',
    );
  }
  final exportedAt = now ?? DateTime.now();
  var json = await encodeBackup(
    lists: lists,
    settings: settings,
    exportedAt: exportedAt,
    hiveSchemaVersion: hiveSchemaVersion,
  );
  if (passphrase != null) {
    json = await encryptBackup(json, passphrase);
  }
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

/// Hands the exported raw bytes to the OS share sheet, so the user can move
/// them off the device instead of hunting for a sandbox path.
Future<void> shareRawDataFile(File file) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'application/octet-stream')],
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
  final accentRaw = json['accent'] ?? AppAccent.green.name;
  if (accentRaw is! String) {
    throw const FormatException('Backup settings.accent must be a string');
  }
  return Settings(
    locale: localeRaw == null
        ? null
        : localeFromTag(_asString(localeRaw, 'settings.locale')),
    theme:
        ThemeMode.values.asNameMap()[themeRaw] ??
        (throw FormatException('Unknown backup theme: $themeRaw')),
    fabAnimation: fabAnimation,
    accent: accentRaw,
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
    icon: _optionalIcon(json['icon']),
    color: _optionalColor(json['color']),
    items: [
      // A backup written before items carried an order keeps its sequence.
      for (final (index, entry) in itemsRaw.indexed)
        _itemFromJson(_asMap(entry, 'item'), fallbackOrder: index),
    ],
  );
}

TodoItem _itemFromJson(Map<String, Object?> json, {int fallbackOrder = 0}) {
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
  final note = _optionalString(json['note'], 'Backup item note').trim();
  if (note.length > TodoItem.maxNoteLength) {
    throw const FormatException(
      'Backup item note is longer than ${TodoItem.maxNoteLength} characters',
    );
  }
  final completedAtRaw = json['completedAt'];
  final recurrence = isCompleted
      ? RecurrenceFrequency.none
      : _optionalRecurrence(json['repeat'], 'Backup item repeat');
  return TodoItem(
    id: _asString(json['id'], 'item id'),
    text: text,
    isCompleted: isCompleted,
    isArchived: _optionalBool(json['isArchived'], 'Backup item isArchived'),
    completedAt: _optionalDate(completedAtRaw, 'Backup item completedAt'),
    dueDate: _optionalDate(json['dueDate'], 'Backup item dueDate'),
    hasDueTime: _optionalBool(json['hasDueTime'], 'Backup item hasDueTime'),
    priorityIndex: _optionalPriority(
      json['priority'],
      'Backup item priority',
    ).index,
    note: note,
    order: _optionalInt(json['order'], 'Backup item order') ?? fallbackOrder,
    tags: normalizeTags(_optionalStrings(json['tags'], 'Backup item tags')),
    parentId: _optionalParentId(json['parentId']),
    recurrenceIndex: recurrence.index,
    recurrenceInterval:
        (_optionalInt(json['repeatInterval'], 'Backup item repeatInterval') ??
                1)
            .clamp(1, maxRecurrenceInterval),
  );
}

/// A backup written before subtasks existed has no field, which reads as top
/// level. An empty value is treated the same way; a parent id that is not in
/// the list renders as top level too.
String? _optionalParentId(Object? value) {
  if (value == null) return null;
  if (value is! String) {
    throw const FormatException('Backup item parentId must be text');
  }
  final trimmed = value.trim();
  return trimmed.isEmpty ? null : trimmed;
}

/// A record written before [TodoItem.order] existed has no field, so the caller
/// falls back to the item's position in the document.
int? _optionalInt(Object? value, String field) {
  if (value == null) return null;
  if (value is! int) throw FormatException('$field must be a number');
  return value;
}

/// A record written before a text field existed has no field, which reads as
/// empty.
String _optionalString(Object? value, String field) {
  if (value == null) return '';
  if (value is! String) throw FormatException('$field must be text');
  return value;
}

/// A record written before tags existed has no field, which reads as none.
/// Entries are canonicalised on the way in, so an imported item cannot carry a
/// duplicate or an over-long tag.
List<String> _optionalStrings(Object? value, String field) {
  if (value == null) return const [];
  if (value is! List) throw FormatException('$field must be a list');
  return [
    for (final entry in value)
      if (entry is String)
        entry
      else
        throw FormatException('$field must be a list of text'),
  ];
}

/// A record written before priorities existed has no field, which reads as
/// [ItemPriority.none].
ItemPriority _optionalPriority(Object? value, String field) {
  if (value == null) return ItemPriority.none;
  if (value is! String) throw FormatException('$field must be text');
  return ItemPriority.values.asNameMap()[value] ??
      (throw FormatException('$field is not a known priority: $value'));
}

/// A record written before repeats existed has no field, which reads as
/// [RecurrenceFrequency.none].
RecurrenceFrequency _optionalRecurrence(Object? value, String field) {
  if (value == null) return RecurrenceFrequency.none;
  if (value is! String) throw FormatException('$field must be text');
  return RecurrenceFrequency.values.asNameMap()[value] ??
      (throw FormatException('$field is not a known repeat: $value'));
}

/// A backup written before lists carried an icon has no field, which reads as
/// the default look. Anything longer than an icon key or a few emoji is
/// refused rather than stored.
String? _optionalIcon(Object? value) {
  if (value == null) return null;
  if (value is! String) {
    throw const FormatException('Backup list icon must be text');
  }
  final trimmed = value.trim();
  if (trimmed.isEmpty) return null;
  if (trimmed.length > ListModel.maxIconLength) {
    throw const FormatException(
      'Backup list icon is longer than '
      '${ListModel.maxIconLength} characters',
    );
  }
  return trimmed;
}

/// A backup written before lists carried a colour has no field, which reads as
/// the theme primary.
int? _optionalColor(Object? value) {
  if (value == null) return null;
  if (value is! int) {
    throw const FormatException('Backup list color must be a number');
  }
  if (value < 0 || value > 0xFFFFFFFF) {
    throw FormatException('Backup list color is not an ARGB value: $value');
  }
  final alpha = (value >> 24) & 0xFF;
  if (alpha != 0xFF) {
    throw FormatException('Backup list color is not opaque: $value');
  }
  return value;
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
  final result = await storage.importLists(snapshot.lists, replace: replace);
  if (result case StorageFailure(:final error)) {
    if (error is LibraryRestoreException) throw error;
    // Anything else is a write error, and the dialog shows a generic message.
    throw StateError('$error');
  }
  return BackupImportResult(preview: preview, preImportBackup: preImportBackup);
}
