import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/list_order.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/schema_migration.dart';
import 'package:path_provider/path_provider.dart';

class _AsyncLock {
  Future<void>? _last;

  Future<T> synchronized<T>(Future<T> Function() fn) async {
    final prev = _last;
    final completer = Completer<void>();
    _last = completer.future;
    if (prev != null) await prev;
    try {
      return await fn();
    } finally {
      completer.complete();
    }
  }
}

/// Thrown when an import fails and the previous library cannot be restored,
/// so the caller must tell the user to recover from a saved backup.
class LibraryRestoreException implements Exception {
  const LibraryRestoreException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Outcome of a storage mutation. A failed write is returned, never thrown, so
/// every caller decides how to tell the user.
sealed class StorageResult {
  const StorageResult();
}

final class StorageSuccess extends StorageResult {
  const StorageSuccess();
}

/// The input was refused before any write: empty or over-long text, a
/// duplicate or missing list, or a missing item. Not an error.
final class StorageRejected extends StorageResult {
  const StorageRejected();
}

final class StorageFailure extends StorageResult {
  const StorageFailure(this.error);

  final Object error;
}

/// Outcome of reading a scratch copy of the lists box.
class _Probe {
  const _Probe({
    required this.salvaged,
    required this.unreadable,
    required this.opened,
    required this.truncated,
    required this.complete,
  });

  final Map<String, ListModel> salvaged;
  final int unreadable;
  final bool opened;
  final bool truncated;
  final bool complete;

  /// Only a probe that opened, finished and matched the file leaves the real
  /// box alone.
  bool get clean => opened && complete && !truncated && unreadable == 0;
}

class StorageService {
  factory StorageService() => _instance;
  StorageService._internal();
  static StorageService _instance = StorageService._internal();

  static const String listsBoxName = 'lists';
  static const String metaBoxName = 'meta';
  static const String _quarantinePathKey = 'quarantine_path';
  static const String _quarantineCountKey = 'quarantine_count';
  static const String _exportFilePrefix = 'pandoo-unreadable';
  late Box<ListModel> _listsBox;
  late Box<dynamic> _metaBox;
  // Set before any box opens, so a reset can find the files after a failed init.
  String? _hivePath;
  final _lock = _AsyncLock();
  int _unreadableRecordCount = 0;
  bool _entireBoxUnreadable = false;
  // Every unexported quarantine copy, oldest first. More than one builds up when
  // a new corruption is quarantined before the previous one was exported.
  final List<String> _quarantinePaths = [];

  /// Banner state: 0 when clean, -1 when the whole box could not be read, and
  /// otherwise the number of records that could not be decoded.
  final ValueNotifier<int> unreadableRecords = ValueNotifier<int>(0);

  /// Records that could not be decoded. Stays 0 when the whole box could not be
  /// read; use [entireBoxUnreadable] for that case.
  int get unreadableRecordCount => _unreadableRecordCount;

  /// True when the probe could not open the box, so no record could be salvaged
  /// and a record count would be meaningless.
  bool get entireBoxUnreadable => _entireBoxUnreadable;

  /// Raw bytes of every pending quarantine copy, or null when nothing was
  /// quarantined. Copies are concatenated in the order they were quarantined.
  Uint8List? get unreadableRawData {
    final chunks = <int>[];
    for (final path in _quarantinePaths) {
      final file = File(path);
      if (file.existsSync()) chunks.addAll(file.readAsBytesSync());
    }
    return chunks.isEmpty ? null : Uint8List.fromList(chunks);
  }

  /// Writes a copy of the quarantined bytes to a stable file and returns its
  /// path, or null when nothing is quarantined.
  ///
  /// A copy avoids the platform clipboard size limit and survives the pruning
  /// that follows export. Every pending copy is chained into the export, so
  /// bytes from an earlier corruption are not lost behind the newest one. A
  /// missing quarantine file throws so the caller can report the failure.
  Future<String?> exportUnreadableRawData() async {
    if (_quarantinePaths.isEmpty) return null;
    final directory = _hiveDirectory();
    if (directory == null) return null;
    final bytes = <int>[];
    for (final path in _quarantinePaths) {
      bytes.addAll(await File(path).readAsBytes());
    }
    final export = File(
      '${directory.path}/$_exportFilePrefix-'
      '${DateTime.now().millisecondsSinceEpoch}.hive',
    );
    await export.writeAsBytes(bytes, flush: true);
    return export.path;
  }

