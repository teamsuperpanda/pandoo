import 'package:pandoo/models/list_model.dart';

/// Manual item order: ascending [TodoItem.order], ties keeping the incoming
/// order, so records that all decode as 0 keep their insertion order.
///
/// `List.sort` is not stable, so the incoming index decides ties explicitly.
List<TodoItem> sortedByOrder(Iterable<TodoItem> items) {
  final indexed = items.indexed.toList()
    ..sort((a, b) {
      final byOrder = a.$2.order.compareTo(b.$2.order);
      return byOrder != 0 ? byOrder : a.$1.compareTo(b.$1);
    });
  return [for (final entry in indexed) entry.$2];
}

/// Returns copies of [items] with contiguous `order` values from 0, in the
/// sequence given.
List<TodoItem> normalizedOrder(Iterable<TodoItem> items) {
  var order = 0;
  return [for (final item in items) item.copyWith(order: order++)];
}
