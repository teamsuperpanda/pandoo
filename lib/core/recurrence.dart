// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:pandoo/models/list_model.dart';

/// Largest repeat interval the app stores, so a typed-in number cannot overflow
/// the calendar arithmetic.
const int maxRecurrenceInterval = 999;

/// The first occurrence after [due] for [frequency] repeated every [interval].
///
/// The result is built from [due]'s local calendar fields, so the wall-clock
/// time survives a DST change (09:00 stays 09:00 and the UTC instant moves by
/// the hour the zone shifted) and the day is clamped to the target month's last
/// day, so 31 January plus one month is 28 or 29 February.
///
/// Null for [RecurrenceFrequency.none]; [interval] below 1 counts as 1.
DateTime? nextOccurrence(
  DateTime due,
  RecurrenceFrequency frequency, {
  int interval = 1,
}) {
  final step = interval < 1 ? 1 : interval;
  final local = due.toLocal();
  switch (frequency) {
    case RecurrenceFrequency.none:
      return null;
    case RecurrenceFrequency.daily:
      return _keepTime(
        local,
        DateTime(local.year, local.month, local.day + step),
      );
    case RecurrenceFrequency.weekly:
      return _keepTime(
        local,
        DateTime(local.year, local.month, local.day + 7 * step),
      );
    case RecurrenceFrequency.monthly:
      return _addMonths(local, step);
    case RecurrenceFrequency.yearly:
      return _addMonths(local, 12 * step);
  }
}

/// The open copy of [item] for its next occurrence, or null when it does not
/// repeat.
///
/// The copy keeps the text, priority, note, tags, repeat rule and parent and
/// starts uncompleted with a new id, so the finished occurrence stays as
/// history. An item with no due date repeats from [now].
TodoItem? nextRecurrence(TodoItem item, {required DateTime now}) {
  final frequency = item.recurrence;
  if (frequency == RecurrenceFrequency.none) return null;
  final due = item.dueDate;
  final DateTime next;
  if (due == null) {
    final localNow = now.toLocal();
    final base = item.hasDueTime
        ? now
        : DateTime(localNow.year, localNow.month, localNow.day);
    next = nextOccurrence(base, frequency, interval: item.recurrenceInterval)!;
  } else {
    final localNow = now.toLocal();
    final threshold = item.hasDueTime
        ? now
        : DateTime(localNow.year, localNow.month, localNow.day);
    final base = nextOccurrence(
      due,
      frequency,
      interval: item.recurrenceInterval,
    )!;
    next = base.isBefore(threshold)
        ? nextOccurrenceOnOrAfter(
            due,
            frequency,
            interval: item.recurrenceInterval,
            now: threshold,
          )!
        : base;
  }
  return occurrenceCopy(item, next, keepsTime: item.hasDueTime);
}

/// A fresh open copy of [item] due at [due]: a new id, no completion, and the
/// repeat rule carried over. [keepsTime] decides whether [due] keeps a time of
/// day.
TodoItem occurrenceCopy(TodoItem item, DateTime due, {bool keepsTime = true}) {
  return TodoItem(
    text: item.text,
    dueDate: due,
    hasDueTime: keepsTime,
    priorityIndex: item.priorityIndex,
    note: item.note,
    order: item.order,
    tags: item.tags,
    parentId: item.parentId,
    recurrenceIndex: item.recurrenceIndex,
    recurrenceInterval: item.recurrenceInterval,
  );
}

/// The first occurrence at or after [now] for a rule whose last occurrence was
/// [due].
///
/// It counts the whole units between the two dates and jumps that many at once
/// instead of stepping one interval at a time, so a task missed for years lands
/// on the right day without a burst of arithmetic. Null when the rule is
/// [RecurrenceFrequency.none].
DateTime? nextOccurrenceOnOrAfter(
  DateTime due,
  RecurrenceFrequency frequency, {
  required DateTime now,
  int interval = 1,
}) {
  if (frequency == RecurrenceFrequency.none) return null;
  final step = interval < 1 ? 1 : interval;
  final local = due.toLocal();
  final target = now.toLocal();
  final int rawJumps;
  switch (frequency) {
    case RecurrenceFrequency.none:
      return null;
    case RecurrenceFrequency.daily:
      rawJumps = _daysBetween(local, target) ~/ step;
    case RecurrenceFrequency.weekly:
      rawJumps = _daysBetween(local, target) ~/ (7 * step);
    case RecurrenceFrequency.monthly:
      rawJumps = _monthsBetween(local, target) ~/ step;
    case RecurrenceFrequency.yearly:
      rawJumps = _monthsBetween(local, target) ~/ (12 * step);
  }
  var jumps = rawJumps < 0 ? 0 : rawJumps;
  var next = jumps == 0
      ? local
      : nextOccurrence(due, frequency, interval: step * jumps)!;
  while (next.isBefore(now)) {
    jumps++;
    next = nextOccurrence(due, frequency, interval: step * jumps)!;
  }
  return next;
}

int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

int _monthsBetween(DateTime from, DateTime to) =>
    (to.year - from.year) * 12 + (to.month - from.month);

/// [day]'s date with [original]'s time of day, used after the day arithmetic
/// has already normalised month and year overflow.
DateTime _keepTime(DateTime original, DateTime day) => DateTime(
  day.year,
  day.month,
  day.day,
  original.hour,
  original.minute,
  original.second,
  original.millisecond,
  original.microsecond,
);

/// Adds [months] months, clamping the day to the target month's last day.
DateTime _addMonths(DateTime local, int months) {
  final zeroBased = local.year * 12 + (local.month - 1) + months;
  final year = zeroBased ~/ 12;
  final month = zeroBased % 12 + 1;
  final lastDay = DateTime(year, month + 1, 0).day;
  return _keepTime(
    local,
    DateTime(year, month, local.day < lastDay ? local.day : lastDay),
  );
}