  /// Clears the pending-export banner and deletes every quarantined copy now
  /// that the raw bytes reached the user.
  Future<void> markUnreadableExported() async {
    final paths = List<String>.of(_quarantinePaths);
    _unreadableRecordCount = 0;
    _entireBoxUnreadable = false;
    _quarantinePaths.clear();
    _publishUnreadable();
    for (final path in paths) {
      _tryDelete(File(path));
    }
    try {
      await _metaBox.delete(_quarantinePathKey);
      await _metaBox.delete(_quarantineCountKey);
    } on Object catch (_) {}
  }

  /// Deletes quarantine, probe and export copies. Used by reset so the plaintext
  /// copy does not outlive the data it came from.
  Future<void> deleteQuarantineCopies() async {
    final directory = _hiveDirectory();
    if (directory != null && directory.existsSync()) {
      _ownedCopies(directory).forEach(_tryDelete);
      // Exports are timestamped, so every earlier one has to go too.
      for (final file in directory.listSync().whereType<File>()) {
        if (file.uri.pathSegments.last.startsWith(_exportFilePrefix)) {
          _tryDelete(file);
        }
      }
    }
    await markUnreadableExported();
  }

  Future<void> init({
    String? testPath,
    @visibleForTesting Future<void> Function()? failOpen,
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failRebuild,
    @visibleForTesting Future<void> Function()? failCopy,
    @visibleForTesting Future<void> Function()? failAfterScan,
  }) async {
    _unreadableRecordCount = 0;
    _entireBoxUnreadable = false;
    _quarantinePaths.clear();
    _publishUnreadable();
    try {
      if (testPath != null) {
        _hivePath = testPath;
      } else {
        _hivePath = (await getApplicationDocumentsDirectory()).path;
      }
      Hive.init(_hivePath);

      if (!Hive.isAdapterRegistered(0)) {
        Hive.registerAdapter(ListModelAdapter());
      }
      if (!Hive.isAdapterRegistered(1)) {
        Hive.registerAdapter(TodoItemAdapter());
      }
      if (failOpen != null) {
        await failOpen();
      }
      _metaBox = await Hive.openBox<dynamic>(metaBoxName);
      _loadQuarantineState();
      _listsBox = await _openListsBox(
        failProbe: failProbe,
        failRebuild: failRebuild,
        failCopy: failCopy,
        failAfterScan: failAfterScan,
      );
      // After the probe, so a migration never opens a damaged file directly.
      // Version 3 rewrites the lists box keys, which needs the decoded records.
      await _runMigrations();
      _pruneCopies();
    } catch (e) {
      debugPrint('StorageService.init error: $e');
      rethrow;
    }
  }

