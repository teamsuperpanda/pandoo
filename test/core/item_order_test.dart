import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/item_order.dart';
import 'package:pandoo/models/list_model.dart';

void main() {
  group('sortedByOrder', () {
    test('orders items by their manual order', () {
      final items = [
        TodoItem(text: 'third', order: 2),
        TodoItem(text: 'first'),
        TodoItem(text: 'second', order: 1),
      ];

      expect(sortedByOrder(items).map((item) => item.text), [
        'first',
        'second',
        'third',
      ]);
    });

    test('keeps the incoming sequence for equal orders', () {
      final items = [
        TodoItem(text: 'a'),
        TodoItem(text: 'b'),
        TodoItem(text: 'c'),
      ];

      expect(sortedByOrder(items).map((item) => item.text), ['a', 'b', 'c']);
      expect(sortedByOrder(items.reversed).map((item) => item.text), [
        'c',
        'b',
        'a',
      ]);
    });
  });

  test('normalizedOrder numbers the sequence from 0', () {
    final normalized = normalizedOrder([
      TodoItem(text: 'a', order: 7),
      TodoItem(text: 'b', order: 2),
      TodoItem(text: 'c', order: 2),
    ]);

    expect(normalized.map((item) => item.text), ['a', 'b', 'c']);
    expect(normalized.map((item) => item.order), [0, 1, 2]);
  });
}
