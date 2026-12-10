import 'package:pandoo/models/list_model.dart';

/// Highest priority first and [ItemPriority.none] last; equal priorities keep
/// the order they came in.
///
/// `List.sort` is not stable, so the incoming index decides ties explicitly.
List<TodoItem> sortedByPriority(Iterable<TodoItem> items) {
  final indexed = items.indexed.toList()
    ..sort((a, b) {
      final byPriority = b.$2.priorityIndex.compareTo(a.$2.priorityIndex);
      return byPriority != 0 ? byPriority : a.$1.compareTo(b.$1);
    });
  return [for (final entry in indexed) entry.$2];
}