  /// Opens the lists box, quarantining it whenever the probe is not clean.
  ///
  /// The probe reads a scratch copy as a lazy box, so the real file is never
  /// opened with crash recovery and never truncated by Hive. A box that does
  /// not parse cleanly is moved aside whole, rebuilt from the records that
  /// survived, and kept for export: a spurious banner is safe, losing records
  /// is not.
  Future<Box<ListModel>> _openListsBox({
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failRebuild,
    @visibleForTesting Future<void> Function()? failCopy,
    @visibleForTesting Future<void> Function()? failAfterScan,
  }) async {
    final boxFile = File(_boxPath(listsBoxName));
    if (!boxFile.existsSync()) {
      return await _recoverMissingBox();
    }

    final originalBytes = await boxFile.readAsBytes();
    final _Probe probe;
    try {
      probe = await _probe(
        originalBytes,
        failProbe: failProbe,
        failCopy: failCopy,
        failAfterScan: failAfterScan,
      );
    } on Object catch (e) {
      // Nothing was verified: open the real file only when its frames at least
      // parse, and keep it whole otherwise.
      debugPrint('StorageService: probe copy failed: $e');
      if (_safePrefix(originalBytes) == originalBytes.length) {
        try {
          return await Hive.openBox<ListModel>(
            listsBoxName,
            crashRecovery: false,
          );
        } on Object catch (e) {
          debugPrint('StorageService: unverified open failed: $e');
          // A failed open deletes the file; put the bytes back before keeping
          // them under the quarantine name.
          if (!boxFile.existsSync()) await boxFile.writeAsBytes(originalBytes);
        }
      }
      return await _quarantineAndRebuild(
        boxFile,
        const {},
        1,
        entireBox: true,
        failRebuild: failRebuild,
      );
    }

    if (probe.clean) {
      return await Hive.openBox<ListModel>(listsBoxName, crashRecovery: false);
    }
    return await _quarantineAndRebuild(
      boxFile,
      probe.salvaged,
      math.max(1, probe.unreadable),
      entireBox: !probe.opened,
      failRebuild: failRebuild,
    );
  }

  /// Reads a scratch copy of [bytes] as a lazy box, so nothing the real file
  /// needs is disturbed and a corrupt declared length is never allocated.
  Future<_Probe> _probe(
    Uint8List bytes, {
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failCopy,
    @visibleForTesting Future<void> Function()? failAfterScan,
  }) async {
    final scratch = 'lists_probe_${DateTime.now().microsecondsSinceEpoch}';
    final scratchFile = File(_boxPath(scratch));
    final prefix = _safePrefix(bytes);
    final salvaged = <String, ListModel>{};
    var unreadable = 0;
    var opened = false;
    var complete = false;
    var recovered = prefix;
    try {
      if (failCopy != null) await failCopy();
      await scratchFile.writeAsBytes(Uint8List.sublistView(bytes, 0, prefix));
      try {
        LazyBox<ListModel>? lazy;
        try {
          if (failProbe != null) await failProbe();
          lazy = await Hive.openLazyBox<ListModel>(scratch);
          opened = true;
        } on Object catch (e) {
          debugPrint('StorageService: probe open failed: $e');
        }
        if (lazy != null) {
          for (final key in lazy.keys) {
            try {
              final value = await lazy.get(key);
              if (value != null) salvaged[key.toString()] = value;
            } on Object catch (e) {
              debugPrint('StorageService: skipped unreadable record $key: $e');
              unreadable++;
            }
          }
          if (failAfterScan != null) await failAfterScan();
          // Hive recovers the copy by cutting what it cannot read, which is
          // the only way damage hidden behind valid lengths shows up.
          recovered = await scratchFile.length();
          await lazy.close();
          complete = true;
        }
      } on Object catch (e) {
        // The scan did not finish, so the copy proves nothing about the file.
        debugPrint('StorageService: probe incomplete: $e');
      }
    } finally {
      try {
        await Hive.deleteBoxFromDisk(scratch);
      } on Object catch (_) {}
    }
    return _Probe(
      salvaged: salvaged,
      unreadable: unreadable,
      opened: opened,
      truncated: recovered < bytes.length,
      complete: complete,
    );
  }

  /// Rebuilds the box from the newest quarantine copy when the real file is
  /// gone, which is how a process death between the rename and the rebuild
  /// looks.
  Future<Box<ListModel>> _recoverMissingBox() async {
    final box = await Hive.openBox<ListModel>(
      listsBoxName,
      crashRecovery: false,
    );
    final directory = _hiveDirectory();
    if (directory == null || !directory.existsSync()) return box;
    final copies =
        _ownedCopies(directory)
            .where(
              (file) => !file.uri.pathSegments.last.startsWith('lists_probe_'),
            )
            .toList()
          ..sort((a, b) => b.path.compareTo(a.path));
    if (copies.isEmpty) return box;
    final probe = await _probe(await copies.first.readAsBytes());
    if (probe.salvaged.isNotEmpty) await box.putAll(probe.salvaged);
    return box;
  }

