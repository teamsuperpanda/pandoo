// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:pandoo/core/recurrence.dart';
import 'package:pandoo/models/list_model.dart';

void main() {
  final failures = <String>[];
  void check(bool condition, String message) {
    if (!condition) failures.add(message);
  }

  final springDue = DateTime(2026, 3, 7, 9, 30);
  final springNext = nextOccurrence(springDue, RecurrenceFrequency.daily)!;
  final springDiff = springNext.difference(springDue);
  check(
    springNext == DateTime(2026, 3, 8, 9, 30),
    'spring-forward next $springNext',
  );
  check(springNext.hour == 9, 'spring-forward hour ${springNext.hour}');
  check(
    springDue.timeZoneOffset != springNext.timeZoneOffset,
    'spring-forward offset did not change',
  );
  check(
    springDiff != const Duration(hours: 24),
    'spring-forward difference was 24h',
  );
  check(
    springDiff == const Duration(hours: 23),
    'spring-forward difference $springDiff',
  );

  final fallDue = DateTime(2026, 10, 31, 9, 30);
  final fallNext = nextOccurrence(fallDue, RecurrenceFrequency.daily)!;
  final fallDiff = fallNext.difference(fallDue);
  check(fallNext == DateTime(2026, 11, 1, 9, 30), 'fall-back next $fallNext');
  check(
    fallDue.timeZoneOffset != fallNext.timeZoneOffset,
    'fall-back offset did not change',
  );
  check(
    fallDiff == const Duration(hours: 25),
    'fall-back difference $fallDiff',
  );

  final repeat = nextRecurrence(
    TodoItem(
      text: 'DST',
      dueDate: springDue,
      hasDueTime: true,
      recurrenceIndex: RecurrenceFrequency.daily.index,
    ),
    now: DateTime(2026, 3, 7, 10),
  )!;
  check(
    repeat.dueDate == DateTime(2026, 3, 8, 9, 30),
    'repeat next ${repeat.dueDate}',
  );
  check(repeat.hasDueTime, 'repeat lost its time of day');

  if (failures.isEmpty) return;
  for (final failure in failures) {
    stderr.writeln('FAIL: $failure');
  }
  exit(1);
}
