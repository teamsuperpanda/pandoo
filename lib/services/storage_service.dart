import 'dart:async';
import 'dart:io';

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

class StorageService {
  factory StorageService() => _instance;
  StorageService._internal();
  static StorageService _instance = StorageService._internal();

  static const String listsBoxName = 'lists';
  static const String metaBoxName = 'meta';
  static const String _quarantinePathKey = 'quarantine_path';
  static const String _quarantineCountKey = 'quarantine_count';
  static const String _exportFileName = 'pandoo-unreadable.hive';
  late Box<ListModel> _listsBox;
  late Box<dynamic> _metaBox;
  final _lock = _AsyncLock();
  int _unreadableRecordCount = 0;
  bool _entireBoxUnreadable = false;
  String? _quarantinePath;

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

  /// Raw bytes of the quarantined box, or null when nothing was quarantined.
  Uint8List? get unreadableRawData {
    final path = _quarantinePath;
    if (path == null) return null;
    final file = File(path);
    return file.existsSync() ? file.readAsBytesSync() : null;
  }

  /// Writes a copy of the quarantined bytes to a stable file and returns its
  /// path, or null when nothing is quarantined.
  ///
  /// A copy avoids the platform clipboard size limit and survives the pruning
  /// that follows export. A missing quarantine file throws so the caller can
  /// report the failure.
  Future<String?> exportUnreadableRawData() async {
    final source = _quarantinePath;
    if (source == null) return null;
    final bytes = await File(source).readAsBytes();
    final directory = _hiveDirectory();
    if (directory == null) return null;
    final export = File('${directory.path}/$_exportFileName');
    await export.writeAsBytes(bytes, flush: true);
    return export.path;
  }

  /// Clears the pending-export banner and deletes the quarantined copy now that
  /// the raw bytes reached the user.
  Future<void> markUnreadableExported() async {
    final path = _quarantinePath;
    _unreadableRecordCount = 0;
    _entireBoxUnreadable = false;
    _quarantinePath = null;
    _publishUnreadable();
    if (path != null) _tryDelete(File(path));
    try {
      await _metaBox.delete(_quarantinePathKey);
      await _metaBox.delete(_quarantineCountKey);
    } on Object catch (_) {}
  }

  /// Deletes quarantine and probe copies. Used by reset so the plaintext copy
  /// does not outlive the data it came from.
  Future<void> deleteQuarantineCopies() async {
    final directory = _hiveDirectory();
    if (directory != null && directory.existsSync()) {
      _ownedCopies(directory).forEach(_tryDelete);
    }
    await markUnreadableExported();
  }

  Future<void> init({
    String? testPath,
    @visibleForTesting Future<void> Function()? failOpen,
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failRebuild,
    @visibleForTesting Future<void> Function()? failCopy,
  }) async {
    _unreadableRecordCount = 0;
    _entireBoxUnreadable = false;
    _quarantinePath = null;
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
    var unsafeTrim = false;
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
        // Crash recovery cuts an incomplete trailing frame, which is normal
        // after an OS-killed write. A middle frame with a bad CRC or length
        // also produces a recovery offset, but there the trim would delete
        // every later record, so only a tail too short to hold a whole frame
        // is treated as harmless.
        final recoveredLength = await scratchFile.length();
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
      // An I/O hiccup after a successful scan (length, close) falls through to
      // the normal open instead of becoming a startup error.
      debugPrint('StorageService: probe failed, opening the box directly: $e');
    } finally {
      try {
        await Hive.deleteBoxFromDisk(scratch);
      } on Object catch (_) {
        // A probe that failed to open may still hold its lock; the init sweep
        // removes the leftover copy.
      }
    }

    if (!wholeBox && !unsafeTrim && unreadable == 0) {
      return await Hive.openBox<ListModel>(
        listsBoxName,
        crashRecovery: truncated,
      );
    }
    if (unsafeTrim && unreadable == 0) {
      // The unreadable frame could not be counted by the probe, but at least
      // one record (and everything after it) is unreachable.
      unreadable = 1;
    }