  /// Moves [boxFile] aside, keeps its bytes for export and rebuilds the box
  /// from [salvaged].
  Future<Box<ListModel>> _quarantineAndRebuild(
    File boxFile,
    Map<String, ListModel> salvaged,
    int count, {
    required bool entireBox,
    Future<void> Function()? failRebuild,
  }) async {
    final quarantinePath =
        '${boxFile.path}.quarantine-${DateTime.now().millisecondsSinceEpoch}';
    // Keep any earlier unexported copy, and report the larger of the two counts
    // so a corruption this run is never hidden behind the previous one.
    final previousPaths = List<String>.of(_quarantinePaths);
    final previousCount = _unreadableRecordCount;
    final previousWhole = _entireBoxUnreadable;
    _quarantinePaths.add(quarantinePath);
    _entireBoxUnreadable = previousWhole || entireBox;
    _unreadableRecordCount = _entireBoxUnreadable
        ? 0
        : math.max(previousCount, count);
    _publishUnreadable();
    // Persist before the rename so a process death in between cannot strand the
    // data under the quarantine name with no banner and no export path. The
    // names resolve against the current hive directory on load because
    // app-container paths change across updates.
    await _persistQuarantine();
    try {
      await boxFile.rename(quarantinePath);
    } on Object {
      _quarantinePaths
        ..clear()
        ..addAll(previousPaths);
      _unreadableRecordCount = previousCount;
      _entireBoxUnreadable = previousWhole;
      _publishUnreadable();
      await _persistQuarantine();
      rethrow;
    }
    final quarantineFile = File(quarantinePath);
    try {
      if (failRebuild != null) await failRebuild();
      final box = await Hive.openBox<ListModel>(
        listsBoxName,
        crashRecovery: false,
      );
      if (salvaged.isNotEmpty) await box.putAll(salvaged);
      return box;
    } on Object {
      // The rebuilt box never committed, so put the only copy of the original
      // bytes back instead of stranding them under a quarantine name.
      try {
        await Hive.deleteBoxFromDisk(listsBoxName);
      } on Object catch (_) {}
      await quarantineFile.rename(boxFile.path);
      _quarantinePaths
        ..clear()
        ..addAll(previousPaths);
      _unreadableRecordCount = previousCount;
      _entireBoxUnreadable = previousWhole;
      _publishUnreadable();
      await _persistQuarantine();
      _loadQuarantineState();
      rethrow;
    }
  }

  /// Offset of the first byte that cannot begin a complete frame, so the probe
  /// never allocates a corrupt length near 4 GiB. Leftover bytes are untrusted
  /// too, so a prefix shorter than the file always means "not clean".
  int _safePrefix(Uint8List bytes) {
    final data = ByteData.sublistView(bytes);
    final end = bytes.length;
    var cursor = 0;
    while (cursor + 4 <= end) {
      final length = data.getUint32(cursor, Endian.little);
      if (length < 8 || cursor + length > end) return cursor;
      cursor += length;
    }
    return cursor;
  }

  /// Persists the pending quarantine names and the banner count.
  Future<void> _persistQuarantine() async {
    try {
      if (_quarantinePaths.isEmpty) {
        await _metaBox.delete(_quarantinePathKey);
        await _metaBox.delete(_quarantineCountKey);
        return;
      }
      final names = [
        for (final path in _quarantinePaths) File(path).uri.pathSegments.last,
      ];
      await _metaBox.put(_quarantinePathKey, jsonEncode(names));
      await _metaBox.put(
        _quarantineCountKey,
        _entireBoxUnreadable ? -1 : _unreadableRecordCount,
      );
    } on Object catch (e) {
      debugPrint('StorageService: could not persist quarantine state: $e');
    }
  }

  void _publishUnreadable() {
    final state = _entireBoxUnreadable ? -1 : _unreadableRecordCount;
    if (unreadableRecords.value != state) unreadableRecords.value = state;
  }

