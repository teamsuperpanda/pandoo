import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/models/list_model.dart';

class _MockBinaryReader extends Mock implements BinaryReader {
  @override
  int readByte() =>
      super.noSuchMethod(Invocation.method(#readByte, []), returnValue: 0)
          as int;
}

void main() {
  test('TodoItemAdapter reads a record saved before the archive fields', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([3, 0, 1, 2]);
    when(reader.read()).thenReturnInOrder(['Legacy item', true, 'legacy-id']);

    final item = TodoItemAdapter().read(reader);

    expect(item.text, 'Legacy item');
    expect(item.isCompleted, isTrue);
    expect(item.id, 'legacy-id');
    expect(item.completedAt, isNull);
    expect(item.isArchived, isFalse);
    expect(item.dueDate, isNull);
    expect(item.hasDueTime, isFalse);
    expect(item.priority, ItemPriority.none);
  });

  test('TodoItemAdapter reads a record saved before the priority field', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([4, 0, 1, 2, 4]);
    when(
      reader.read(),
    ).thenReturnInOrder(['Legacy item', false, 'legacy-id', true]);

    final item = TodoItemAdapter().read(reader);

    expect(item.isArchived, isTrue);
    expect(item.priority, ItemPriority.none);
    expect(item.note, isEmpty);
  });

