/// Where a due date sits relative to today, for styling.
enum DueDateStatus { overdue, today, upcoming }

/// Compares by local calendar day, so a date stored as a date-only value still
/// lands on the day the user picked.
///
/// A timed item is overdue once its time has passed, so 09:00 today reads as
/// overdue at 20:00; the calendar-day rule only decides at midnight.
DueDateStatus dueDateStatus(
  DateTime dueDate,
  DateTime now, {
  bool hasTime = false,
}) {
  if (hasTime && dueDate.toLocal().isBefore(now)) return DueDateStatus.overdue;
  final due = dueDate.toLocal();
  final today = now.toLocal();
  final dueDay = DateTime(due.year, due.month, due.day);
  final todayDay = DateTime(today.year, today.month, today.day);
  if (dueDay.isAtSameMomentAs(todayDay)) return DueDateStatus.today;
  return dueDay.isBefore(todayDay)
      ? DueDateStatus.overdue
      : DueDateStatus.upcoming;
}

/// The stored text for [dueDate], shared by the JSON backup.
///
/// A date-only due date is written as its local calendar date (`2026-12-09`),
/// so `DateTime.parse` reads it back on the same day in any timezone. A timed
/// one is a full UTC instant, because the time matters.
String? serializeDueDate(DateTime? dueDate, {required bool hasTime}) {
  if (dueDate == null) return null;
  if (hasTime) return dueDate.toUtc().toIso8601String();
  final local = dueDate.toLocal();
  return '${local.year.toString().padLeft(4, '0')}-'
      '${local.month.toString().padLeft(2, '0')}-'
      '${local.day.toString().padLeft(2, '0')}';
}