  void _loadQuarantineState() {
    final directory = _hiveDirectory();
    final stored = _metaBox.get(_quarantinePathKey) as String?;
    if (stored != null) {
      for (final name in _decodeNames(stored)) {
        final path = File(name).isAbsolute || directory == null
            ? name
            : '${directory.path}/$name';
        if (File(path).existsSync()) _quarantinePaths.add(path);
      }
    }
    _adoptOrphanCopies(directory);
    if (_quarantinePaths.isEmpty) return;
    final count = _metaBox.get(_quarantineCountKey);
    if (count is int && count < 0) {
      _entireBoxUnreadable = true;
      _unreadableRecordCount = 0;
    } else {
      _entireBoxUnreadable = false;
      _unreadableRecordCount = math.max(1, count is int ? count : 1);
    }
    _publishUnreadable();
  }

  /// Adopts copies a failed meta write left behind, newest first, so the
  /// banner and the export still reach them before the prune removes them.
  void _adoptOrphanCopies(Directory? directory) {
    if (directory == null || !directory.existsSync()) return;
    final known = _quarantinePaths.toSet();
    final orphans =
        _ownedCopies(directory)
            .where(
              (file) =>
                  !file.uri.pathSegments.last.startsWith('lists_probe_') &&
                  !known.contains(file.path),
            )
            .toList()
          ..sort((a, b) => b.path.compareTo(a.path));
    _quarantinePaths.addAll(orphans.map((file) => file.path));
  }

  /// Names as a JSON array, with a single plain name accepted from an older
  /// install.
  List<String> _decodeNames(String stored) {
    if (stored.trimLeft().startsWith('[')) {
      try {
        final decoded = jsonDecode(stored);
        if (decoded is List) {
          return [for (final item in decoded) item.toString()];
        }
      } on FormatException catch (_) {}
    }
    return [stored];
  }

  /// Removes leftover probe copies and any quarantine copy that is neither a
  /// pending export nor the newest one, so an unexported copy whose meta write
  /// failed still survives.
  void _pruneCopies() {
    final directory = _hiveDirectory();
    if (directory == null || !directory.existsSync()) return;
    final owned = _ownedCopies(directory).toList();
    final quarantine =
        owned
            .where(
              (file) => !file.uri.pathSegments.last.startsWith('lists_probe_'),
            )
            .toList()
          ..sort((a, b) => b.path.compareTo(a.path));
    final newest = quarantine.isEmpty ? null : quarantine.first.path;
    final pending = _quarantinePaths.toSet();
    for (final file in owned) {
      final keep =
          !file.uri.pathSegments.last.startsWith('lists_probe_') &&
          (file.path == newest || pending.contains(file.path));
      if (!keep) _tryDelete(file);
    }
  }

  Iterable<File> _ownedCopies(Directory directory) =>
      directory.listSync().whereType<File>().where((file) {
        final name = file.uri.pathSegments.last;
        return name.startsWith('lists_probe_') ||
            name.startsWith('$listsBoxName.hive.quarantine-');
      });

  void _tryDelete(File file) {
    try {
      file.deleteSync();
    } on Object catch (_) {}
  }

  Directory? _hiveDirectory() {
    final path = _hivePath;
    return path == null ? null : Directory(path);
  }

  String _boxPath(String name) {
    final directory = _hiveDirectory();
    return '${directory?.path ?? Directory.current.path}/$name.hive';
  }

  Future<void> _runMigrations() async {
    final stored = _metaBox.get('schema_version') as int? ?? 0;
    try {
      final reached = await runSchemaMigrations(
        fromVersion: stored,
        targetVersion: currentSchemaVersion,
        migrations: buildSchemaMigrations(listsBox: () => _listsBox),
        persistVersion: (version) => _metaBox.put('schema_version', version),
      );
      // Key shape is re-checked on every open, not only when the version
      // advances: a crash can leave a name key behind a stored version 3.
      await migrateListsToIdKeys(_listsBox);
      debugPrint('Schema version: $reached');
    } on Object catch (e) {
      // The stored version stays at the last migration that completed, so the
      // next open retries. The box is readable in the meantime because lookups
      // scan record names rather than trusting the key shape.
      debugPrint('Schema migration incomplete: $e');
    }
  }