    // Keep the raw file reachable before repairing so nothing derived from a
    // failed decode can overwrite it.
    final quarantinePath =
        '${boxFile.path}.quarantine-${DateTime.now().millisecondsSinceEpoch}';
    final quarantineName = File(quarantinePath).uri.pathSegments.last;
    final pendingExport = _quarantinePath;
    // Do not overwrite a pending export target: the prune below keeps the copy
    // the meta box points at, so replacing it would delete an unexported copy.
    final keepPrevious =
        pendingExport != null && File(pendingExport).existsSync();
    if (!keepPrevious) {
      _unreadableRecordCount = wholeBox ? 0 : unreadable;
      _entireBoxUnreadable = wholeBox;
      _quarantinePath = quarantinePath;
      _publishUnreadable();
      // Persist the file name before the rename so a process death in between
      // cannot strand the data under the quarantine name with no banner and no
      // export path. The name is resolved against the current hive directory on
      // load because app-container paths change across updates.
      try {
        await _metaBox.put(_quarantinePathKey, quarantineName);
        await _metaBox.put(_quarantineCountKey, wholeBox ? -1 : unreadable);
      } on Object catch (e) {
        debugPrint('StorageService: could not persist quarantine state: $e');
      }
    }
    try {
      await boxFile.rename(quarantinePath);
    } on Object {
      if (!keepPrevious) {
        _unreadableRecordCount = 0;
        _entireBoxUnreadable = false;
        _quarantinePath = null;
        _publishUnreadable();
        try {
          await _metaBox.delete(_quarantinePathKey);
          await _metaBox.delete(_quarantineCountKey);
        } on Object catch (_) {}
      }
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
      if (!keepPrevious) {
        try {
          await _metaBox.delete(_quarantinePathKey);
          await _metaBox.delete(_quarantineCountKey);
        } on Object catch (_) {}
      }
      _unreadableRecordCount = 0;
      _entireBoxUnreadable = false;
      _quarantinePath = null;
      _loadQuarantineState();
      rethrow;
    }
  }

  /// True when the bytes from [offset] cannot hold a whole frame, so Hive's
  /// recovery trim only dropped an incomplete trailing write.
  bool _tailCannotHoldWholeFrame(Uint8List bytes, int offset) {
    final remaining = bytes.length - offset;
    // Fewer than four bytes cannot even hold a frame length header.
    if (remaining < 4) return true;
    final frameLength = ByteData.sublistView(
      bytes,
    ).getUint32(offset, Endian.little);
    // A real frame is at least eight bytes; a shorter length is corruption.
    if (frameLength < 8) return false;
    return remaining < frameLength;
  }

  void _publishUnreadable() {
    final state = _entireBoxUnreadable ? -1 : _unreadableRecordCount;
    if (unreadableRecords.value != state) unreadableRecords.value = state;
  }

  void _bumpUnreadable() {
    _unreadableRecordCount++;
    final state = _entireBoxUnreadable ? -1 : _unreadableRecordCount;
    // A lazy decode can fail while a list is building; publish after the frame
    // so the banner rebuilds without a setState-during-build.
    scheduleMicrotask(() {
      if (unreadableRecords.value != state) unreadableRecords.value = state;
    });
  }

  void _loadQuarantineState() {
    final stored = _metaBox.get(_quarantinePathKey) as String?;
    if (stored == null) return;
    final directory = _hiveDirectory();
    final path = File(stored).isAbsolute || directory == null
        ? stored
        : '${directory.path}/$stored';
    if (!File(path).existsSync()) return;
    _quarantinePath = path;
    final count = _metaBox.get(_quarantineCountKey);
    if (count is int && count < 0) {
      _entireBoxUnreadable = true;
      _unreadableRecordCount = 0;
    } else {
      _entireBoxUnreadable = false;
      _unreadableRecordCount = count is int ? count : 1;
    }
    _publishUnreadable();
  }

  /// Removes leftover probe copies, the newest quarantine copy, and any other
  /// quarantine copy except the one the meta box still points at for export.
  void _pruneCopies() {
    final directory = _hiveDirectory();
    if (directory == null || !directory.existsSync()) return;
    final quarantine = <File>[];
    for (final file in _ownedCopies(directory)) {
      if (file.uri.pathSegments.last.startsWith('lists_probe_')) {
        _tryDelete(file);
      } else {
        quarantine.add(file);
      }
    }
    quarantine.sort((a, b) => b.path.compareTo(a.path));
    final protected = _quarantinePath;
    for (var i = 0; i < quarantine.length; i++) {
      final file = quarantine[i];
      if (i == 0 || file.path == protected) continue;
      _tryDelete(file);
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

  /// Reads the schema version written at first launch. Test-only.
  @visibleForTesting
  int? get schemaVersion => _metaBox.get('schema_version') as int?;

  Future<bool> addList(String name) {
    final trimmed = name.trim();
    return _lock.synchronized(() async {
      try {
        if (trimmed.isEmpty ||
            trimmed.length > ListModel.maxNameLength ||
            _listsBox.containsKey(trimmed)) {
          return false;
        }
        final unpinnedCount = getAllLists().where((l) => !l.pinned).length;
        final list = ListModel(name: trimmed, order: unpinnedCount);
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
      _bumpUnreadable();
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
            return item.copyWith(isCompleted: !item.isCompleted);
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

  /// Restores items removed by clean-completed at their original indices.
  Future<void> restoreItemsAt(String listName, List<(int, TodoItem)> entries) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null || entries.isEmpty) return;
        final items = [...list.items];
        final ordered = [...entries]..sort((a, b) => a.$1.compareTo(b.$1));
        for (final entry in ordered) {
          items.removeWhere((candidate) => candidate.id == entry.$2.id);
          items.insert(entry.$1.clamp(0, items.length), entry.$2);
        }
        await _listsBox.put(listName, list.copyWith(items: items));
      } catch (e) {
        debugPrint('StorageService.restoreItemsAt error: $e');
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

  Future<void> removeCompletedItems(String listName) {
    return _lock.synchronized(() async {
      try {
        final list = _listsBox.get(listName);
        if (list == null) return;

        final updatedItems = list.items
            .where((item) => !item.isCompleted)
            .toList();

        await _listsBox.put(listName, list.copyWith(items: updatedItems));
      } catch (e) {
        debugPrint('StorageService.removeCompletedItems error: $e');
        rethrow;
      }
    });
  }

  Future<void> close() async {
    if (_listsBox.isOpen) {
      await _listsBox.close();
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
