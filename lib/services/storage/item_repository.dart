import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/item_order.dart';
import 'package:pandoo/core/recurrence.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage/lists_store.dart';
import 'package:pandoo/services/storage/storage_result.dart';

/// Item-level writes over the records in the `lists` box.
abstract interface class ItemRepository {
  Future<StorageResult> addItem(
    String listName,
    String text, {
    DateTime? dueDate,
    bool hasDueTime = false,
  });
  Future<StorageResult> addSubtask(
    String listName,
    String parentId,
    String text,
  );
  Future<StorageResult> toggleCompletion(String listName, String itemId);
  Future<StorageResult> setCompletion(
    String listName,
    String itemId, {
    required bool completed,
    bool includeChildren = false,
  });
  Future<StorageResult> deleteItem(String listName, String itemId);
  Future<StorageResult> updateText(
    String listName,
    String itemId,
    String newText,
  );
  Future<StorageResult> restoreItem(String listName, TodoItem item, int index);
  Future<StorageResult> archiveCompleted(String listName);
  Future<StorageResult> setArchived(
    String listName,
    String itemId, {
    required bool archived,
  });
  Future<StorageResult> setDueDate(
    String listName,
    String itemId,
    DateTime? dueDate, {
    required bool hasTime,
  });
  Future<StorageResult> setPriority(
    String listName,
    String itemId,
    ItemPriority priority,
  );
  Future<StorageResult> setNote(String listName, String itemId, String note);
  Future<StorageResult> setTags(
    String listName,
    String itemId,
    List<String> tags,
  );
  Future<StorageResult> setRecurrence(
    String listName,
    String itemId,
    RecurrenceFrequency recurrence, {
    int interval = 1,
  });
  Future<StorageResult> reorderItems(
    String listName,
    List<String> orderedItemIds,
  );

  /// Creates the next occurrence of every open item whose repeat has lapsed and
  /// keeps the lapsed one as an overdue row without its rule.
  Future<StorageResult> rollOverdueRecurring({required DateTime now});
}

class HiveItemRepository implements ItemRepository {
  HiveItemRepository(this._store);

  final ListsStore _store;

  Box<ListModel> get _box => _store.listsBox;

  @override
  Future<StorageResult> addItem(
    String listName,
    String text, {
    DateTime? dueDate,
    bool hasDueTime = false,
  }) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      final trimmed = text.trim();
      if (list == null ||
          trimmed.isEmpty ||
          trimmed.length > TodoItem.maxTextLength) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = [
          ...list.items,
          TodoItem(
            text: trimmed,
            order: _nextOrder(list.items),
            dueDate: dueDate,
            hasDueTime: dueDate != null && hasDueTime,
          ),
        ];
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  @override
  Future<StorageResult> toggleCompletion(String listName, String itemId) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        final now = DateTime.now();
        final newlyCompleted = <String>{};
        final updatedItems = list.items.map((item) {
          if (item.id == itemId) {
            final completed = !item.isCompleted;
            if (completed) newlyCompleted.add(item.id);
            return item.copyWith(
              isCompleted: completed,
              completedAt: completed ? now : null,
              clearCompletedAt: !completed,
            );
          }
          return item;
        }).toList();