  /// The schema version persisted in the meta box, or null before the first
  /// launch has run the migrations.
  int? get schemaVersion => _metaBox.get('schema_version') as int?;

  /// Runs [write] and turns any write error into [StorageFailure], so a caller
  /// never sees a storage exception.
  Future<StorageResult> _guard(Future<void> Function() write) async {
    try {
      await write();
      return const StorageSuccess();
    } on Object catch (error) {
      return StorageFailure(error);
    }
  }

  Future<StorageResult> addList(String name, {List<String> items = const []}) {
    final trimmed = name.trim();
    return _lock.synchronized(() async {
      if (trimmed.isEmpty ||
          trimmed.length > ListModel.maxNameLength ||
          _nameTaken(trimmed)) {
        return const StorageRejected();
      }
      return await _guard(() async {
        final unpinnedCount = getAllLists().where((l) => !l.pinned).length;
        final list = ListModel(
          name: trimmed,
          order: unpinnedCount,
          items: [
            for (final item in items)
              if (item.trim().isNotEmpty &&
                  item.trim().length <= TodoItem.maxTextLength)
                TodoItem(text: item.trim()),
          ],
        );
        await _listsBox.put(list.id, list);
      });
    });
  }

  /// True when another list already uses [name]. Uniqueness is a rule over the
  /// records, not over the box keys, which are ids.
  bool _nameTaken(String name) {
    for (final key in _listsBox.keys) {
      final list = _listAt(key);
      if (list != null && list.name == name) return true;
    }
    return false;
  }

  List<ListModel> getAllLists() {
    if (!_listsBox.isOpen) return [];
    final lists = <ListModel>[];
    for (final key in _listsBox.keys) {
      final list = _listAt(key);
      if (list != null) lists.add(list);
    }
    return orderedLists(lists);
  }

  Future<StorageResult> addItemToList(String listName, String item) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      final trimmed = item.trim();
      if (list == null ||
          trimmed.isEmpty ||
          trimmed.length > TodoItem.maxTextLength) {
        return const StorageRejected();
      }
      return await _guard(() async {
        final updatedItems = [...list.items, TodoItem(text: trimmed)];
        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  Future<StorageResult> reorderLists(int oldIndex, int newIndex) {
    return _lock.synchronized(() async {
      return await _guard(() async {
        final lists = getAllLists();
        final pinnedCount = lists.where((list) => list.pinned).length;
        final adjustedOld = oldIndex - pinnedCount;
        final adjustedNew = newIndex - pinnedCount;
        final moved = moveUnpinned(lists, adjustedOld, adjustedNew);

        final updates = <dynamic, ListModel>{
          for (final list in normalizedUnpinned(moved)) list.id: list,
        };
        await _putAllIfNotEmpty(updates);
      });
    });
  }

  Future<StorageResult> deleteList(String name) {
    return _lock.synchronized(() async {
      return await _guard(() async {
        final list = _listByName(name);
        if (list != null) await _listsBox.delete(list.id);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAllLists().where((candidate) => !candidate.pinned),
          ),
        );
      });
    });
  }

  /// Renames [oldName] in place: the record keeps its id and its key.
  Future<StorageResult> renameList(String oldName, String newName) {
    return _lock.synchronized(() async {
      final trimmed = newName.trim();
      if (trimmed.isEmpty ||
          trimmed.length > ListModel.maxNameLength ||
          trimmed == oldName) {
        return const StorageRejected();
      }
      final list = _listByName(oldName);
      if (list == null || _nameTaken(trimmed)) {
        return const StorageRejected();
      }
      return await _guard(() async {
        await _listsBox.put(list.id, list.copyWith(name: trimmed));
      });
    });
  }

