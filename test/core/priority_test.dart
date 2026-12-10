import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/priority.dart';
import 'package:pandoo/models/list_model.dart';

void main() {
  group('sortedByPriority', () {
    test('puts the highest priority first and none last', () {
      final items = [
        TodoItem(text: 'none'),
        TodoItem(text: 'low', priorityIndex: 1),
        TodoItem(text: 'high', priorityIndex: 3),
        TodoItem(text: 'medium', priorityIndex: 2),
      ];

      expect(sortedByPriority(items).map((item) => item.text), [
        'high',
        'medium',
        'low',
        'none',
      ]);
    });

    test('keeps the incoming order for equal priorities', () {
      final items = [
        TodoItem(text: 'first', priorityIndex: 3),
        TodoItem(text: 'second'),
        TodoItem(text: 'third', priorityIndex: 3),
        TodoItem(text: 'fourth'),
      ];

      expect(sortedByPriority(items).map((item) => item.text), [
        'first',
        'third',
        'second',
        'fourth',
      ]);
    });

    test('leaves the input list untouched', () {
      final items = [
        TodoItem(text: 'none'),
        TodoItem(text: 'high', priorityIndex: 3),
      ];

      sortedByPriority(items);

      expect(items.map((item) => item.text), ['none', 'high']);
    });

    test('an out-of-range index sorts as the priority it renders as', () {
      final items = [
        TodoItem(text: 'over', priorityIndex: 9),
        TodoItem(text: 'high', priorityIndex: 3),
        TodoItem(text: 'medium', priorityIndex: 2),
      ];

      expect(sortedByPriority(items).map((item) => item.text), [
        'over',
        'high',
        'medium',
      ]);
    });
  });
}
