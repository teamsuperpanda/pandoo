import 'dart:async';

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
  late Box<ListModel> _listsBox;
  late Box<dynamic> _metaBox;
  final _lock = _AsyncLock();

  Future<void> init({
    String? testPath,
    @visibleForTesting Future<void> Function()? failOpen,
  }) async {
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
      _listsBox = await Hive.openBox<ListModel>(listsBoxName);
      _metaBox = await Hive.openBox<dynamic>(metaBoxName);
      await _runMigrations();
    } catch (e) {
      debugPrint('StorageService.init error: $e');
      rethrow;
    }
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
    return orderedLists(_listsBox.values);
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
    return _listsBox.get(name);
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
