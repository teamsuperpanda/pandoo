import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/subtasks.dart';
import 'package:pandoo/models/list_model.dart';

TodoItem _item(
  String id, {
  String? parentId,
  int order = 0,
  bool completed = false,
  bool archived = false,
}) {
  return TodoItem(
    id: id,
    text: id,
    parentId: parentId,
    order: order,
    isCompleted: completed,
    isArchived: archived,
  );
}

void main() {
  group('childrenOf', () {
    test('returns only the children of a parent, in manual order', () {
      final items = [
        _item('parent'),
        _item('second', parentId: 'parent', order: 2),
        _item('other'),
        _item('first', parentId: 'parent', order: 1),
      ];

      expect(childrenOf(items, 'parent').map((item) => item.id), [
        'first',
        'second',
      ]);
    });

    test('is empty for an item without children', () {
      expect(childrenOf([_item('parent'), _item('other')], 'parent'), isEmpty);
    });
  });

  group('subtaskProgress', () {
    test('counts completed children against the total', () {
      final items = [
        _item('parent'),
        _item('a', parentId: 'parent', completed: true),
        _item('b', parentId: 'parent'),
        _item('c', parentId: 'parent', completed: true),
        _item('grandchild', parentId: 'a'),
      ];

      expect(subtaskProgress(items, 'parent'), (completed: 2, total: 3));
    });

    test('skips archived children, because they left the list', () {
      final items = [
        _item('parent'),
        _item('a', parentId: 'parent', completed: true),
        _item('b', parentId: 'parent', archived: true),
      ];

      expect(subtaskProgress(items, 'parent'), (completed: 1, total: 1));
    });

    test('is zero for an item without children', () {
      expect(subtaskProgress([_item('parent')], 'parent'), (
        completed: 0,
        total: 0,
      ));
    });
  });

  group('itemBlocks', () {
    test('groups each parent with its children', () {
      final items = [
        _item('milk'),
        _item('bread', order: 1),
        _item('sourdough', parentId: 'bread', order: 2),
        _item('eggs', parentId: 'bread', order: 3),
      ];

      expect(itemBlocks(items), [
        ['milk'],
        ['bread', 'sourdough', 'eggs'],
      ]);
    });

    test('treats a child whose parent is missing as its own block', () {
      final items = [
        _item('orphan', parentId: 'gone'),
        _item('milk', order: 1),
      ];

      expect(itemBlocks(items), [
        ['orphan'],
        ['milk'],
      ]);
    });

    test(
      'treats a looping parent link as its own block, so nothing vanishes',
      () {
        final items = [
          _item('a', parentId: 'b'),
          _item('b', parentId: 'a', order: 1),
        ];

        expect(itemBlocks(items), [
          ['a'],
          ['b'],
        ]);
      },
    );
  });

  group('movedBlockOrder', () {
    final items = [
      _item('milk'),
      _item('bread', order: 1),
      _item('sourdough', parentId: 'bread', order: 2),
      _item('eggs', order: 3),
    ];

    test('moves a parent together with its children', () {
      expect(
        movedBlockOrder(
          items,
          draggedId: 'bread',
          targetId: 'eggs',
          after: true,
        ),
        ['milk', 'eggs', 'bread', 'sourdough'],
      );
    });

    test('inserts before the target when asked', () {
      expect(
        movedBlockOrder(
          items,
          draggedId: 'eggs',
          targetId: 'bread',
          after: false,
        ),
        ['milk', 'eggs', 'bread', 'sourdough'],
      );
    });

    test('keeps the order for an unknown id or the same block', () {
      expect(
        movedBlockOrder(
          items,
          draggedId: 'missing',
          targetId: 'eggs',
          after: true,
        ),
        ['milk', 'bread', 'sourdough', 'eggs'],
      );
      expect(
        movedBlockOrder(
          items,
          draggedId: 'sourdough',
          targetId: 'bread',
          after: true,
        ),
        ['milk', 'bread', 'sourdough', 'eggs'],
      );
    });
  });
}