        await _box.put(
          list.id,
          list.copyWith(
            items: _repeatCompleted(
              updatedItems,
              now: now,
              completedIds: newlyCompleted,
            ),
          ),
        );
      });
    });
  }

  /// Adds [text] as a child of [parentId], keeping the parent's own state.
  ///
  /// [StorageRejected] means the list or parent is gone, the parent is already
  /// a subtask (one level only), or the text is empty or too long.
  @override
  Future<StorageResult> addSubtask(
    String listName,
    String parentId,
    String text,
  ) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      final trimmed = text.trim();
      if (list == null ||
          trimmed.isEmpty ||
          trimmed.length > TodoItem.maxTextLength) {
        return const StorageRejected();
      }
      final parent = list.items
          .where((item) => item.id == parentId)
          .firstOrNull;
      if (parent == null || parent.isSubtask) return const StorageRejected();
      return await _store.guard(() async {
        final updatedItems = [
          ...list.items,
          TodoItem(
            text: trimmed,
            parentId: parentId,
            order: _nextOrder(list.items),
          ),
        ];
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Sets [itemId]'s completion, and with [includeChildren] its children's.
  ///
  /// Clearing completion never touches the children, so reopening a parent
  /// leaves the work they record intact.
  @override
  Future<StorageResult> setCompletion(
    String listName,
    String itemId, {
    required bool completed,
    bool includeChildren = false,
  }) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      final now = DateTime.now();
      bool changes(TodoItem item) =>
          item.id == itemId ||
          (includeChildren && completed && item.parentId == itemId);
      return await _store.guard(() async {
        final newlyCompleted = <String>{};
        final updatedItems = list.items.map((item) {
          if (!changes(item) || item.isCompleted == completed) return item;
          if (completed) newlyCompleted.add(item.id);
          return item.copyWith(
            isCompleted: completed,
            completedAt: completed ? item.completedAt ?? now : null,
            clearCompletedAt: !completed,
          );
        }).toList();
        await _box.put(
          list.id,
          list.copyWith(
            items: _repeatCompleted(
              updatedItems,
              now: now,
              completedIds: newlyCompleted,
            ),
          ),
        );
      });
    });
  }

  /// Removes [itemId] and, when it is a live parent, its children in one write.
  ///
  /// A permanent delete from the archive names only the parent, so a live child
  /// survives it; only archived children leave with an archived parent.
  @override
  Future<StorageResult> deleteItem(String listName, String itemId) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      final parentIsArchived = list.items.any(
        (item) => item.id == itemId && item.isArchived,
      );
      return await _store.guard(() async {
        final updatedItems = list.items.where((item) {
          if (item.id == itemId) return false;
          if (item.parentId != itemId) return true;
          return parentIsArchived && !item.isArchived;
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Replaces only an item's text, keeping completion, id, completion time,
  /// archive state and its position in the list unchanged.
  ///
  /// [StorageRejected] means the text is empty or too long, or the list or item
  /// is gone, so the caller can keep the field open for a retry.
  @override
  Future<StorageResult> updateText(
    String listName,
    String itemId,
    String newText,
  ) {
    return _store.synchronized(() async {
      final trimmed = newText.trim();
      if (trimmed.isEmpty || trimmed.length > TodoItem.maxTextLength) {
        return const StorageRejected();
      }
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items
            .map(
              (item) => item.id == itemId && item.text != trimmed
                  ? item.copyWith(text: trimmed)
                  : item,
            )
            .toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Restores [item] into the underlying list at [index].
  ///
  /// Used by undo. The index is clamped so a concurrent change cannot throw.
  /// Orders are rewritten compactly so the restored row lands at its slot.
  @override
  Future<StorageResult> restoreItem(String listName, TodoItem item, int index) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        final items = [...list.items]
          ..removeWhere((candidate) => candidate.id == item.id);
        items.insert(index.clamp(0, items.length), item);
        await _box.put(list.id, list.copyWith(items: normalizedOrder(items)));
      });
    });
  }

  /// Moves every completed item in [listName] to the archive.
  @override
  Future<StorageResult> archiveCompleted(String listName) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        final now = DateTime.now();
        final updatedItems = list.items.map((item) {
          if (!item.isCompleted || item.isArchived) return item;
          return item.copyWith(
            isArchived: true,
            completedAt: item.completedAt ?? now,
          );
        }).toList();

        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  @override
  Future<StorageResult> setArchived(
    String listName,
    String itemId, {
    required bool archived,
  }) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(isArchived: archived);
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Sets or clears [itemId]'s due date, keeping every other field.
  @override
  Future<StorageResult> setDueDate(
    String listName,
    String itemId,
    DateTime? dueDate, {
    required bool hasTime,
  }) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(
            dueDate: dueDate,
            clearDueDate: dueDate == null,
            hasDueTime: dueDate != null && hasTime,
          );
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Sets [itemId]'s [priority], keeping every other field.
  @override
  Future<StorageResult> setPriority(
    String listName,
    String itemId,
    ItemPriority priority,
  ) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(priority: priority);
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Sets or clears [itemId]'s note, keeping every other field.
  ///
  /// [StorageRejected] means the note is too long, or the list or item is gone,
  /// so the caller can keep the field open for a retry.
  @override
  Future<StorageResult> setNote(String listName, String itemId, String note) {
    return _store.synchronized(() async {
      final trimmed = note.trim();
      if (trimmed.length > TodoItem.maxNoteLength) {
        return const StorageRejected();
      }
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(note: trimmed);
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Replaces [itemId]'s tags with the canonical form of [tags], keeping every
  /// other field.
  ///
  /// Over-long tags, duplicates and anything past
  /// [maxTagsPerItem] are dropped rather than rejected, so a caller can pass
  /// unfiltered user input. [StorageRejected] then only means the list or item
  /// is gone.
  @override
  Future<StorageResult> setTags(
    String listName,
    String itemId,
    List<String> tags,
  ) {
    final normalized = normalizeTags(tags);
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      if (!list.items.any((item) => item.id == itemId)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(tags: normalized);
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Sets [itemId]'s repeat rule, keeping every other field. The interval is
  /// clamped to 1..[maxRecurrenceInterval].
  @override
  Future<StorageResult> setRecurrence(
    String listName,
    String itemId,
    RecurrenceFrequency recurrence, {
    int interval = 1,
  }) {
    final clamped = interval.clamp(1, maxRecurrenceInterval);
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      final existing = list.items
          .where((item) => item.id == itemId)
          .firstOrNull;
      if (existing == null) return const StorageRejected();
      if (existing.isCompleted && recurrence != RecurrenceFrequency.none) {
        return const StorageRejected();
      }
      if (existing.isSubtask && recurrence != RecurrenceFrequency.none) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        final updatedItems = list.items.map((item) {
          if (item.id != itemId) return item;
          return item.copyWith(
            recurrence: recurrence,
            recurrenceInterval: clamped,
          );
        }).toList();
        await _box.put(list.id, list.copyWith(items: updatedItems));
      });
    });
  }

  /// Rewrites the manual order of [listName]'s items to match
  /// [orderedItemIds] and renumbers them 0..n-1 in one write.
  ///
  /// The ids must be exactly the list's item ids; anything else is rejected so
  /// a stale row index from a rebuild cannot drop or duplicate an item.
  @override
  Future<StorageResult> reorderItems(
    String listName,
    List<String> orderedItemIds,
  ) {
    return _store.synchronized(() async {
      final list = _store.listByName(listName);
      if (list == null) return const StorageRejected();
      final byId = {for (final item in list.items) item.id: item};
      if (orderedItemIds.length != byId.length ||
          orderedItemIds.toSet().length != byId.length ||
          !orderedItemIds.every(byId.containsKey)) {
        return const StorageRejected();
      }
      return await _store.guard(() async {
        await _box.put(
          list.id,
          list.copyWith(
            items: normalizedOrder([
              for (final id in orderedItemIds) byId[id]!,
            ]),
          ),
        );
      });
    });
  }

  /// One past the highest position, so an added item lands at the end of the
  /// manual order even when earlier deletes left gaps.
  static int _nextOrder(Iterable<TodoItem> items) {
    var next = 0;
    for (final item in items) {
      if (item.order >= next) next = item.order + 1;
    }
    return next;
  }

  /// Adds the next occurrence of every item [items] has just completed that
  /// repeats, and clears the rule on the finished copy.
  ///
  /// A finished occurrence keeps no rule, so one completion can only ever
  /// produce one successor, and the rule always lives on the open copy.
  List<TodoItem> _repeatCompleted(
    List<TodoItem> items, {
    required DateTime now,
    required Set<String> completedIds,
  }) {
    var order = _nextOrder(items);
    final finished = <TodoItem>[];
    final kept = <TodoItem>[];
    for (final item in items) {
      if (!completedIds.contains(item.id) ||
          !item.isCompleted ||
          !item.isRecurring) {
        kept.add(item);
        continue;
      }
      final next = nextRecurrence(item, now: now);
      if (next == null) {
        kept.add(item);
        continue;
      }
      kept.add(item.copyWith(recurrence: RecurrenceFrequency.none));
      finished.add(next.copyWith(order: order++));
    }
    if (finished.isEmpty) return items;
    return [...kept, ...finished];
  }

  /// Splits a lapsed occurrence into the overdue row it already is, with its
  /// rule dropped, and a fresh open copy on its next occurrence.
  ///
  /// The rule moves to the new copy so the same lapse cannot fork a second item
  /// on the next resume.
  @override
  Future<StorageResult> rollOverdueRecurring({required DateTime now}) {
    return _store.synchronized(
      () => _store.guard(() async {
        final localNow = now.toLocal();
        final today = DateTime(localNow.year, localNow.month, localNow.day);
        for (final list in _store.allLists()) {
          final items = <TodoItem>[];
          var order = _nextOrder(list.items);
          var changed = false;
          for (final item in list.items) {
            final due = item.dueDate;
            if (!item.isRecurring ||
                item.isCompleted ||
                item.isArchived ||
                due == null) {
              items.add(item);
              continue;
            }
            final dueLocal = due.toLocal();
            final overdue = item.hasDueTime
                ? due.isBefore(now)
                : DateTime(
                    dueLocal.year,
                    dueLocal.month,
                    dueLocal.day,
                  ).isBefore(today);
            if (!overdue) {
              items.add(item);
              continue;
            }
            items.add(item.copyWith(recurrence: RecurrenceFrequency.none));
            final nextDue = nextOccurrenceOnOrAfter(
              due,
              item.recurrence,
              interval: item.recurrenceInterval,
              now: item.hasDueTime ? now : today,
            )!;
            items.add(
              occurrenceCopy(
                item,
                nextDue,
                keepsTime: item.hasDueTime,
              ).copyWith(order: order++),
            );
            changed = true;
          }
          if (changed) await _box.put(list.id, list.copyWith(items: items));
        }
      }),
    );
  }
}