  Future<StorageResult> togglePin(String listName) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final unpinnedLists = getAllLists()
            .where((candidate) => !candidate.pinned)
            .toList();
        if (list.pinned) {
          final unpinned = list.copyWith(
            pinned: false,
            order: unpinnedLists.length,
          );
          final updates = _normalizedUnpinnedUpdates(unpinnedLists);
          updates[list.id] = unpinned;
          await _listsBox.putAll(updates);
        } else {
          final updates = _normalizedUnpinnedUpdates(
            unpinnedLists.where((candidate) => candidate.id != list.id),
          );
          updates[list.id] = list.copyWith(pinned: true);
          await _listsBox.putAll(updates);
        }
      });
    });
  }

  ValueListenable<Box<ListModel>> getBoxNotifier() {
    return _listsBox.listenable();
  }

  ListModel? getList(String name) {
    return _listByName(name);
  }

  /// Lists are addressed by name in the UI, so this scans the values. The box
  /// key is the list id and is never a lookup key for callers.
  ListModel? _listByName(String name) {
    if (!_listsBox.isOpen) return null;
    for (final key in _listsBox.keys) {
      final list = _listAt(key);
      if (list != null && list.name == name) return list;
    }
    return null;
  }

  /// A decode failure returns null, so a corrupt record is skipped and never
  /// written back.
  ListModel? _listAt(dynamic key) {
    try {
      return _listsBox.get(key);
    } on Object catch (e) {
      debugPrint('StorageService: skipped unreadable record $key: $e');
      return null;
    }
  }

  Future<StorageResult> toggleItemCompletion(String listName, String itemId) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id == itemId) {
            final completed = !item.isCompleted;
            return item.copyWith(
              isCompleted: completed,
              completedAt: completed ? DateTime.now() : null,
              clearCompletedAt: !completed,
            );
          }
          return item;
        }).toList();

        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  Future<StorageResult> deleteItemFromList(String listName, String itemId) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final updatedItems = list.items
            .where((item) => item.id != itemId)
            .toList();
        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Replaces only an item's text, keeping completion, id, completion time,
  /// archive state and its position in the list unchanged.
  ///
  /// [StorageRejected] means the text is empty or too long, or the list or item
  /// is gone, so the caller can keep the field open for a retry.
  Future<StorageResult> updateItemText(
    String listName,
    String itemId,
    String newText,
  ) {
    return _lock.synchronized(() async {
      final trimmed = newText.trim();
      if (trimmed.isEmpty || trimmed.length > TodoItem.maxTextLength) {
        return const StorageRejected();
      }
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _guard(() async {
        final updatedItems = list.items
            .map(
              (item) => item.id == itemId && item.text != trimmed
                  ? item.copyWith(text: trimmed)
                  : item,
            )
            .toList();
        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Puts a deleted list back under its id, so an undo restores the same list.
  Future<StorageResult> restoreList(ListModel list) {
    return _lock.synchronized(() async {
      return await _guard(() async {
        await _listsBox.put(list.id, list);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAllLists().where((candidate) => !candidate.pinned),
          ),
        );
      });
    });
  }

  /// Restores [item] into the underlying list at [index].
  ///
  /// Used by undo. The index is clamped so a concurrent change cannot throw.
  Future<StorageResult> restoreItem(String listName, TodoItem item, int index) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final items = [...list.items]
          ..removeWhere((candidate) => candidate.id == item.id);
        items.insert(index.clamp(0, items.length), item);
        await _listsBox.put(list.id, list.copyWith(items: items));
      });
    });
  }

  /// Moves every completed item in [listName] to the archive.
  Future<StorageResult> archiveCompletedItems(String listName) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final now = DateTime.now();
        final updatedItems = list.items.map((item) {
          if (!item.isCompleted || item.isArchived) return item;
          return item.copyWith(
            isArchived: true,
            completedAt: item.completedAt ?? now,
          );
        }).toList();

        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  Future<StorageResult> setItemArchived(
    String listName,
    String itemId, {
    required bool archived,
  }) {
    return _lock.synchronized(() async {
      final list = _listByName(listName);
      if (list == null) return const StorageRejected();
      return await _guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(isArchived: archived);
        }).toList();
        await _listsBox.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  Future<void> close() async {
    if (_listsBox.isOpen) {
      await _listsBox.close();
    }
  }

  /// Replaces every list with [lists], or merges them by list name and item id.
  ///
  /// Refuses a replace with no lists: deleting the whole library is not what
  /// an empty import means. The box is captured first and restored if any
  /// write fails, so a partial import never leaves the library half replaced.
  /// A failed rollback comes back as a [StorageFailure] wrapping
  /// [LibraryRestoreException] for the caller to report.
  Future<StorageResult> importLists(
    List<ListModel> lists, {
    required bool replace,
  }) async {
    if (replace && lists.isEmpty) {
      return StorageFailure(
        StateError('Refusing to replace the library with an empty import'),
      );
    }
    return await _lock.synchronized(() async {
      final before = Map<dynamic, ListModel>.from(_listsBox.toMap());
      try {
        if (replace) {
          await _listsBox.deleteAll(before.keys.toList());
          await _listsBox.putAll({
            for (final list in _uniqueByName(lists)) list.id: list,
          });
        } else {
          final merged = Map<dynamic, ListModel>.from(before);
          final byName = {
            for (final entry in before.entries) entry.value.name: entry,
          };
          for (final incoming in _uniqueByName(lists)) {
            final existing = byName[incoming.name];
            if (existing == null) {
              merged[incoming.id] = incoming;
            } else {
              merged[existing.key] = existing.value.copyWith(
                items: _mergeItems(existing.value.items, incoming.items),
              );
            }
          }
          await _listsBox.putAll(merged);
        }
        return const StorageSuccess();
      } on Object catch (error) {
        try {
          await _restoreLists(before);
        } on LibraryRestoreException catch (restoreError) {
          return StorageFailure(restoreError);
        }
        return StorageFailure(error);
      }
    });
  }

  /// One record per name: a backup read back with a duplicated list name must
  /// not create two lists, which [_nameTaken] would then refuse to edit.
  List<ListModel> _uniqueByName(List<ListModel> lists) {
    final byName = <String, ListModel>{};
    for (final list in lists) {
      final previous = byName[list.name];
      byName[list.name] = previous == null
          ? list
          : previous.copyWith(items: _mergeItems(previous.items, list.items));
    }
    return byName.values.toList();
  }

  List<TodoItem> _mergeItems(List<TodoItem> existing, List<TodoItem> incoming) {
    final merged = [...existing];
    final indexById = {for (var i = 0; i < merged.length; i++) merged[i].id: i};
    for (final item in incoming) {
      final index = indexById[item.id];
      if (index == null) {
        indexById[item.id] = merged.length;
        merged.add(item);
      } else {
        merged[index] = item;
      }
    }
    return merged;
  }

  Future<void> _restoreLists(Map<dynamic, ListModel> snapshot) async {
    try {
      await _listsBox.deleteAll(_listsBox.keys.toList());
      await _listsBox.putAll(snapshot);
    } on Object catch (e) {
      debugPrint('StorageService.importLists rollback failed: $e');
      throw LibraryRestoreException(
        'The import failed and the previous lists could not be restored: $e',
      );
    }
  }

  Map<dynamic, ListModel> _normalizedUnpinnedUpdates(
    Iterable<ListModel> unpinnedLists,
  ) {
    return {
      for (final list in normalizedUnpinned(unpinnedLists)) list.id: list,
    };
  }

  Future<void> _putAllIfNotEmpty(Map<dynamic, ListModel> updates) async {
    if (updates.isNotEmpty) {
      await _listsBox.putAll(updates);
    }
  }

  @visibleForTesting
  static void setTestInstance(Box<ListModel> box) {
    try {
      if (_instance._listsBox.isOpen) {
        unawaited(_instance._listsBox.close());
      }
    } on Object catch (_) {}
    _instance = StorageService._internal();
    _instance._listsBox = box;
  }
}
