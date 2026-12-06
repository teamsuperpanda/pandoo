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
  late Box<ListModel> _listsBox;
  late Box<dynamic> _metaBox;
  final _lock = _AsyncLock();
  int _unreadableCount = 0;
  Uint8List? _unreadableRawData;

  /// Number of stored records this session could not decode.
  int get unreadableCount => _unreadableCount;

  /// Raw box file captured before any repair, or null when nothing was unreadable.
  Uint8List? get unreadableRawData => _unreadableRawData;

  Future<void> init({
    String? testPath,
    @visibleForTesting Future<void> Function()? failOpen,
  }) async {
    _unreadableCount = 0;
    _unreadableRawData = null;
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
      _listsBox = await _openListsBox();
      await _runMigrations();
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
  Future<Box<ListModel>> _openListsBox() async {
    final boxFile = File(_boxPath(listsBoxName));
    if (!boxFile.existsSync()) {
      return await Hive.openBox<ListModel>(listsBoxName, crashRecovery: false);
    }

    final scratch = 'lists_probe_${DateTime.now().microsecondsSinceEpoch}';
    final scratchFile = File(_boxPath(scratch));
    await scratchFile.writeAsBytes(await boxFile.readAsBytes());
    final fullLength = await scratchFile.length();

    final salvaged = <String, ListModel>{};
    var failures = 0;
    final lazy = await Hive.openLazyBox<ListModel>(scratch);
    try {
      for (final key in lazy.keys) {
        try {
          final value = await lazy.get(key);
          if (value != null) salvaged[key.toString()] = value;
        } on Object catch (e) {
          debugPrint('StorageService: skipped unreadable record $key: $e');
          failures++;
        }
      }
      // A checksum break truncates the scratch copy mid-file. The records after
      // it cannot be counted here, so this flags at least one lost record.
      if (await scratchFile.length() < fullLength) failures++;
    } finally {
      await lazy.close();
    }
    await Hive.deleteBoxFromDisk(scratch);

    if (failures == 0) {
      return await Hive.openBox<ListModel>(listsBoxName, crashRecovery: false);
    }

    // Keep the raw file before repairing so nothing derived from a failed
    // decode can overwrite it.
    _unreadableCount = failures;
    _unreadableRawData = await boxFile.readAsBytes();
    await boxFile.rename(
      '${boxFile.path}.quarantine-${DateTime.now().millisecondsSinceEpoch}',
    );
    final box = await Hive.openBox<ListModel>(
      listsBoxName,
      crashRecovery: false,
    );
    if (salvaged.isNotEmpty) await box.putAll(salvaged);
    return box;
  }

  String _boxPath(String name) {
    final metaPath = _metaBox.path;
    final directory = metaPath == null
        ? Directory.current.path
        : File(metaPath).parent.path;
    return '$directory/$name.hive';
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
  /// written back.
  ListModel? _listAt(dynamic key) {
    try {
      return _listsBox.get(key);
    } on Object catch (e) {
      debugPrint('StorageService: skipped unreadable record $key: $e');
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
