import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/item_order.dart';
import 'package:pandoo/core/list_order.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage/lists_store.dart';
import 'package:pandoo/services/storage/storage_result.dart';

/// List-level reads and writes over the `lists` box.
abstract interface class ListRepository {
  List<ListModel> getAll();
  ListModel? getByName(String name);
  ValueListenable<Box<ListModel>> listenable();
  Future<StorageResult> addList(String name, {List<String> items});
  Future<StorageResult> renameList(String oldName, String newName);
  Future<StorageResult> deleteList(String name);
  Future<StorageResult> reorderLists(int oldIndex, int newIndex);
  Future<StorageResult> togglePin(String listName);
  Future<StorageResult> setListColor(String listName, int? color);
  Future<StorageResult> setListDueDate(
    String listName,
    DateTime? dueDate, {
    required bool hasTime,
  });
  Future<StorageResult> restoreList(ListModel list);
  Future<StorageResult> importLists(
    List<ListModel> lists, {
    required bool replace,
  });
}

class HiveListRepository implements ListRepository {
  HiveListRepository(this._store);

  final ListsStore _store;

  Box<ListModel> get _box => _store.listsBox;

  @override
  List<ListModel> getAll() => _store.allLists();

  @override
  ListModel? getByName(String name) => _store.listByName(name);

  @override
  ValueListenable<Box<ListModel>> listenable() => _box.listenable();

  @override
  Future<StorageResult> addList(String name, {List<String> items = const []}) {
    final trimmed = name.trim();
    return _store.synchronized(() async {
      if (trimmed.isEmpty ||
          trimmed.length > ListModel.maxNameLength ||
          _store.nameTaken(trimmed)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final unpinnedCount = getAll().where((l) => !l.pinned).length;
        final list = ListModel(
          name: trimmed,
          order: unpinnedCount,
          items: [
            for (final (index, item) in items.indexed)
              if (item.trim().isNotEmpty &&
                  item.trim().length <= TodoItem.maxTextLength)
                TodoItem(text: item.trim(), order: index),
          ],
        );
        await _box.put(list.id, list);
      });
    });
  }

  @override
  Future<StorageResult> reorderLists(int oldIndex, int newIndex) {
    return _store.synchronized(() async {
      return await _store.guard(() async {
        final lists = getAll();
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

  @override
  Future<StorageResult> deleteList(String name) {
    return _store.synchronized(() async {
      return await _store.guard(() async {
        final list = getByName(name);
        if (list != null) await _box.delete(list.id);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAll().where((candidate) => !candidate.pinned),
          ),
        );
      });
    });
  }

  /// Renames [oldName] in place: the record keeps its id and its key.
  @override
  Future<StorageResult> renameList(String oldName, String newName) {
    return _store.synchronized(() async {
      final trimmed = newName.trim();
      if (trimmed.isEmpty ||
          trimmed.length > ListModel.maxNameLength ||
          trimmed == oldName) {
        return const StorageRejected();
      }
      final list = getByName(oldName);
      if (list == null || _store.nameTaken(trimmed)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        await _box.put(list.id, list.copyWith(name: trimmed));
      });
    });
  }

  @override
  Future<StorageResult> togglePin(String listName) {
    return _store.synchronized(() async {
      final list = getByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        final unpinnedLists = getAll()
            .where((candidate) => !candidate.pinned)
            .toList();
        if (list.pinned) {
          final unpinned = list.copyWith(
            pinned: false,
            order: unpinnedLists.length,
          );
          final updates = _normalizedUnpinnedUpdates(unpinnedLists);
          updates[list.id] = unpinned;
          await _box.putAll(updates);
        } else {
          final updates = _normalizedUnpinnedUpdates(
            unpinnedLists.where((candidate) => candidate.id != list.id),
          );
          updates[list.id] = list.copyWith(pinned: true);
          await _box.putAll(updates);
        }
      });
    });
  }

  /// Sets a list's colour; null clears it and restores the default card.
  @override
  Future<StorageResult> setListColor(String listName, int? color) {
    return _store.synchronized(() async {
      final list = getByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        await _box.put(
          list.id,
          list.copyWith(color: color, clearColor: color == null),
        );
      });
    });
  }

  /// Sets a list's due date; a null date clears it and its time flag.
  @override
  Future<StorageResult> setListDueDate(
    String listName,
    DateTime? dueDate, {
    required bool hasTime,
  }) {
    return _store.synchronized(() async {
      final list = getByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        await _box.put(
          list.id,
          list.copyWith(
            dueDate: dueDate,
            clearDueDate: dueDate == null,
            hasDueTime: dueDate != null && hasTime,
          ),
        );
      });
    });
  }

  /// Puts a deleted list back under its id, so an undo restores the same list.
  @override
  Future<StorageResult> restoreList(ListModel list) {
    return _store.synchronized(() async {
      return await _store.guard(() async {
        await _box.put(list.id, list);
        await _putAllIfNotEmpty(
          _normalizedUnpinnedUpdates(
            getAll().where((candidate) => !candidate.pinned),
          ),
        );
      });
    });
  }

  /// Replaces every list with [lists], or merges them by list name and item id.
  ///
  /// Refuses a replace with no lists: deleting the whole library is not what
  /// an empty import means. The box is captured first and restored if any
  /// write fails, so a partial import never leaves the library half replaced.
  /// A failed rollback comes back as a [StorageFailure] wrapping
  /// [LibraryRestoreException] for the caller to report.
  @override
  Future<StorageResult> importLists(
    List<ListModel> lists, {
    required bool replace,
  }) async {
    if (replace && lists.isEmpty) {
      return StorageFailure(
        StateError('Refusing to replace the library with an empty import'),
      );
    }
    return await _store.synchronized(() async {
      final before = Map<dynamic, ListModel>.from(_box.toMap());
      try {
        if (replace) {
          await _box.deleteAll(before.keys.toList());
          await _box.putAll({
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
                // A backup that carries a colour wins; one that does not keeps
                // the colour the existing list already had.
                color: incoming.color,
                dueDate: incoming.dueDate ?? existing.value.dueDate,
                hasDueTime: incoming.dueDate != null
                    ? incoming.hasDueTime
                    : existing.value.hasDueTime,
              );
            }
          }
          await _box.putAll(merged);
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
  /// not create two lists, which [ListsStore.nameTaken] would then refuse to
  /// edit.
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
    var nextOrder =
        1 +
        merged.fold<int>(
          0,
          (highest, item) => item.order >= highest ? item.order : highest,
        );
    for (final item in incoming) {
      final index = indexById[item.id];
      if (index == null) {
        indexById[item.id] = merged.length;
        merged.add(item.copyWith(order: nextOrder++));
      } else {
        // Keep the local row's position; the backup's order may collide with it.
        merged[index] = item.copyWith(order: merged[index].order);
      }
    }
    return normalizedOrder(merged);
  }

  Future<void> _restoreLists(Map<dynamic, ListModel> snapshot) async {
    try {
      await _box.deleteAll(_box.keys.toList());
      await _box.putAll(snapshot);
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
      await _box.putAll(updates);
    }
  }
}
