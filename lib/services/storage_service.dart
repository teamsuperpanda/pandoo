import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage/item_repository.dart';
import 'package:pandoo/services/storage/list_repository.dart';
import 'package:pandoo/services/storage/lists_store.dart';
import 'package:pandoo/services/storage/storage_result.dart';

export 'package:pandoo/services/storage/storage_result.dart';

/// Thin facade over [ListsStore], [ListRepository] and [ItemRepository].
class StorageService {
  factory StorageService() => _instance;
  StorageService._internal() {
    _store = ListsStore();
    _lists = HiveListRepository(_store);
    _items = HiveItemRepository(_store);
  }
  static StorageService _instance = StorageService._internal();

  static const String listsBoxName = ListsStore.listsBoxName;
  static const String metaBoxName = ListsStore.metaBoxName;

  late final ListsStore _store;
  late final ListRepository _lists;
  late final ItemRepository _items;

  /// Banner state: 0 when clean, -1 when the whole box could not be read, and
  /// otherwise the number of records that could not be decoded.
  ValueNotifier<int> get unreadableRecords => _store.unreadableRecords;

  int get unreadableRecordCount => _store.unreadableRecordCount;

  bool get entireBoxUnreadable => _store.entireBoxUnreadable;

  Uint8List? get unreadableRawData => _store.unreadableRawData;

  int? get schemaVersion => _store.schemaVersion;

  Future<String?> exportUnreadableRawData() => _store.exportUnreadableRawData();

  Future<void> markUnreadableExported() => _store.markUnreadableExported();

  Future<void> deleteQuarantineCopies() => _store.deleteQuarantineCopies();

  Future<void> init({
    String? testPath,
    @visibleForTesting Future<void> Function()? failOpen,
    @visibleForTesting Future<void> Function()? failProbe,
    @visibleForTesting Future<void> Function()? failRebuild,
    @visibleForTesting Future<void> Function()? failCopy,
    @visibleForTesting Future<void> Function()? failAfterScan,
  }) {
    return _store.init(
      testPath: testPath,
      failOpen: failOpen,
      failProbe: failProbe,
      failRebuild: failRebuild,
      failCopy: failCopy,
      failAfterScan: failAfterScan,
    );
  }

  List<ListModel> getAllLists() => _lists.getAll();

  ListModel? getList(String name) => _lists.getByName(name);

  ValueListenable<Box<ListModel>> getBoxNotifier() => _lists.listenable();

  Future<StorageResult> addList(String name, {List<String> items = const []}) =>
      _lists.addList(name, items: items);

  Future<StorageResult> renameList(String oldName, String newName) =>
      _lists.renameList(oldName, newName);

  Future<StorageResult> deleteList(String name) => _lists.deleteList(name);

  Future<StorageResult> reorderLists(int oldIndex, int newIndex) =>
      _lists.reorderLists(oldIndex, newIndex);

  Future<StorageResult> togglePin(String listName) =>
      _lists.togglePin(listName);

  Future<StorageResult> setListStyle(
    String listName, {
    String? icon,
    int? color,
  }) => _lists.setListStyle(listName, icon: icon, color: color);

  Future<StorageResult> restoreList(ListModel list) => _lists.restoreList(list);

  Future<StorageResult> importLists(
    List<ListModel> lists, {
    required bool replace,
  }) => _lists.importLists(lists, replace: replace);

  Future<StorageResult> addItemToList(
    String listName,
    String item, {
    DateTime? dueDate,
    bool hasDueTime = false,
  }) =>
      _items.addItem(listName, item, dueDate: dueDate, hasDueTime: hasDueTime);

  Future<StorageResult> addSubtask(
    String listName,
    String parentId,
    String item,
  ) => _items.addSubtask(listName, parentId, item);

  Future<StorageResult> toggleItemCompletion(String listName, String itemId) =>
      _items.toggleCompletion(listName, itemId);

  Future<StorageResult> setItemCompletion(
    String listName,
    String itemId, {
    required bool completed,
    bool includeChildren = false,
  }) => _items.setCompletion(
    listName,
    itemId,
    completed: completed,
    includeChildren: includeChildren,
  );

  Future<StorageResult> deleteItemFromList(String listName, String itemId) =>
      _items.deleteItem(listName, itemId);

  Future<StorageResult> updateItemText(
    String listName,
    String itemId,
    String newText,
  ) => _items.updateText(listName, itemId, newText);

  Future<StorageResult> restoreItem(
    String listName,
    TodoItem item,
    int index,
  ) => _items.restoreItem(listName, item, index);

  Future<StorageResult> archiveCompletedItems(String listName) =>
      _items.archiveCompleted(listName);

  Future<StorageResult> setItemArchived(
    String listName,
    String itemId, {
    required bool archived,
  }) => _items.setArchived(listName, itemId, archived: archived);

  Future<StorageResult> setItemDueDate(
    String listName,
    String itemId,
    DateTime? dueDate, {
    required bool hasTime,
  }) => _items.setDueDate(listName, itemId, dueDate, hasTime: hasTime);

  Future<StorageResult> setItemPriority(
    String listName,
    String itemId,
    ItemPriority priority,
  ) => _items.setPriority(listName, itemId, priority);

  Future<StorageResult> setItemNote(
    String listName,
    String itemId,
    String note,
  ) => _items.setNote(listName, itemId, note);

  Future<StorageResult> setItemTags(
    String listName,
    String itemId,
    List<String> tags,
  ) => _items.setTags(listName, itemId, tags);

  Future<StorageResult> reorderItems(
    String listName,
    List<String> orderedItemIds,
  ) => _items.reorderItems(listName, orderedItemIds);

  Future<StorageResult> setItemRecurrence(
    String listName,
    String itemId,
    RecurrenceFrequency recurrence, {
    int interval = 1,
  }) => _items.setRecurrence(listName, itemId, recurrence, interval: interval);

  /// Creates the next occurrence of every lapsed repeat; the app has no
  /// background execution, so app start and each resume call it.
  Future<StorageResult> rollOverdueRecurringItems({DateTime? now}) =>
      _items.rollOverdueRecurring(now: now ?? DateTime.now());

  Future<void> close() => _store.close();

  @visibleForTesting
  static void setTestInstance(Box<ListModel> box) {
    try {
      if (_instance._store.listsBox.isOpen) {
        unawaited(_instance._store.listsBox.close());
      }
    } on Object catch (_) {}
    _instance = StorageService._internal();
    _instance._store.listsBox = box;
  }
}
