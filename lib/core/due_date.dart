import 'package:pandoo/models/list_model.dart';

/// Where a due date sits relative to today, for styling.
enum DueDateStatus { overdue, today, upcoming }

/// Compares by local calendar day, so a date stored as a UTC instant still
/// lands on the day the user picked.
DueDateStatus dueDateStatus(DateTime dueDate, DateTime now) {
  final due = dueDate.toLocal();
  final today = now.toLocal();
  final dueDay = DateTime(due.year, due.month, due.day);
  final todayDay = DateTime(today.year, today.month, today.day);
  if (dueDay.isAtSameMomentAs(todayDay)) return DueDateStatus.today;
  return dueDay.isBefore(todayDay)
      ? DueDateStatus.overdue
      : DueDateStatus.upcoming;
}

/// Due-dated items first, earliest first; undated items after them in the order
/// they came in.
List<TodoItem> sortedByDueDate(Iterable<TodoItem> items) {
  final dated = items.where((item) => item.dueDate != null).toList()
    ..sort((a, b) => a.dueDate!.compareTo(b.dueDate!));
  return [
    ...dated,
    for (final item in items)
      if (item.dueDate == null) item,
  ];
}
