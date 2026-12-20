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
    expect(result, isA<StorageSuccess>());
    final list = storage.getList('Test List');
    expect(list, isNotNull);
    expect(mockBox.keys, [list!.id]);
  });

  test('Cannot add duplicate list', () async {
    await storage.addList('Test List');
    final result = await storage.addList('Test List');
    expect(result, isA<StorageRejected>());
  });

  test('Add list writes every item in the same operation', () async {
    final result = await storage.addList(
      'Groceries',
      items: ['Milk', 'Eggs', 'Bread'],
    );

    expect(result, isA<StorageSuccess>());
    final list = storage.getList('Groceries');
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

  test('setListStyle stores an icon and a colour', () async {
    await storage.addList('Groceries');

    final result = await storage.setListStyle(
      'Groceries',
      icon: 'star',
      color: 0xFF2196F3,
    );

    expect(result, isA<StorageSuccess>());
    final list = storage.getList('Groceries')!;
    expect(list.icon, 'star');
    expect(list.color, 0xFF2196F3);
    expect(list.name, 'Groceries');
    expect(list.id, mockBox.keys.single);
  });

  test('setListStyle with nulls restores the default look', () async {
    await storage.addList('Groceries');
    await storage.setListStyle('Groceries', icon: 'star', color: 0xFF2196F3);

    await storage.setListStyle('Groceries');

    final list = storage.getList('Groceries')!;
    expect(list.icon, isNull);
    expect(list.color, isNull);
    expect(list.hasStyle, isFalse);
  });

  test('setListStyle rejects an unknown list', () async {
    final result = await storage.setListStyle('Missing', icon: 'star');

    expect(result, isA<StorageRejected>());
  });

  test('setListStyle rejects an over-long icon', () async {
    await storage.addList('Groceries');

    final result = await storage.setListStyle(
      'Groceries',
      icon: 'x' * (ListModel.maxIconLength + 1),
    );

    expect(result, isA<StorageRejected>());
    expect(storage.getList('Groceries')!.icon, isNull);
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
      ..putErrorKey = storage.getList('Second')!.id;

    final result = await storage.togglePin('First');

    expect(result, isA<StorageFailure>());
    expect((result as StorageFailure).error, isA<StateError>());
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

  test('Delete item from missing list rejects instead of throwing', () async {
    expect(
      await storage.deleteItemFromList('NoSuchList', 'any-id'),
      isA<StorageRejected>(),
    );
  });

  test('Rename trims and rejects empty names', () async {
    await storage.addList('Test');
    final result = await storage.renameList('Test', '  ');
    expect(result, isA<StorageRejected>());
    expect(storage.getList('Test'), isNotNull);
  });

  test('Rename to same trimmed name is rejected', () async {
    await storage.addList('Test');
    final result = await storage.renameList('Test', 'Test');
    expect(result, isA<StorageRejected>());
  });

  test('Rename trims whitespace from new name', () async {
    await storage.addList('Old');
    final result = await storage.renameList('Old', '  New  ');
    expect(result, isA<StorageSuccess>());
    expect(storage.getList('New'), isNotNull);
    expect(storage.getList('Old'), isNull);
  });

  test('Rename put failure is returned and retains the source list', () async {
    await storage.addList('Old');
    mockBox
      ..putError = StateError('put failed')
      ..putErrorKey = storage.getList('Old')!.id;

    final result = await storage.renameList('Old', 'New');

    expect(result, isA<StorageFailure>());
    expect((result as StorageFailure).error, isA<StateError>());
    expect(storage.getList('Old'), isNotNull);
    expect(storage.getList('New'), isNull);
  });

  test('Rename updates the record in place', () async {
    await storage.addList('Old');
    final before = storage.getList('Old')!;

    expect(await storage.renameList('Old', 'New'), isA<StorageSuccess>());

    final after = storage.getList('New')!;
    expect(after.id, before.id);
    expect(mockBox.keys, [before.id]);
    expect(mockBox.length, 1);
  });

  test('Rename refuses a name another list already uses', () async {
    await storage.addList('Old');
    await storage.addList('Taken');

    expect(await storage.renameList('Old', 'Taken'), isA<StorageRejected>());
    expect(storage.getList('Old'), isNotNull);
    expect(storage.getList('Taken')!.items, isEmpty);
  });

  test('toggle keeps every field except completion', () async {
    await mockBox.putList(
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
    expect(
      await storage.addList('a' * ListModel.maxNameLength),
      isA<StorageSuccess>(),
    );
    expect(
      await storage.addList('b' * (ListModel.maxNameLength + 1)),
      isA<StorageRejected>(),
    );
  });

  test('Rename to an over-long name is rejected', () async {
    await storage.addList('Test');
    final result = await storage.renameList(
      'Test',
      'b' * (ListModel.maxNameLength + 1),
    );
    expect(result, isA<StorageRejected>());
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

  group('updateItemText', () {
    test('changes only the text and keeps fields and position', () async {
      final completedAt = DateTime(2026, 5, 1, 12, 30);
      final target = TodoItem(
        text: 'Milk',
        id: 'target',
        isCompleted: true,
        completedAt: completedAt,
        isArchived: true,
      );
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [
            TodoItem(text: 'A', id: 'a'),
            target,
            TodoItem(text: 'B', id: 'b'),
          ],
        ),
      );

      final result = await storage.updateItemText(
        'Test',
        'target',
        '  Oat milk  ',
      );

      expect(result, isA<StorageSuccess>());
      final items = storage.getList('Test')!.items;
      expect(items.map((item) => item.text), ['A', 'Oat milk', 'B']);
      final updated = items[1];
      expect(updated.id, 'target');
      expect(updated.isCompleted, isTrue);
      expect(updated.completedAt, completedAt);
      expect(updated.isArchived, isTrue);
    });

    test('rejects empty text without changing the item', () async {
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [TodoItem(text: 'Milk', id: 'm')],
        ),
      );

      expect(
        await storage.updateItemText('Test', 'm', '   '),
        isA<StorageRejected>(),
      );
      expect(storage.getList('Test')!.items.single.text, 'Milk');
    });

    test('rejects text over the limit', () async {
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [TodoItem(text: 'Milk', id: 'm')],
        ),
      );

      final tooLong = 'x' * (TodoItem.maxTextLength + 1);
      expect(
        await storage.updateItemText('Test', 'm', tooLong),
        isA<StorageRejected>(),
      );
      expect(storage.getList('Test')!.items.single.text, 'Milk');
    });

    test('rejects a missing list', () async {
      expect(
        await storage.updateItemText('NoList', 'm', 'Milk'),
        isA<StorageRejected>(),
      );
    });

    test('rejects a missing item', () async {
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [TodoItem(text: 'Milk', id: 'm')],
        ),
      );

      expect(
        await storage.updateItemText('Test', 'nonexistent', 'Oat'),
        isA<StorageRejected>(),
      );
      expect(storage.getList('Test')!.items.single.text, 'Milk');
    });

    test('unchanged text succeeds without rewriting the item', () async {
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [TodoItem(text: 'Milk', id: 'm')],
        ),
      );

      expect(
        await storage.updateItemText('Test', 'm', 'Milk'),
        isA<StorageSuccess>(),
      );
      expect(storage.getList('Test')!.items.single.text, 'Milk');
    });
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
      await mockBox.putList(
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
    await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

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
    await mockBox.putList(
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
    await mockBox.putList(ListModel(name: 'X', order: 0));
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

  group('setItemDueDate', () {
    test('sets the date and time and keeps every other field', () async {
      final original = TodoItem(
        text: 'Milk',
        isCompleted: true,
        completedAt: DateTime(2026, 12, 2),
      );
      await mockBox.putList(
        ListModel(name: 'Test', order: 0, items: [original]),
      );

      final result = await storage.setItemDueDate(
        'Test',
        original.id,
        DateTime(2026, 12, 9, 14, 30),
        hasTime: true,
      );

      expect(result, isA<StorageSuccess>());
      final updated = storage.getList('Test')!.items.single;
      expect(updated.dueDate, DateTime(2026, 12, 9, 14, 30));
      expect(updated.hasDueTime, isTrue);
      expect(updated.text, 'Milk');
      expect(updated.isCompleted, isTrue);
      expect(updated.completedAt, DateTime(2026, 12, 2));
      expect(updated.id, original.id);
    });

    test('a date without a time drops a time the item already had', () async {
      final item = TodoItem(
        text: 'Milk',
        dueDate: DateTime(2026, 12, 9, 14, 30),
        hasDueTime: true,
      );
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2026, 12, 10),
        hasTime: false,
      );

      final updated = storage.getList('Test')!.items.single;
      expect(updated.dueDate, DateTime(2026, 12, 10));
      expect(updated.hasDueTime, isFalse);
    });

    test('clearing the date clears the time flag too', () async {
      final item = TodoItem(
        text: 'Milk',
        dueDate: DateTime(2026, 12, 9, 14, 30),
        hasDueTime: true,
      );
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      await storage.setItemDueDate('Test', item.id, null, hasTime: false);

      final updated = storage.getList('Test')!.items.single;
      expect(updated.dueDate, isNull);
      expect(updated.hasDueTime, isFalse);
    });

    test('rejects a missing item without rewriting the list', () async {
      await storage.addList('Test');

      final result = await storage.setItemDueDate(
        'Test',
        'missing',
        DateTime(2026, 12, 9),
        hasTime: false,
      );

      expect(result, isA<StorageRejected>());
    });
  });

  group('setItemPriority', () {
    test('sets the priority and keeps every other field', () async {
      final original = TodoItem(
        text: 'Milk',
        isCompleted: true,
        completedAt: DateTime(2026, 12, 2),
        dueDate: DateTime(2026, 12, 9),
      );
      await mockBox.putList(
        ListModel(name: 'Test', order: 0, items: [original]),
      );

      final result = await storage.setItemPriority(
        'Test',
        original.id,
        ItemPriority.high,
      );

      expect(result, isA<StorageSuccess>());
      final updated = storage.getList('Test')!.items.single;
      expect(updated.priority, ItemPriority.high);
      expect(updated.text, 'Milk');
      expect(updated.isCompleted, isTrue);
      expect(updated.completedAt, DateTime(2026, 12, 2));
      expect(updated.dueDate, DateTime(2026, 12, 9));
      expect(updated.id, original.id);
    });

    test('setting none clears a priority the item already had', () async {
      final item = TodoItem(text: 'Milk', priorityIndex: 3);
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      await storage.setItemPriority('Test', item.id, ItemPriority.none);

      expect(storage.getList('Test')!.items.single.priority, ItemPriority.none);
    });

    test('rejects a missing item without rewriting the list', () async {
      await storage.addList('Test');

      final result = await storage.setItemPriority(
        'Test',
        'missing',
        ItemPriority.low,
      );

      expect(result, isA<StorageRejected>());
    });
  });

  group('setItemNote', () {
    test('sets the note and keeps every other field', () async {
      final original = TodoItem(
        text: 'Milk',
        isCompleted: true,
        completedAt: DateTime(2026, 12, 2),
        dueDate: DateTime(2026, 12, 9),
        priorityIndex: ItemPriority.high.index,
      );
      await mockBox.putList(
        ListModel(name: 'Test', order: 0, items: [original]),
      );

      final result = await storage.setItemNote(
        'Test',
        original.id,
        '  two\nlines  ',
      );

      expect(result, isA<StorageSuccess>());
      final updated = storage.getList('Test')!.items.single;
      expect(updated.note, 'two\nlines');
      expect(updated.text, 'Milk');
      expect(updated.isCompleted, isTrue);
      expect(updated.completedAt, DateTime(2026, 12, 2));
      expect(updated.dueDate, DateTime(2026, 12, 9));
      expect(updated.priority, ItemPriority.high);
      expect(updated.id, original.id);
    });

    test('an empty note clears the note the item already had', () async {
      final item = TodoItem(text: 'Milk', note: 'old');
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      await storage.setItemNote('Test', item.id, '');

      expect(storage.getList('Test')!.items.single.note, isEmpty);
    });

    test('rejects a note longer than the maximum', () async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      final result = await storage.setItemNote(
        'Test',
        item.id,
        'x' * (TodoItem.maxNoteLength + 1),
      );

      expect(result, isA<StorageRejected>());
      expect(storage.getList('Test')!.items.single.note, isEmpty);
    });

    test('rejects a missing item without rewriting the list', () async {
      await storage.addList('Test');

      final result = await storage.setItemNote('Test', 'missing', 'note');

      expect(result, isA<StorageRejected>());
    });
  });

  group('setItemTags', () {
    test('stores the canonical tags and keeps every other field', () async {
      final original = TodoItem(
        text: 'Milk',
        isCompleted: true,
        priorityIndex: ItemPriority.high.index,
        note: 'keep me',
      );
      await mockBox.putList(
        ListModel(name: 'Test', order: 0, items: [original]),
      );

      final result = await storage.setItemTags('Test', original.id, [
        ' Work ',
        'work',
        'Home   Depot',
      ]);

      expect(result, isA<StorageSuccess>());
      final updated = storage.getList('Test')!.items.single;
      expect(updated.tags, ['work', 'home depot']);
      expect(updated.text, 'Milk');
      expect(updated.isCompleted, isTrue);
      expect(updated.note, 'keep me');
      expect(updated.priority, ItemPriority.high);
    });

    test('an empty list clears the tags the item already had', () async {
      final item = TodoItem(text: 'Milk', tags: const ['work']);
      await mockBox.putList(ListModel(name: 'Test', order: 0, items: [item]));

      await storage.setItemTags('Test', item.id, const []);

      expect(storage.getList('Test')!.items.single.tags, isEmpty);
    });

    test('rejects a missing item without rewriting the list', () async {
      await storage.addList('Test');

      final result = await storage.setItemTags('Test', 'missing', ['work']);

      expect(result, isA<StorageRejected>());
    });
  });

  group('manual item order', () {
    test('new items are appended after the highest order', () async {
      await storage.addList('Test', items: ['A', 'B']);

      await storage.addItemToList('Test', 'C');

      final list = storage.getList('Test')!;
      expect(list.items.map((item) => item.text), ['A', 'B', 'C']);
      expect(list.items.map((item) => item.order), [0, 1, 2]);
    });

    test('a new item lands after a gap left by a delete', () async {
      await storage.addList('Test', items: ['A', 'B', 'C']);
      final removed = storage.getList('Test')!.items[2];
      await storage.deleteItemFromList('Test', removed.id);

      await storage.addItemToList('Test', 'D');

      final added = storage.getList('Test')!.items.last;
      expect(added.text, 'D');
      expect(added.order, greaterThan(1));
    });

    test(
      'reorderItems rewrites compact orders in the given sequence',
      () async {
        await storage.addList('Test', items: ['A', 'B', 'C']);
        final byText = {
          for (final item in storage.getList('Test')!.items) item.text: item.id,
        };

        final result = await storage.reorderItems('Test', [
          byText['C']!,
          byText['A']!,
          byText['B']!,
        ]);

        expect(result, isA<StorageSuccess>());
        final list = storage.getList('Test')!;
        expect(list.items.map((item) => item.text), ['C', 'A', 'B']);
        expect(list.items.map((item) => item.order), [0, 1, 2]);
      },
    );

    test('reorderItems rejects ids that are not the whole list', () async {
      await storage.addList('Test', items: ['A', 'B']);
      final ids = storage.getList('Test')!.items.map((item) => item.id);

      final short = await storage.reorderItems('Test', [ids.first]);
      final unknown = await storage.reorderItems('Test', [...ids, 'unknown']);
      final duplicate = await storage.reorderItems('Test', [
        ids.first,
        ids.first,
      ]);

      expect(short, isA<StorageRejected>());
      expect(unknown, isA<StorageRejected>());
      expect(duplicate, isA<StorageRejected>());
      expect(storage.getList('Test')!.items.map((item) => item.text), [
        'A',
        'B',
      ]);
    });

    test('a completion toggle keeps every manual order', () async {
      await storage.addList('Test', items: ['A', 'B', 'C']);
      final byText = {
        for (final item in storage.getList('Test')!.items) item.text: item.id,
      };
      await storage.reorderItems('Test', [
        byText['B']!,
        byText['A']!,
        byText['C']!,
      ]);

      await storage.toggleItemCompletion('Test', byText['A']!);
      await storage.toggleItemCompletion('Test', byText['A']!);

      final list = storage.getList('Test')!;
      expect(list.items.map((item) => item.text), ['B', 'A', 'C']);
      expect(list.items.map((item) => item.order), [0, 1, 2]);
    });
  });

  group('subtasks', () {
    test('addSubtask stores the child under its parent', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;

      final result = await storage.addSubtask('Test', parent.id, 'Kitchen');

      expect(result, isA<StorageSuccess>());
      final items = storage.getList('Test')!.items;
      expect(items.map((item) => item.text), ['Clean the flat', 'Kitchen']);
      expect(items.last.parentId, parent.id);
      expect(items.last.order, greaterThan(parent.order));
    });

    test(
      'addSubtask rejects a subtask as its parent, one level only',
      () async {
        await storage.addList('Test', items: ['Clean the flat']);
        final parent = storage.getList('Test')!.items.single;
        await storage.addSubtask('Test', parent.id, 'Kitchen');
        final child = storage.getList('Test')!.items.last;

        final result = await storage.addSubtask('Test', child.id, 'Wipe');

        expect(result, isA<StorageRejected>());
        expect(storage.getList('Test')!.items, hasLength(2));
      },
    );

    test('addSubtask rejects a missing parent and bad text', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;

      expect(
        await storage.addSubtask('Test', 'missing-id', 'Kitchen'),
        isA<StorageRejected>(),
      );
      expect(
        await storage.addSubtask('Test', parent.id, '   '),
        isA<StorageRejected>(),
      );
      expect(storage.getList('Test')!.items, hasLength(1));
    });

    test('deleting a parent deletes its children', () async {
      await storage.addList('Test', items: ['Clean the flat', 'Bins']);
      final parent = storage.getList('Test')!.items.first;
      await storage.addSubtask('Test', parent.id, 'Kitchen');
      await storage.addSubtask('Test', parent.id, 'Bathroom');

      final result = await storage.deleteItemFromList('Test', parent.id);

      expect(result, isA<StorageSuccess>());
      expect(storage.getList('Test')!.items.map((item) => item.text), ['Bins']);
    });

    test('deleting an archived parent keeps its live children', () async {
      await mockBox.putList(
        ListModel(
          name: 'Test',
          order: 0,
          items: [
            TodoItem(id: 'parent', text: 'Clean the flat', isArchived: true),
            TodoItem(
              id: 'child',
              text: 'Kitchen',
              parentId: 'parent',
              order: 1,
            ),
            TodoItem(
              id: 'gone',
              text: 'Bathroom',
              parentId: 'parent',
              order: 2,
              isArchived: true,
            ),
          ],
        ),
      );

      await storage.deleteItemFromList('Test', 'parent');

      final items = storage.getList('Test')!.items;
      expect(items.map((item) => item.text), ['Kitchen']);
      expect(items.single.parentId, 'parent');
    });

    test('deleting a child keeps its parent and siblings', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;
      await storage.addSubtask('Test', parent.id, 'Kitchen');
      await storage.addSubtask('Test', parent.id, 'Bathroom');
      final kitchen = storage
          .getList('Test')!
          .items
          .firstWhere((item) => item.text == 'Kitchen');

      await storage.deleteItemFromList('Test', kitchen.id);

      expect(storage.getList('Test')!.items.map((item) => item.text), [
        'Clean the flat',
        'Bathroom',
      ]);
    });

    test('setItemCompletion completes the children too on request', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;
      await storage.addSubtask('Test', parent.id, 'Kitchen');
      await storage.addSubtask('Test', parent.id, 'Bathroom');

      final result = await storage.setItemCompletion(
        'Test',
        parent.id,
        completed: true,
        includeChildren: true,
      );

      expect(result, isA<StorageSuccess>());
      final items = storage.getList('Test')!.items;
      expect(items.map((item) => item.isCompleted), [true, true, true]);
      expect(items.every((item) => item.completedAt != null), isTrue);
    });

    test('setItemCompletion leaves the children alone by default', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;
      await storage.addSubtask('Test', parent.id, 'Kitchen');

      await storage.setItemCompletion('Test', parent.id, completed: true);

      final items = storage.getList('Test')!.items;
      expect(items.first.isCompleted, isTrue);
      expect(items.last.isCompleted, isFalse);
      expect(items.last.completedAt, isNull);
    });

    test('un-completing a parent leaves the children completed', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;
      await storage.addSubtask('Test', parent.id, 'Kitchen');
      await storage.setItemCompletion(
        'Test',
        parent.id,
        completed: true,
        includeChildren: true,
      );

      await storage.setItemCompletion('Test', parent.id, completed: false);

      final items = storage.getList('Test')!.items;
      expect(items.first.isCompleted, isFalse);
      expect(items.first.completedAt, isNull);
      expect(items.last.isCompleted, isTrue);
      expect(items.last.completedAt, isNotNull);
    });
  });

  group('recurring items', () {
    test('setItemRecurrence stores the rule and clamps the interval', () async {
      await storage.addList('Test', items: ['Water the plants']);
      final item = storage.getList('Test')!.items.single;

      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.weekly,
        interval: 0,
      );

      final saved = storage.getList('Test')!.items.single;
      expect(saved.recurrence, RecurrenceFrequency.weekly);
      expect(saved.recurrenceInterval, 1);
      expect(saved.isRecurring, isTrue);
    });

    test('a subtask cannot take a repeat rule but its parent can', () async {
      await storage.addList('Test', items: ['Clean the flat']);
      final parent = storage.getList('Test')!.items.single;
      await storage.addSubtask('Test', parent.id, 'Kitchen');
      final child = storage.getList('Test')!.items.last;

      final rejected = await storage.setItemRecurrence(
        'Test',
        child.id,
        RecurrenceFrequency.daily,
      );

      expect(rejected, isA<StorageRejected>());
      expect(storage.getList('Test')!.items.last.isRecurring, isFalse);

      final accepted = await storage.setItemRecurrence(
        'Test',
        parent.id,
        RecurrenceFrequency.daily,
      );

      expect(accepted, isA<StorageSuccess>());
      expect(
        storage.getList('Test')!.items.first.recurrence,
        RecurrenceFrequency.daily,
      );
    });

    test('completing a recurring item adds its next occurrence', () async {
      await storage.addList('Test', items: ['Pay rent']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2030, 1, 31, 9),
        hasTime: true,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.monthly,
      );

      await storage.toggleItemCompletion('Test', item.id);

      final items = storage.getList('Test')!.items;
      expect(items, hasLength(2));
      final finished = items.firstWhere((entry) => entry.id == item.id);
      expect(finished.isCompleted, isTrue);
      // The rule moves to the open copy, so one completion cannot repeat twice.
      expect(finished.isRecurring, isFalse);
      final next = items.firstWhere((entry) => entry.id != item.id);
      expect(next.isCompleted, isFalse);
      expect(next.text, 'Pay rent');
      expect(next.dueDate, DateTime(2030, 2, 28, 9));
      expect(next.hasDueTime, isTrue);
      expect(next.recurrence, RecurrenceFrequency.monthly);
    });

    test(
      'completing an overdue repeat starts its successor on or after now',
      () async {
        await storage.addList('Test', items: ['Take the bins out']);
        final item = storage.getList('Test')!.items.single;
        await storage.setItemDueDate(
          'Test',
          item.id,
          DateTime(2020, 1, 1, 7),
          hasTime: true,
        );
        await storage.setItemRecurrence(
          'Test',
          item.id,
          RecurrenceFrequency.daily,
        );

        final before = DateTime.now();
        await storage.toggleItemCompletion('Test', item.id);

        final next = storage
            .getList('Test')!
            .items
            .firstWhere((entry) => entry.id != item.id);
        expect(next.isRecurring, isTrue);
        expect(next.dueDate!.isBefore(before), isFalse);
        expect(next.dueDate!.hour, 7);
        expect(next.dueDate!.minute, 0);
      },
    );

    test('completing a one-off item adds nothing', () async {
      await storage.addList('Test', items: ['Post the letter']);
      final item = storage.getList('Test')!.items.single;

      await storage.toggleItemCompletion('Test', item.id);

      expect(storage.getList('Test')!.items, hasLength(1));
    });

    test('reopening a completed recurring item does not add another', () async {
      await storage.addList('Test', items: ['Water the plants']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2026, 12, 9),
        hasTime: false,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.daily,
      );

      await storage.toggleItemCompletion('Test', item.id);
      await storage.toggleItemCompletion('Test', item.id);

      expect(storage.getList('Test')!.items, hasLength(2));
    });

    test('a date-only repeat due today is not rolled on its due day', () async {
      await storage.addList('Test', items: ['Pay rent']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2026, 12, 9),
        hasTime: false,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.daily,
      );

      await storage.rollOverdueRecurringItems(now: DateTime(2026, 12, 9, 10));

      final items = storage.getList('Test')!.items;
      expect(items, hasLength(1));
      expect(items.single.recurrence, RecurrenceFrequency.daily);
    });

    test('a completed item cannot take a repeat rule', () async {
      await storage.addList('Test', items: ['Water the plants']);
      final item = storage.getList('Test')!.items.single;
      await storage.toggleItemCompletion('Test', item.id);

      final result = await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.daily,
      );

      expect(result, isA<StorageRejected>());
      expect(storage.getList('Test')!.items.single.isRecurring, isFalse);
    });

    test('completing another item leaves a completed repeat alone', () async {
      await storage.addList('Test', items: ['Write report']);
      final open = storage.getList('Test')!.items.single;
      await storage.restoreItem(
        'Test',
        TodoItem(
          id: 'legacy',
          text: 'Old chore',
          isCompleted: true,
          recurrenceIndex: RecurrenceFrequency.daily.index,
        ),
        0,
      );

      await storage.toggleItemCompletion('Test', open.id);

      final items = storage.getList('Test')!.items;
      expect(items, hasLength(2));
      expect(items.any((item) => item.id == 'legacy'), isTrue);
      expect(
        items.where((item) => item.id != open.id && item.id != 'legacy'),
        isEmpty,
      );
    });

    test('a lapsed repeat is rolled forward and stays overdue once', () async {
      await storage.addList('Test', items: ['Take the bins out']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2026, 12, 1, 7),
        hasTime: true,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.weekly,
      );

      await storage.rollOverdueRecurringItems(now: DateTime(2026, 12, 9, 8));

      final items = storage.getList('Test')!.items;
      expect(items, hasLength(2));
      final lapsed = items.firstWhere((entry) => entry.id == item.id);
      expect(lapsed.dueDate, DateTime(2026, 12, 1, 7));
      expect(lapsed.isRecurring, isFalse);
      final next = items.firstWhere((entry) => entry.id != item.id);
      expect(next.isRecurring, isTrue);
      expect(next.dueDate, DateTime(2026, 12, 15, 7));

      // A second resume finds nothing left to roll.
      await storage.rollOverdueRecurringItems(now: DateTime(2026, 12, 9, 9));
      expect(storage.getList('Test')!.items, hasLength(2));
    });

    test('a repeat that is not yet due is left alone', () async {
      await storage.addList('Test', items: ['Water the plants']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2026, 12, 20),
        hasTime: false,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.weekly,
      );

      await storage.rollOverdueRecurringItems(now: DateTime(2026, 12, 9));

      expect(storage.getList('Test')!.items, hasLength(1));
    });

    test('a long-lapsed daily repeat lands on the day it is rolled', () async {
      await storage.addList('Test', items: ['Stretch']);
      final item = storage.getList('Test')!.items.single;
      await storage.setItemDueDate(
        'Test',
        item.id,
        DateTime(2020),
        hasTime: false,
      );
      await storage.setItemRecurrence(
        'Test',
        item.id,
        RecurrenceFrequency.daily,
      );

      await storage.rollOverdueRecurringItems(now: DateTime(2026, 12, 9, 12));

      final next = storage
          .getList('Test')!
          .items
          .firstWhere((entry) => entry.id != item.id);
      expect(next.dueDate, DateTime(2026, 12, 9));
    });
  });
}
