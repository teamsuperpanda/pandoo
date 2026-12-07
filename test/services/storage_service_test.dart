import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';

import '../widgets/helpers/mock_box.dart';

void main() {
  late MockBox mockBox;
  late StorageService storage;

  setUp(() async {
    mockBox = MockBox();
    StorageService.setTestInstance(mockBox);
    storage = StorageService();
  });

  tearDown(() async {
    await storage.close();
  });

  test('Add list successfully', () async {
    final result = await storage.addList('Test List');
    expect(result, isTrue);
    expect(mockBox.get('Test List'), isNotNull);
  });

  test('Cannot add duplicate list', () async {
    await storage.addList('Test List');
    final result = await storage.addList('Test List');
    expect(result, isFalse);
  });

  test('Add list writes every item in the same operation', () async {
    final result = await storage.addList(
      'Groceries',
      items: ['Milk', 'Eggs', 'Bread'],
    );

    expect(result, isTrue);
    final list = mockBox.get('Groceries');
    expect(list?.items.map((item) => item.text), ['Milk', 'Eggs', 'Bread']);
  });

  test('Get all lists returns sorted lists', () async {
    await storage.addList('List 2');
    await storage.addList('List 1');
    await storage.addList('List 3');

    final lists = storage.getAllLists();
    expect(lists.length, equals(3));
    expect(lists.map((e) => e.order), equals([0, 1, 2]));
  });

  test('Pinned lists sorted alphabetically', () async {
    await storage.addList('B List');
    await storage.addList('A List');
    await storage.togglePin('A List');
    await storage.togglePin('B List');

    final lists = storage.getAllLists();
    expect(lists.length, equals(2));
    expect(lists[0].pinned, isTrue);
    expect(lists[1].pinned, isTrue);
    expect(lists[0].name, equals('A List'));
    expect(lists[1].name, equals('B List'));
  });

  test('Pinned lists come before unpinned', () async {
    await storage.addList('B');
    await storage.addList('A');
    await storage.togglePin('A');

    final lists = storage.getAllLists();
    expect(lists.length, equals(2));
    expect(lists[0].name, equals('A'));
    expect(lists[0].pinned, isTrue);
    expect(lists[1].name, equals('B'));
    expect(lists[1].pinned, isFalse);
  });

  test('Pinning a list normalizes order before adding another list', () async {
    await storage.addList('First');
    await storage.addList('Second');

    await storage.togglePin('First');
    await storage.addList('Third');

    final unpinned = storage.getAllLists().where((list) => !list.pinned);
    expect(unpinned.map((list) => list.name), ['Second', 'Third']);
    expect(unpinned.map((list) => list.order), [0, 1]);
  });

  test('Unpinning appends the list before adding another list', () async {
    await storage.addList('First');
    await storage.addList('Second');
    await storage.togglePin('First');

    await storage.togglePin('First');
    await storage.addList('Third');

    final unpinned = storage.getAllLists().where((list) => !list.pinned);
    expect(unpinned.map((list) => list.name), ['Second', 'First', 'Third']);
    expect(unpinned.map((list) => list.order), [0, 1, 2]);
  });

  test('Deleting with pinned lists normalizes only unpinned order', () async {
    await storage.addList('Delete');
    await storage.addList('Keep');
    await storage.addList('Pinned');
    await storage.togglePin('Pinned');

    await storage.deleteList('Delete');
    await storage.addList('Added');

    final lists = storage.getAllLists();
    expect(lists.first.name, 'Pinned');
    expect(lists.first.pinned, isTrue);
    expect(lists.first.order, 2);
    final unpinned = lists.where((list) => !list.pinned);
    expect(unpinned.map((list) => list.name), ['Keep', 'Added']);
    expect(unpinned.map((list) => list.order), [0, 1]);
  });

  test('Repeated pin changes keep unpinned ordering deterministic', () async {
    await storage.addList('First');
    await storage.addList('Second');
    await storage.addList('Third');

    await storage.togglePin('Second');
    await storage.togglePin('Second');
    await storage.togglePin('First');
    await storage.togglePin('First');

    final unpinned = storage.getAllLists().where((list) => !list.pinned);
    expect(unpinned.map((list) => list.name), ['Third', 'Second', 'First']);
    expect(unpinned.map((list) => list.order), [0, 1, 2]);
  });

  test('Pin batch failure leaves pinned state and orders unchanged', () async {
    await storage.addList('First');
    await storage.addList('Second');
    await storage.addList('Third');
    mockBox
      ..putError = StateError('batch failed')
      ..putErrorKey = 'Second';

    await expectLater(storage.togglePin('First'), throwsStateError);

    final lists = storage.getAllLists();
    expect(lists.map((list) => list.name), ['First', 'Second', 'Third']);
    expect(lists.map((list) => list.pinned), [isFalse, isFalse, isFalse]);
    expect(lists.map((list) => list.order), [0, 1, 2]);
  });

  test('Delete item from list removes only that item', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', 'Item 1');
    await storage.addItemToList('Test', 'Item 2');
    await storage.addItemToList('Test', 'Item 3');

    final list = storage.getList('Test')!;
    final itemToDelete = list.items[1];

    await storage.deleteItemFromList('Test', itemToDelete.id);

    final updated = storage.getList('Test')!;
    expect(updated.items.length, equals(2));
    expect(updated.items[0].text, equals('Item 1'));
    expect(updated.items[1].text, equals('Item 3'));
  });

  test('Delete item with missing id does nothing', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', 'Item 1');

    await storage.deleteItemFromList('Test', 'nonexistent');

    final updated = storage.getList('Test')!;
    expect(updated.items.length, equals(1));
  });

  test('Delete item from missing list does not throw', () async {
    await expectLater(
      storage.deleteItemFromList('NoSuchList', 'any-id'),
      completes,
    );
  });

  test('Rename trims and rejects empty names', () async {
    await storage.addList('Test');
    final result = await storage.renameList('Test', '  ');
    expect(result, isFalse);
    expect(storage.getList('Test'), isNotNull);
  });

  test('Rename to same trimmed name returns false', () async {
    await storage.addList('Test');
    final result = await storage.renameList('Test', 'Test');
    expect(result, isFalse);
  });

  test('Rename trims whitespace from new name', () async {
    await storage.addList('Old');
    final result = await storage.renameList('Old', '  New  ');
    expect(result, isTrue);
    expect(storage.getList('New'), isNotNull);
    expect(storage.getList('Old'), isNull);
  });

  test('Rename put failure retains the source list', () async {
    await storage.addList('Old');
    mockBox
      ..putError = StateError('put failed')
      ..putErrorKey = 'New';

    await expectLater(storage.renameList('Old', 'New'), throwsStateError);

    expect(storage.getList('Old'), isNotNull);
    expect(storage.getList('New'), isNull);
  });

  test('Rename delete failure rolls back copy and retains source', () async {
    await storage.addList('Old');
    mockBox
      ..deleteError = StateError('delete failed')
      ..deleteErrorKey = 'Old';

    await expectLater(storage.renameList('Old', 'New'), throwsStateError);

    expect(storage.getList('Old'), isNotNull);
    expect(storage.getList('New'), isNull);
  });

  test('toggle keeps every field except completion', () async {
    await mockBox.put(
      'Test',
      ListModel(
        name: 'Test',
        order: 0,
        items: [TodoItem(text: 'Milk', id: 'keep-me')],
      ),
    );

    await storage.toggleItemCompletion('Test', 'keep-me');

    final item = storage.getList('Test')!.items.single;
    expect(item.id, 'keep-me');
    expect(item.text, 'Milk');
    expect(item.isCompleted, isTrue);
  });

  test('List names longer than the limit are rejected', () async {
    expect(await storage.addList('a' * ListModel.maxNameLength), isTrue);
    expect(await storage.addList('b' * (ListModel.maxNameLength + 1)), isFalse);
  });

  test('Rename to an over-long name is rejected', () async {
    await storage.addList('Test');
    final result = await storage.renameList(
      'Test',
      'b' * (ListModel.maxNameLength + 1),
    );
    expect(result, isFalse);
    expect(storage.getList('Test'), isNotNull);
  });

  test('Item text is trimmed and over-long items are ignored', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', '  padded  ');
    await storage.addItemToList('Test', 'x' * (TodoItem.maxTextLength + 1));

    final items = storage.getList('Test')!.items;
    expect(items, hasLength(1));
    expect(items.single.text, 'padded');
  });

  test('restoreList brings back a deleted list with its items', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', 'Milk');
    final snapshot = storage.getList('Test')!;

    await storage.deleteList('Test');
    expect(storage.getList('Test'), isNull);

    await storage.restoreList(snapshot);
    expect(storage.getList('Test')!.items.single.text, 'Milk');
  });

  test(
    'archiveCompletedItems archives completed items without deleting',
    () async {
      await mockBox.put(
        'Test',
        ListModel(
          name: 'Test',
          order: 0,
          items: [
            TodoItem(text: 'Done one', isCompleted: true),
            TodoItem(text: 'Keep'),
            TodoItem(text: 'Done two', isCompleted: true),
          ],
        ),
      );

      await storage.archiveCompletedItems('Test');

      final items = storage.getList('Test')!.items;
      expect(items.map((item) => item.text), ['Done one', 'Keep', 'Done two']);
      expect(items.where((item) => item.isArchived).map((item) => item.text), [
        'Done one',
        'Done two',
      ]);
      expect(
        items
            .where((item) => item.isArchived)
            .every((item) => item.completedAt != null),
        isTrue,
      );
    },
  );

  test('setItemArchived restores an archived item to the list', () async {
    final item = TodoItem(
      text: 'Done',
      isCompleted: true,
      isArchived: true,
      completedAt: DateTime(2026, 12, 2),
    );
    await mockBox.put('Test', ListModel(name: 'Test', order: 0, items: [item]));

    await storage.setItemArchived('Test', item.id, archived: false);

    final restored = storage.getList('Test')!.items.single;
    expect(restored.isArchived, isFalse);
    expect(restored.isCompleted, isTrue);
    expect(restored.completedAt, item.completedAt);
  });

  test('deleting an archived item removes it permanently', () async {
    final archived = TodoItem(
      text: 'Done',
      isCompleted: true,
      isArchived: true,
    );
    await mockBox.put(
      'Test',
      ListModel(
        name: 'Test',
        order: 0,
        items: [
          archived,
          TodoItem(text: 'Keep'),
        ],
      ),
    );

    await storage.deleteItemFromList('Test', archived.id);

    expect(storage.getList('Test')!.items.map((item) => item.text), ['Keep']);
  });

  test('toggleItemCompletion records then clears completedAt', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', 'Milk');
    final id = storage.getList('Test')!.items.single.id;

    await storage.toggleItemCompletion('Test', id);
    final completed = storage.getList('Test')!.items.single;
    expect(completed.isCompleted, isTrue);
    expect(completed.completedAt, isNotNull);

    await storage.toggleItemCompletion('Test', id);
    final reopened = storage.getList('Test')!.items.single;
    expect(reopened.isCompleted, isFalse);
    expect(reopened.completedAt, isNull);
  });

  test('mock box notifies its listeners on put', () async {
    var calls = 0;
    mockBox.listenable().addListener(() => calls++);
    await mockBox.put('X', ListModel(name: 'X', order: 0));
    expect(calls, 1);
  });

  test('restoreItem puts the item back at its original position', () async {
    await storage.addList('Test');
    await storage.addItemToList('Test', 'A');
    await storage.addItemToList('Test', 'B');
    await storage.addItemToList('Test', 'C');

    final removed = storage.getList('Test')!.items[1];
    await storage.deleteItemFromList('Test', removed.id);
    await storage.restoreItem('Test', removed, 1);

    expect(storage.getList('Test')!.items.map((item) => item.text), [
      'A',
      'B',
      'C',
    ]);
  });

  test(
    'a repeated late decode failure counts once and stays exported',
    () async {
      await mockBox.put('Good', ListModel(name: 'Good', order: 0));
      await mockBox.put('Broken', ListModel(name: 'Broken', order: 0));
      mockBox.getErrorKeys.add('Broken');

      expect(storage.getAllLists().map((list) => list.name), ['Good']);
      expect(storage.unreadableRecordCount, 1);
      // Every read sees the same record, so the count must not climb.
      expect(storage.getAllLists().map((list) => list.name), ['Good']);
      expect(storage.unreadableRecordCount, 1);

      await storage.markUnreadableExported();
      expect(storage.unreadableRecordCount, 0);
      // Exporting acknowledges that record, so the banner stays dismissed.
      expect(storage.getAllLists().map((list) => list.name), ['Good']);
      expect(storage.unreadableRecordCount, 0);

      await mockBox.put('Other', ListModel(name: 'Other', order: 0));
      mockBox.getErrorKeys.add('Other');
      expect(storage.getAllLists().map((list) => list.name), ['Good']);
      expect(storage.unreadableRecordCount, 1);
    },
  );

  test('a decode failure after init bumps the unreadable count', () async {
    await mockBox.put('Broken', ListModel(name: 'Broken', order: 0));
    mockBox.getError = StateError('late decode failure');

    expect(storage.getAllLists(), isEmpty);
    expect(storage.unreadableRecordCount, 1);

    await Future<void>.delayed(Duration.zero);
    expect(storage.unreadableRecords.value, 1);
  });
}
