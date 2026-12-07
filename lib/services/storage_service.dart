import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:pandoo/core/list_order.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/schema_migration.dart';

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
  final _lock = _AsyncLock();
  int _unreadableRecordCount = 0;
  bool _entireBoxUnreadable = false;
  // Keys whose decode failed after init and keys the user already exported:
  // counting distinct keys stops repeated reads or rebuilds from inflating it.
  final Set<dynamic> _failedKeys = <dynamic>{};
  final Set<dynamic> _acknowledgedKeys = <dynamic>{};
  // Every unexported quarantine copy, oldest first. More than one builds up when
  // a new corruption is quarantined before the previous one was exported.
  final List<String> _quarantinePaths = [];

  /// Banner state: 0 when clean, -1 when the whole box could not be read, and
  /// otherwise the number of records that could not be decoded. Notifies when a
  /// lazy decode fails after init, so the banner reflects it.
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
    _acknowledgedKeys.addAll(_failedKeys);
    _failedKeys.clear();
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
    _failedKeys.clear();
    _acknowledgedKeys.clear();
    _quarantinePaths.clear();
    _publishUnreadable();
    try {
      if (testPath != null) {
        Hive.init(testPath);
      } else {
        await Hive.initFlutter();
      }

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
      // Before the probe reads the box, so a migration that must run before the
      // first read is not defeated.
      await _runMigrations();
      _listsBox = await _openListsBox(
        failProbe: failProbe,
        failRebuild: failRebuild,
        failCopy: failCopy,
        failAfterScan: failAfterScan,
      );
      _pruneCopies();
    } catch (e) {
      debugPrint('StorageService.init error: $e');
      rethrow;
    }
  }

  /// Opens the lists box, quarantining it when a record cannot be decoded.
  ///
  /// The scan runs on a scratch copy as a lazy box, so Hive's crash recovery
  /// can only ever truncate the copy. Opening the real file first is not an
  /// option: Hive leaves an unhandled async error behind when `openBox` fails.
  Future<Box<ListModel>> _openListsBox({
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failRebuild,
    @visibleForTesting Future<void> Function()? failCopy,
    @visibleForTesting Future<void> Function()? failAfterScan,
  }) async {
    final boxFile = File(_boxPath(listsBoxName));
    if (!boxFile.existsSync()) {
      return await Hive.openBox<ListModel>(listsBoxName, crashRecovery: false);
    }

    final scratch = 'lists_probe_${DateTime.now().microsecondsSinceEpoch}';
    final scratchFile = File(_boxPath(scratch));
    Uint8List originalBytes;
    try {
      if (failCopy != null) await failCopy();
      originalBytes = await boxFile.readAsBytes();
      await scratchFile.writeAsBytes(originalBytes);
    } on Object catch (e) {
      // A full or unwritable hive directory must not turn a readable box into
      // a startup error: without a scratch copy, open the real box directly.
      debugPrint('StorageService: probe copy failed: $e');
      _tryDelete(scratchFile);
      return await Hive.openBox<ListModel>(listsBoxName, crashRecovery: false);
    }
    final fullLength = originalBytes.length;

    final salvaged = <String, ListModel>{};
    var unreadable = 0;
    var wholeBox = false;
    var truncated = false;
    var probeIncomplete = false;
    var unsafeTrim = false;
    var recoveryOffset = fullLength;
    try {
      LazyBox<ListModel>? lazy;
      try {
        if (failProbe != null) await failProbe();
        lazy = await Hive.openLazyBox<ListModel>(scratch);
      } on Object catch (e) {
        // A corrupted frame length can throw (a huge allocation or a range
        // error) while parsing the probe. That must not reach StartupErrorApp:
        // quarantine the whole box instead of reporting a record count.
        debugPrint('StorageService: probe open failed: $e');
        wholeBox = true;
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
        // Crash recovery cuts an incomplete trailing frame, which is normal
        // after an OS-killed write. A middle frame with a bad CRC or length
        // also produces a recovery offset, but there the trim would delete
        // every later record, so only a tail too short to hold a whole frame
        // is treated as harmless.
        final recoveredLength = await scratchFile.length();
        recoveryOffset = recoveredLength;
        truncated = recoveredLength < fullLength;
        if (truncated) {
          unsafeTrim = !_tailCannotHoldWholeFrame(
            originalBytes,
            recoveredLength,
          );
          debugPrint(
            unsafeTrim
                ? 'StorageService: recovery discarded a corrupt frame'
                : 'StorageService: trimmed a truncated trailing record',
          );
        }
        await lazy.close();
      }
    } on Object catch (e) {
      // No recovery offset, so the real file may still be corrupt.
      debugPrint('StorageService: probe incomplete, quarantining: $e');
      probeIncomplete = true;
    } finally {
      try {
        await Hive.deleteBoxFromDisk(scratch);
      } on Object catch (_) {
        // A probe that failed to open may still hold its lock; the init sweep
        // removes the leftover copy.
      }
    }

    if (!wholeBox && !probeIncomplete && !unsafeTrim && unreadable == 0) {
      return await Hive.openBox<ListModel>(
        listsBoxName,
        crashRecovery: truncated,
      );
    }
    if (unreadable == 0 && (unsafeTrim || probeIncomplete)) {
      // Count from the first chain that survives the repair, so the banner
      // does not claim one when several lists were dropped.
      final chainStart = _chainStartAfter(originalBytes, recoveryOffset);
      unreadable = math.max(
        1,
        chainStart == null ? 0 : _framesFrom(originalBytes, chainStart),
      );
    }

    // Keep the raw file reachable before repairing so nothing derived from a
    // failed decode can overwrite it.
    final quarantinePath =
        '${boxFile.path}.quarantine-${DateTime.now().millisecondsSinceEpoch}';
    // Keep any earlier unexported copy and the new bytes, and report the larger
    // of the two counts so a corruption this run is never hidden behind the
    // previous one.
    final previousPaths = List<String>.of(_quarantinePaths);
    final previousCount = _unreadableRecordCount;
    final previousWhole = _entireBoxUnreadable;
    _quarantinePaths.add(quarantinePath);
    _entireBoxUnreadable = previousWhole || wholeBox;
    _unreadableRecordCount = _entireBoxUnreadable
        ? 0
        : math.max(previousCount, unreadable);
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

  /// Best-effort count of whole frames from [offset] to the end of [bytes].
  int _framesFrom(Uint8List bytes, int offset) {
    final data = ByteData.sublistView(bytes);
    var cursor = offset;
    var frames = 0;
    while (cursor + 4 <= bytes.length) {
      final length = data.getUint32(cursor, Endian.little);
      if (length < 8 || cursor + length > bytes.length) break;
      frames++;
      cursor += length;
    }
    return frames;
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

  /// True only when the bytes from [offset] are a strict prefix of one frame,
  /// so Hive's trim dropped an incomplete trailing write. Every other shape,
  /// including a scan that cannot finish, is unsafe: later records may exist.
  bool _tailCannotHoldWholeFrame(Uint8List bytes, int offset) {
    final remaining = bytes.length - offset;
    // Fewer than four bytes cannot even hold a frame length header.
    if (remaining < 4) return true;
    final frameLength = ByteData.sublistView(
      bytes,
    ).getUint32(offset, Endian.little);
    // A real frame is at least eight bytes; a shorter length is corruption.
    if (frameLength < 8) return false;
    // A declared length that fits leaves a whole frame behind: not a torn tail.
    if (offset + frameLength <= bytes.length) return false;
    return !_anyFrameStartAfter(bytes, offset);
  }

  /// True when some offset after [from] starts a frame whose chain reaches the
  /// end of [bytes]. Running out of budget answers true, which is unsafe.
  ///
  /// A chain, not one length word, proves a frame start.
  bool _anyFrameStartAfter(Uint8List bytes, int from) {
    final data = ByteData.sublistView(bytes);
    final end = bytes.length;
    var budget = math.min(1 << 22, end);
    for (var offset = from + 1; offset + 8 <= end; offset++) {
      if (_frameChainReachesEnd(data, offset, end)) return true;
      if (--budget <= 0) return true;
    }
    return false;
  }

  /// True when a chain from [start] lands on [end] or stops at a final frame
  /// whose length overruns it. The first frame must fit: only the last link
  /// may be the torn one.
  bool _frameChainReachesEnd(ByteData data, int start, int end) {
    var length = data.getUint32(start, Endian.little);
    if (length < 8 || start + length > end) return false;
    var cursor = start + length;
    while (cursor + 4 <= end) {
      if (cursor == end) return true;
      length = data.getUint32(cursor, Endian.little);
      if (length < 8) return false;
      if (cursor + length >= end) return true;
      cursor += length;
    }
    return cursor == end;
  }

  /// First offset at or after [from] that begins a chain of frames ending
  /// exactly at the end of [bytes], or null when none was found. Only sizes
  /// the banner count, so "none" and "budget exhausted" need no distinction.
  int? _chainStartAfter(Uint8List bytes, int from) {
    final data = ByteData.sublistView(bytes);
    final end = bytes.length;
    var budget = math.min(1 << 20, end);
    for (var start = from; start + 8 <= end; start++) {
      var cursor = start;
      while (cursor + 4 <= end) {
        final length = data.getUint32(cursor, Endian.little);
        if (length < 8 || cursor + length > end) break;
        cursor += length;
        if (cursor == end) return start;
        if (--budget <= 0) return null;
      }
    }
    return null;
  }

  void _publishUnreadable() {
    final state = _entireBoxUnreadable ? -1 : _unreadableRecordCount;
    if (unreadableRecords.value != state) unreadableRecords.value = state;
  }

  void _bumpUnreadable(dynamic key) {
    // A repeat failure, or one the user already exported, must not count.
    if (_acknowledgedKeys.contains(key) || !_failedKeys.add(key)) return;
    _unreadableRecordCount++;
    final state = _entireBoxUnreadable ? -1 : _unreadableRecordCount;
    // A lazy decode can fail while a list is building; publish after the frame
    // so the banner rebuilds without a setState-during-build.
    scheduleMicrotask(() {
      if (unreadableRecords.value != state) unreadableRecords.value = state;
    });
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
    final metaPath = _metaBox.path;
    return metaPath == null ? null : File(metaPath).parent;
  }

  String _boxPath(String name) {
    final directory = _hiveDirectory();
    return '${directory?.path ?? Directory.current.path}/$name.hive';
  }

  Future<void> _runMigrations() async {
    final stored = _metaBox.get('schema_version') as int? ?? 0;
    final reached = await runSchemaMigrations(
      fromVersion: stored,
      targetVersion: currentSchemaVersion,
      migrations: schemaMigrations,
      persistVersion: (version) => _metaBox.put('schema_version', version),
    );
    debugPrint('Schema version: $reached');
  }

  /// The schema version persisted in the meta box, or null before the first
  /// launch has run the migrations.
  int? get schemaVersion => _metaBox.get('schema_version') as int?;

  Future<bool> addList(String name, {List<String> items = const []}) {
    final trimmed = name.trim();
    return _lock.synchronized(() async {
      try {
        if (trimmed.isEmpty ||
            trimmed.length > ListModel.maxNameLength ||
            _listsBox.containsKey(trimmed)) {
          return false;
        }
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
        await _listsBox.put(trimmed, list);
        return true;
      } catch (e) {
        debugPrint('StorageService.addList error: $e');
        rethrow;
      }
    });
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

  Future<void> addItemToList(String listName, String item) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        final trimmed = item.trim();
        if (trimmed.isEmpty || trimmed.length > TodoItem.maxTextLength) return;
        if (list != null) {
          final updatedItems = [...list.items, TodoItem(text: trimmed)];
          await _listsBox.put(listName, list.copyWith(items: updatedItems));
        }
      } catch (e) {
        debugPrint('StorageService.addItemToList error: $e');
        rethrow;
      }
    });
  }

  Future<void> reorderLists(int oldIndex, int newIndex) {
    return _lock.synchronized(() async {
      try {
        final lists = getAllLists();
        final pinnedCount = lists.where((list) => list.pinned).length;
        final adjustedOld = oldIndex - pinnedCount;
        final adjustedNew = newIndex - pinnedCount;
        final moved = moveUnpinned(lists, adjustedOld, adjustedNew);

        final updates = <dynamic, ListModel>{
          for (final list in normalizedUnpinned(moved)) list.name: list,
        };
        await _putAllIfNotEmpty(updates);
      } catch (e) {
        debugPrint('StorageService.reorderLists error: $e');
        rethrow;
      }
    });
  }

  Future<void> deleteList(String name) {
    return _lock.synchronized(() async {
      try {
        await _listsBox.delete(name);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAllLists().where((list) => !list.pinned),
          ),
        );
      } catch (e) {
        debugPrint('StorageService.deleteList error: $e');
        rethrow;
      }
    });
  }

  Future<bool> renameList(String oldName, String newName) {
    return _lock.synchronized(() async {
      try {
        final trimmed = newName.trim();
        if (trimmed.isEmpty ||
            trimmed.length > ListModel.maxNameLength ||
            trimmed == oldName) {
          return false;
        }
        if (_listsBox.containsKey(trimmed)) {
          return false;
        }
        final list = _listsBox.get(oldName);
        if (list != null) {
          await _listsBox.put(trimmed, list.copyWith(name: trimmed));
          try {
            await _listsBox.delete(oldName);
          } on Object catch (_) {
            try {
              await _listsBox.delete(trimmed);
            } on Object catch (_) {
              // Keep the original entry even if rolling back the copy fails.
            }
            rethrow;
          }
          return true;
        }
        return false;
      } catch (e) {
        debugPrint('StorageService.renameList error: $e');
        rethrow;
      }
    });
  }

  Future<void> togglePin(String listName) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list != null) {
          final unpinnedLists = getAllLists()
              .where((candidate) => !candidate.pinned)
              .toList();
          if (list.pinned) {
            final unpinned = list.copyWith(
              pinned: false,
              order: unpinnedLists.length,
            );
            final updates = _normalizedUnpinnedUpdates(unpinnedLists);
            updates[listName] = unpinned;
            await _listsBox.putAll(updates);
          } else {
            final updates = _normalizedUnpinnedUpdates(
              unpinnedLists.where((candidate) => candidate.name != listName),
            );
            updates[listName] = list.copyWith(pinned: true);
            await _listsBox.putAll(updates);
          }
        }
      } catch (e) {
        debugPrint('StorageService.togglePin error: $e');
        rethrow;
      }
    });
  }

  ValueListenable<Box<ListModel>> getBoxNotifier() {
    return _listsBox.listenable();
  }

  ListModel? getList(String name) {
    return _listAt(name);
  }

  /// A decode failure returns null, so a corrupt record is skipped and never
  /// written back. It also bumps the banner count, since a record can stop
  /// decoding after init.
  ListModel? _listAt(dynamic key) {
    try {
      return _listsBox.get(key);
    } on Object catch (e) {
      debugPrint('StorageService: skipped unreadable record $key: $e');
      _bumpUnreadable(key);
      return null;
    }
  }

  Future<void> toggleItemCompletion(String listName, String itemId) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;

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

        await _listsBox.put(listName, list.copyWith(items: updatedItems));
      } catch (e) {
        debugPrint('StorageService.toggleItemCompletion error: $e');
        rethrow;
      }
    });
  }

  Future<void> deleteItemFromList(String listName, String itemId) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;
        final updatedItems = list.items
            .where((item) => item.id != itemId)
            .toList();
        await _listsBox.put(listName, list.copyWith(items: updatedItems));
      } catch (e) {
        debugPrint('StorageService.deleteItemFromList error: $e');
        rethrow;
      }
    });
  }

  /// Puts a deleted list back under its original key.
  Future<void> restoreList(ListModel list) {
    return _lock.synchronized(() async {
      try {
        await _listsBox.put(list.name, list);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAllLists().where((candidate) => !candidate.pinned),
          ),
        );
      } catch (e) {
        debugPrint('StorageService.restoreList error: $e');
        rethrow;
      }
    });
  }

  /// Restores [item] into the underlying list at [index].
  ///
  /// Used by undo. The index is clamped so a concurrent change cannot throw.
  Future<void> restoreItem(String listName, TodoItem item, int index) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;
        final items = [...list.items]
          ..removeWhere((candidate) => candidate.id == item.id);
        items.insert(index.clamp(0, items.length), item);
        await _listsBox.put(listName, list.copyWith(items: items));
      } catch (e) {
        debugPrint('StorageService.restoreItem error: $e');
        rethrow;
      }
    });
  }

  /// Moves every completed item in [listName] to the archive.
  Future<void> archiveCompletedItems(String listName) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;

        final now = DateTime.now();
        final updatedItems = list.items.map((item) {
          if (!item.isCompleted || item.isArchived) return item;
          return item.copyWith(
            isArchived: true,
            completedAt: item.completedAt ?? now,
          );
        }).toList();

        await _listsBox.put(listName, list.copyWith(items: updatedItems));
      } catch (e) {
        debugPrint('StorageService.archiveCompletedItems error: $e');
        rethrow;
      }
    });
  }

  Future<void> setItemArchived(
    String listName,
    String itemId, {
    required bool archived,
  }) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(isArchived: archived);
        }).toList();
        await _listsBox.put(listName, list.copyWith(items: updatedItems));
      } catch (e) {
        debugPrint('StorageService.setItemArchived error: $e');
        rethrow;
      }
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
  /// A failed restore throws [LibraryRestoreException] for the caller to
  /// report.
  Future<void> importLists(List<ListModel> lists, {required bool replace}) {
    return _lock.synchronized(() async {
      if (replace && lists.isEmpty) {
        throw StateError(
          'Refusing to replace the library with an empty import',
        );
      }
      final before = Map<String, ListModel>.from(_listsBox.toMap());
      try {
        if (replace) {
          final incomingNames = {for (final list in lists) list.name};
          await _listsBox.deleteAll(
            before.keys.where((name) => !incomingNames.contains(name)).toList(),
          );
          await _listsBox.putAll({for (final list in lists) list.name: list});
        } else {
          final merged = Map<String, ListModel>.from(before);
          for (final incoming in lists) {
            final existing = merged[incoming.name];
            merged[incoming.name] = existing == null
                ? incoming
                : existing.copyWith(
                    items: _mergeItems(existing.items, incoming.items),
                  );
          }
          await _listsBox.putAll(merged);
        }
      } on Object catch (e) {
        debugPrint('StorageService.importLists error: $e; restoring');
        await _restoreLists(before);
        rethrow;
      }
    });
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

  Future<void> _restoreLists(Map<String, ListModel> snapshot) async {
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
      for (final list in normalizedUnpinned(unpinnedLists)) list.name: list,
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