  test('TodoItemAdapter reads a record saved before the note field', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([5, 0, 1, 2, 4, 7]);
    when(
      reader.read(),
    ).thenReturnInOrder(['Legacy item', false, 'legacy-id', true, 2]);

    final item = TodoItemAdapter().read(reader);

    expect(item.text, 'Legacy item');
    expect(item.isArchived, isTrue);
    expect(item.priority, ItemPriority.medium);
    expect(item.note, isEmpty);
  });

  test('TodoItemAdapter reads a record saved before the order field', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([6, 0, 1, 2, 4, 7, 8]);
    when(
      reader.read(),
    ).thenReturnInOrder(['Legacy item', false, 'legacy-id', false, 2, 'note']);

    final item = TodoItemAdapter().read(reader);

    expect(item.note, 'note');
    expect(item.priority, ItemPriority.medium);
    expect(item.order, 0);
  });

  test('TodoItemAdapter reads a record saved before the tags field', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([7, 0, 1, 2, 4, 7, 8, 9]);
    when(reader.read()).thenReturnInOrder([
      'Untagged item',
      false,
      'untagged-id',
      false,
      2,
      'note',
      4,
    ]);

    final item = TodoItemAdapter().read(reader);

    expect(item.tags, isEmpty);
  });

  test('TodoItemAdapter reads and writes the stored tags', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([4, 0, 1, 2, 10]);
    when(reader.read()).thenReturnInOrder([
      'Tagged item',
      false,
      'tagged-id',
      ['work', 'urgent'],
    ]);

    final item = TodoItemAdapter().read(reader);

    expect(item.tags, ['work', 'urgent']);
    expect(item.note, isEmpty);
    expect(item.order, 0);
  });

  test('TodoItemAdapter reads the stored order', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([7, 0, 1, 2, 4, 7, 8, 9]);
    when(reader.read()).thenReturnInOrder([
      'Ordered item',
      false,
      'ordered-id',
      false,
      2,
      'note',
      4,
    ]);

    final item = TodoItemAdapter().read(reader);

    expect(item.order, 4);
    expect(item.note, 'note');
  });

  test('TodoItemAdapter reads a record saved before repeats existed', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([9, 0, 1, 2, 4, 7, 8, 9, 10, 11]);
    when(reader.read()).thenReturnInOrder([
      'Older item',
      false,
      'older-id',
      false,
      2,
      'note',
      4,
      <String>['work'],
      null,
    ]);

    final item = TodoItemAdapter().read(reader);

    expect(item.recurrence, RecurrenceFrequency.none);
    expect(item.recurrenceInterval, 1);
    expect(item.isRecurring, isFalse);
  });

  test('TodoItemAdapter reads and writes the stored repeat rule', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([5, 0, 1, 2, 12, 13]);
    when(reader.read()).thenReturnInOrder([
      'Rent',
      false,
      'rent-id',
      RecurrenceFrequency.monthly.index,
      3,
    ]);

    final item = TodoItemAdapter().read(reader);

    expect(item.recurrence, RecurrenceFrequency.monthly);
    expect(item.recurrenceInterval, 3);
    expect(item.isRecurring, isTrue);
  });

  test('ListModelAdapter reads a record saved before icons and colours', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([5, 0, 1, 2, 3, 4]);
    when(
      reader.read(),
    ).thenReturnInOrder(['Older list', <TodoItem>[], 0, false, 'list_older']);

    final list = ListModelAdapter().read(reader);

    expect(list.name, 'Older list');
    expect(list.icon, isNull);
    expect(list.color, isNull);
    expect(list.hasStyle, isFalse);
  });

  test('ListModelAdapter reads the stored icon and colour', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([7, 0, 1, 2, 3, 4, 5, 6]);
    when(reader.read()).thenReturnInOrder([
      'Styled list',
      <TodoItem>[],
      0,
      false,
      'list_styled',
      'star',
      0xFF2196F3,
    ]);

    final list = ListModelAdapter().read(reader);

    expect(list.icon, 'star');
    expect(list.color, 0xFF2196F3);
    expect(list.hasStyle, isTrue);
  });

  group('ListModel', () {
    test('creates list model with required parameters', () {
      final list = ListModel(name: 'Test List', order: 0);

      expect(list.name, equals('Test List'));
      expect(list.order, equals(0));
      expect(list.items, isEmpty);
      expect(list.pinned, isFalse);
      expect(list.id, startsWith('list_'));
    });

    test('generates a distinct id per list', () {
      final first = ListModel(name: 'A', order: 0);
      final second = ListModel(name: 'A', order: 1);

      expect(first.id, isNot(second.id));
    });

    test('creates list model with all parameters', () {
      final items = [
        TodoItem(text: 'Item 1'),
        TodoItem(text: 'Item 2', isCompleted: true),
      ];

      final list = ListModel(
        name: 'Test List',
        order: 5,
        items: items,
        pinned: true,
      );

      expect(list.name, equals('Test List'));
      expect(list.order, equals(5));
      expect(list.items, equals(items));
      expect(list.pinned, isTrue);
    });

    test('copyWith sets an icon and a colour', () {
      final list = ListModel(name: 'Plain', order: 0);

      final styled = list.copyWith(icon: 'work', color: 0xFF9C27B0);

      expect(styled.icon, 'work');
      expect(styled.color, 0xFF9C27B0);
      expect(styled.hasStyle, isTrue);
      expect(list.hasStyle, isFalse);
    });

    test('copyWith keeps the style when the arguments are omitted', () {
      final list = ListModel(
        name: 'Styled',
        order: 0,
        icon: 'star',
        color: 0xFF2196F3,
      );

      final renamed = list.copyWith(name: 'Renamed');

      expect(renamed.icon, 'star');
      expect(renamed.color, 0xFF2196F3);
    });

    test('copyWith clears the icon and the colour on request', () {
      final list = ListModel(
        name: 'Styled',
        order: 0,
        icon: 'star',
        color: 0xFF2196F3,
      );

      final cleared = list.copyWith(clearIcon: true, clearColor: true);

      expect(cleared.icon, isNull);
      expect(cleared.color, isNull);
      expect(cleared.hasStyle, isFalse);
    });
  });

  group('TodoItem', () {
    test('creates todo item with required text', () {
      final item = TodoItem(text: 'Test item');

      expect(item.text, equals('Test item'));
      expect(item.isCompleted, isFalse);
      expect(item.id, isNotEmpty);
    });

    test('creates todo item with all parameters', () {
      final item = TodoItem(
        text: 'Test item',
        isCompleted: true,
        id: 'test-id',
      );

      expect(item.text, equals('Test item'));
      expect(item.isCompleted, isTrue);
      expect(item.id, equals('test-id'));
    });

    test('generates unique IDs for different items', () {
      final item1 = TodoItem(text: 'Item 1');
      final item2 = TodoItem(text: 'Item 2');

      expect(item1.id, isNot(equals(item2.id)));
    });

    test('uses provided ID when specified', () {
      final item = TodoItem(text: 'Test', id: 'custom-id');
      expect(item.id, equals('custom-id'));
    });

    test('generates unique IDs', () {
      final item1 = TodoItem(text: 'First');
      final item2 = TodoItem(text: 'Second');
      expect(item1.id, startsWith('item_'));
      expect(item2.id, startsWith('item_'));
      expect(item1.id, isNot(equals(item2.id)));
    });

    test('copyWith creates a copy with updated text', () {
      final item = TodoItem(text: 'Original');
      final copy = item.copyWith(text: 'Updated');
      expect(copy.text, equals('Updated'));
      expect(copy.id, equals(item.id));
      expect(copy.isCompleted, equals(item.isCompleted));
    });

    test('copyWith creates a copy with updated isCompleted', () {
      final item = TodoItem(text: 'Test');
      final copy = item.copyWith(isCompleted: true);
      expect(copy.isCompleted, isTrue);
      expect(copy.text, equals('Test'));
      expect(copy.id, equals(item.id));
    });

    test('copyWith sets, keeps and clears completedAt', () {
      final item = TodoItem(text: 'Test');
      final completed = item.copyWith(
        isCompleted: true,
        completedAt: DateTime(2026, 12, 2),
      );
      expect(completed.completedAt, DateTime(2026, 12, 2));

      final reopened = completed.copyWith(
        isCompleted: false,
        clearCompletedAt: true,
      );
      expect(reopened.completedAt, isNull);
      expect(
        completed.copyWith(text: 'Renamed').completedAt,
        DateTime(2026, 12, 2),
      );
    });

    test('copyWith flips isArchived', () {
      final item = TodoItem(text: 'Test');
      expect(item.isArchived, isFalse);
      expect(item.copyWith(isArchived: true).isArchived, isTrue);
    });

    test('starts undated and copyWith sets, keeps and clears the due date', () {
      final item = TodoItem(text: 'Test');
      expect(item.dueDate, isNull);
      expect(item.hasDueTime, isFalse);

      final scheduled = item.copyWith(
        dueDate: DateTime(2026, 12, 9, 14, 30),
        hasDueTime: true,
      );
      expect(scheduled.dueDate, DateTime(2026, 12, 9, 14, 30));
      expect(scheduled.hasDueTime, isTrue);
      expect(scheduled.copyWith(text: 'Renamed').dueDate, scheduled.dueDate);

      final cleared = scheduled.copyWith(clearDueDate: true, hasDueTime: false);
      expect(cleared.dueDate, isNull);
      expect(cleared.hasDueTime, isFalse);
    });

    test('a due date takes part in equality', () {
      final dated = TodoItem(
        text: 'Test',
        id: 'same',
        dueDate: DateTime(2026, 12, 9),
      );
      final undated = TodoItem(text: 'Test', id: 'same');

      expect(dated, isNot(equals(undated)));
    });

    test('starts at none and copyWith sets, keeps and clears the priority', () {
      final item = TodoItem(text: 'Test');
      expect(item.priority, ItemPriority.none);

      final urgent = item.copyWith(priority: ItemPriority.high);
      expect(urgent.priority, ItemPriority.high);
      expect(urgent.copyWith(text: 'Renamed').priority, ItemPriority.high);

      expect(
        urgent.copyWith(priority: ItemPriority.none).priority,
        ItemPriority.none,
      );
    });

    test('starts with no note and copyWith sets, keeps and clears it', () {
      final item = TodoItem(text: 'Test');
      expect(item.note, isEmpty);

      final noted = item.copyWith(note: 'two\nlines');
      expect(noted.note, 'two\nlines');
      expect(noted.copyWith(text: 'Renamed').note, 'two\nlines');

      expect(noted.copyWith(note: '').note, isEmpty);
    });

    test('a note takes part in equality and hashCode', () {
      final noted = TodoItem(text: 'Test', id: 'same', note: 'milk');
      final plain = TodoItem(text: 'Test', id: 'same');

      expect(noted, isNot(equals(plain)));
      expect(noted.copyWith().hashCode, noted.hashCode);
    });

    test('a priority takes part in equality and hashCode', () {
      final high = TodoItem(text: 'Test', id: 'same', priorityIndex: 3);
      final none = TodoItem(text: 'Test', id: 'same');

      expect(high, isNot(equals(none)));
      expect(high.copyWith().hashCode, high.hashCode);
    });

    test('starts at order 0 and copyWith keeps or replaces it', () {
      final item = TodoItem(text: 'Test');
      expect(item.order, 0);

      final moved = item.copyWith(order: 3);
      expect(moved.order, 3);
      expect(moved.copyWith(text: 'Renamed').order, 3);
    });

    test('an order takes part in equality and hashCode', () {
      final second = TodoItem(text: 'Test', id: 'same', order: 1);
      final first = TodoItem(text: 'Test', id: 'same');

      expect(second, isNot(equals(first)));
      expect(second.copyWith().hashCode, second.hashCode);
    });

    test(
      'copyWith with no arguments returns equivalent but different object',
      () {
        final item = TodoItem(text: 'Test', isCompleted: true);
        final copy = item.copyWith();
        expect(copy.text, equals(item.text));
        expect(copy.isCompleted, equals(item.isCompleted));
        expect(copy.id, equals(item.id));
      },
    );

    test('== and hashCode work correctly', () {
      final item1 = TodoItem(text: 'Test', id: 'same-id');
      final item2 = TodoItem(text: 'Test', id: 'same-id');
      final item3 = TodoItem(text: 'Different', id: 'other-id');

      expect(item1, equals(item2));
      expect(item1.hashCode, equals(item2.hashCode));
      expect(item1, isNot(equals(item3)));
    });

    test('edge cases: empty name', () {
      final item = TodoItem(text: '');
      expect(item.text, isEmpty);
      expect(item.isCompleted, isFalse);
    });

    test('edge cases: long text', () {
      final longText = 'a' * 1000;
      final item = TodoItem(text: longText);
      expect(item.text.length, equals(1000));
    });

    test('edge cases: special characters', () {
      final item = TodoItem(text: r'Hello\nWorld\t!@#$%^&*()_+');
      expect(item.text, contains(r'\n'));
      expect(item.text, contains(r'\t'));
      expect(item.text, contains(r'!@#$%^&*()_+'));
    });
  });

  group('ListModel copyWith', () {
    test('copyWith creates a copy with updated name', () {
      final list = ListModel(name: 'Original', order: 1, pinned: true);
      final copy = list.copyWith(name: 'Renamed');
      expect(copy.name, equals('Renamed'));
      expect(copy.order, equals(1));
      expect(copy.pinned, isTrue);
      expect(copy.items, isEmpty);
    });

    test('copyWith keeps the id', () {
      final list = ListModel(name: 'Original', order: 0);
      final copy = list.copyWith(name: 'Renamed');
      expect(copy.id, list.id);
    });

    test('copyWith creates a copy with updated items', () {
      final list = ListModel(name: 'Test', order: 0);
      final items = [TodoItem(text: 'New item')];
      final copy = list.copyWith(items: items);
      expect(copy.items, equals(items));
      expect(copy.name, equals('Test'));
    });

    test('copyWith creates a copy with updated order', () {
      final list = ListModel(name: 'Test', order: 0);
      final copy = list.copyWith(order: 5);
      expect(copy.order, equals(5));
    });

    test('copyWith creates a copy with updated pinned', () {
      final list = ListModel(name: 'Test', order: 0);
      final copy = list.copyWith(pinned: true);
      expect(copy.pinned, isTrue);
    });

    test('copyWith with no arguments returns equivalent object', () {
      final items = [TodoItem(text: 'Item')];
      final list = ListModel(
        name: 'Test',
        order: 1,
        items: items,
        pinned: true,
      );
      final copy = list.copyWith();
      expect(copy.name, equals(list.name));
      expect(copy.order, equals(list.order));
      expect(copy.items, equals(list.items));
      expect(copy.pinned, equals(list.pinned));
    });
  });

  test('generates unique ids for many rapid additions', () {
    final ids = <String>{};
    for (var i = 0; i < 5000; i++) {
      ids.add(TodoItem(text: 'item $i').id);
    }
    expect(ids, hasLength(5000));
  });

  test('copyWith keeps the tags unless a new list is given', () {
    final item = TodoItem(text: 'tagged', tags: const ['work']);
    expect(item.copyWith(text: 'changed').tags, ['work']);
    expect(item.copyWith(tags: const []).tags, isEmpty);
  });

  test('equality and hashCode include the tags', () {
    final tagged = TodoItem(text: 'tagged', id: 'x', tags: const ['work']);
    final same = TodoItem(text: 'tagged', id: 'x', tags: const ['work']);
    final untagged = TodoItem(text: 'tagged', id: 'x');
    expect(tagged, same);
    expect(tagged.hashCode, same.hashCode);
    expect(tagged, isNot(untagged));
  });

  test('accepts and preserves an existing legacy id', () {
    final item = TodoItem(text: 'legacy', id: 'item_1700000000000000');
    expect(item.id, 'item_1700000000000000');
    expect(item.copyWith(text: 'changed').id, 'item_1700000000000000');
  });

  test('TodoItemAdapter reads a record saved before the subtask field', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([2, 0, 1]);
    when(reader.read()).thenReturnInOrder(['Parent item', false]);

    final item = TodoItemAdapter().read(reader);

    expect(item.parentId, isNull);
    expect(item.isSubtask, isFalse);
  });

  test('TodoItemAdapter reads a stored parent id', () {
    final reader = _MockBinaryReader();
    when(reader.readByte()).thenReturnInOrder([3, 0, 1, 11]);
    when(reader.read()).thenReturnInOrder(['Child item', false, 'parent-id']);

    final item = TodoItemAdapter().read(reader);

    expect(item.parentId, 'parent-id');
    expect(item.isSubtask, isTrue);
  });

  test('copyWith keeps the parent id and clears it on request', () {
    final child = TodoItem(text: 'Child', parentId: 'parent-id');

    expect(child.copyWith(text: 'Renamed').parentId, 'parent-id');
    expect(child.copyWith(clearParentId: true).parentId, isNull);
  });

  test('a parent id takes part in equality and hashCode', () {
    final child = TodoItem(text: 'Item', id: 'same', parentId: 'parent-id');
    final root = TodoItem(text: 'Item', id: 'same');

    expect(child, isNot(equals(root)));
    expect(child.copyWith().hashCode, child.hashCode);
  });

  test('round-trips a subtask through a real Hive box', () async {
    final hiveDir = Directory.systemTemp.createTempSync('pandoo_subtask_');
    addTearDown(() async {
      await Hive.close();
      hiveDir.deleteSync(recursive: true);
    });
    Hive.init(hiveDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(ListModelAdapter());
    }
    if (!Hive.isAdapterRegistered(1)) {
      Hive.registerAdapter(TodoItemAdapter());
    }

    final box = await Hive.openBox<ListModel>('lists');
    final list = ListModel(
      id: 'list_chores',
      name: 'Chores',
      order: 0,
      items: [
        TodoItem(id: 'parent', text: 'Clean the flat'),
        TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent'),
      ],
    );
    await box.put(list.id, list);
    await box.close();

    final read = (await Hive.openBox<ListModel>('lists')).get(list.id)!;

    expect(read.items[0].parentId, isNull);
    expect(read.items[1].parentId, 'parent');
  });

  test('an out-of-range repeat index falls back to none', () {
    expect(
      TodoItem(
        text: 'Older',
        recurrenceIndex: RecurrenceFrequency.values.length,
      ).recurrence,
      RecurrenceFrequency.none,
    );
    expect(
      TodoItem(text: 'Older', recurrenceIndex: -1).recurrence,
      RecurrenceFrequency.none,
    );
  });
}
