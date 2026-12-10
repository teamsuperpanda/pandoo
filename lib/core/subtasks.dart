import 'package:pandoo/core/item_order.dart';
import 'package:pandoo/models/list_model.dart';

/// Children of [parentId] in manual order.
///
/// A subtask cannot hold a subtask, so one level is the whole tree.
List<TodoItem> childrenOf(List<TodoItem> items, String parentId) {
  return sortedByOrder([
    for (final item in items)
      if (item.parentId == parentId) item,
  ]);
}

/// How many children of [parentId] are complete, out of how many it has.
///
/// Archived children are skipped: they left the list, so they cannot be done.
({int completed, int total}) subtaskProgress(
  List<TodoItem> items,
  String parentId,
) {
  var completed = 0;
  var total = 0;
  for (final item in items) {
    if (item.parentId != parentId || item.isArchived) continue;
    total++;
    if (item.isCompleted) completed++;
  }
  return (completed: completed, total: total);
}

/// Every item grouped as a parent followed by its children, in manual order.
///
/// An item whose parent id is missing from [items] starts its own block, so a
/// stale link never hides a row. A link that loops back to itself starts a block
/// too, so a corrupted cycle cannot make its items vanish.
List<List<String>> itemBlocks(List<TodoItem> items) {
  final ordered = sortedByOrder(items);
  final ids = {for (final item in ordered) item.id};
  final byId = {for (final item in ordered) item.id: item};
  bool loopsBack(TodoItem item) {
    final seen = <String>{item.id};
    var parentId = item.parentId;
    while (parentId != null && ids.contains(parentId)) {
      if (!seen.add(parentId)) return true;
      parentId = byId[parentId]?.parentId;
    }
    return false;
  }

  final children = <String, List<String>>{};
  final roots = <String>[];
  for (final item in ordered) {
    final parentId = item.parentId;
    if (parentId != null &&
        parentId != item.id &&
        ids.contains(parentId) &&
        !loopsBack(item)) {
      children.putIfAbsent(parentId, () => []).add(item.id);
    } else {
      roots.add(item.id);
    }
  }
  return [
    for (final root in roots) [root, ...?children[root]],
  ];
}

/// Flat id order after moving the block holding [draggedId] next to the block
/// holding [targetId], so a parent travels with its children.
///
/// Returns the current order unchanged when either id is unknown or both sit in
/// the same block: a child never leaves its parent.
List<String> movedBlockOrder(
  List<TodoItem> storedOrder, {
  required String draggedId,
  required String targetId,
  required bool after,
}) {
  final blocks = itemBlocks(storedOrder);
  final from = blocks.indexWhere((block) => block.contains(draggedId));
  final to = blocks.indexWhere((block) => block.contains(targetId));
  if (from < 0 || to < 0 || from == to) {
    return [for (final block in blocks) ...block];
  }
  final moved = blocks.removeAt(from);
  final target = blocks.indexWhere((block) => block.contains(targetId));
  blocks.insert(after ? target + 1 : target, moved);
  return [for (final block in blocks) ...block];
}
