// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/recurrence.dart';
import 'package:pandoo/models/list_model.dart';

String _findDart() {
  try {
    if (Process.runSync('dart', ['--version']).exitCode == 0) return 'dart';
  } on ProcessException {
    // Fall through to the SDK bundled with the test process.
  }
  final executable = Platform.resolvedExecutable;
  const marker = '/bin/cache/artifacts/';
  final index = executable.indexOf(marker);
  if (index != -1) {
    final candidate =
        '${executable.substring(0, index)}/bin/cache/dart-sdk/bin/dart';
    if (File(candidate).existsSync()) return candidate;
  }
  throw StateError('dart executable not found for the DST probe');
}

void main() {
  group('nextOccurrence', () {
    test('none has no next occurrence', () {
      expect(
        nextOccurrence(DateTime(2026, 1, 31), RecurrenceFrequency.none),
        isNull,
      );
    });

    test('daily moves one day and keeps the time', () {
      final next = nextOccurrence(
        DateTime(2026, 12, 9, 14, 30),
        RecurrenceFrequency.daily,
      );

      expect(next, DateTime(2026, 12, 10, 14, 30));
    });

    test('daily crosses the month and year boundary', () {
      expect(
        nextOccurrence(DateTime(2026, 12, 31), RecurrenceFrequency.daily),
        DateTime(2027),
      );
    });

    test('weekly moves seven days', () {
      expect(
        nextOccurrence(DateTime(2026, 12, 9, 9), RecurrenceFrequency.weekly),
        DateTime(2026, 12, 16, 9),
      );
    });

    test('monthly clamps a day the target month does not have', () {
      expect(
        nextOccurrence(DateTime(2026, 1, 31), RecurrenceFrequency.monthly),
        DateTime(2026, 2, 28),
      );
      expect(
        nextOccurrence(DateTime(2028, 1, 31), RecurrenceFrequency.monthly),
        DateTime(2028, 2, 29),
      );
      expect(
        nextOccurrence(DateTime(2026, 3, 31), RecurrenceFrequency.monthly),
        DateTime(2026, 4, 30),
      );
    });

    test('monthly keeps the time of day', () {
      expect(
        nextOccurrence(
          DateTime(2026, 1, 31, 18, 45),
          RecurrenceFrequency.monthly,
        ),
        DateTime(2026, 2, 28, 18, 45),
      );
    });

    test('yearly clamps a leap day in a common year', () {
      expect(
        nextOccurrence(DateTime(2028, 2, 29), RecurrenceFrequency.yearly),
        DateTime(2029, 2, 28),
      );
    });

    test('the custom interval repeats the unit N times', () {
      expect(
        nextOccurrence(
          DateTime(2026, 12),
          RecurrenceFrequency.daily,
          interval: 10,
        ),
        DateTime(2026, 12, 11),
      );
      expect(
        nextOccurrence(
          DateTime(2026, 12),
          RecurrenceFrequency.weekly,
          interval: 2,
        ),
        DateTime(2026, 12, 15),
      );
      expect(
        nextOccurrence(
          DateTime(2026, 1, 31),
          RecurrenceFrequency.monthly,
          interval: 3,
        ),
        DateTime(2026, 4, 30),
      );
      expect(
        nextOccurrence(
          DateTime(2026, 2, 28),
          RecurrenceFrequency.yearly,
          interval: 2,
        ),
        DateTime(2028, 2, 28),
      );
    });

    test('an interval below one counts as one', () {
      expect(
        nextOccurrence(
          DateTime(2026, 12, 9),
          RecurrenceFrequency.daily,
          interval: 0,
        ),
        DateTime(2026, 12, 10),
      );
    });

    test('keeps seconds when the due date carries them', () {
      expect(
        nextOccurrence(
          DateTime(2026, 12, 9, 8, 0, 30),
          RecurrenceFrequency.daily,
        ),
        DateTime(2026, 12, 10, 8, 0, 30),
      );
    });

    // The result is built from calendar fields, so the clock reads the same on
    // both sides of a DST change even though the UTC instant moved by the zone
    // shift. In a UTC test run the clock trivially holds; run
    // `TZ=America/New_York flutter test test/core/recurrence_test.dart` to
    // exercise the hour that a `Duration(days: 1)` add would get wrong.
    test('daily keeps the wall-clock time across a spring-forward', () {
      final due = DateTime(2026, 3, 7, 9, 30);
      final next = nextOccurrence(due, RecurrenceFrequency.daily)!;

      expect(next, DateTime(2026, 3, 8, 9, 30));
      expect(next.hour, 9);
      expect(next.minute, 30);
      if (due.timeZoneOffset != next.timeZoneOffset) {
        expect(next.difference(due), isNot(const Duration(hours: 24)));
      }
    });

    test('daily keeps the wall-clock time across an autumn fall-back', () {
      final due = DateTime(2026, 10, 31, 9, 30);
      final next = nextOccurrence(due, RecurrenceFrequency.daily)!;

      expect(next, DateTime(2026, 11, 1, 9, 30));
      if (due.timeZoneOffset != next.timeZoneOffset) {
        expect(next.difference(due), isNot(const Duration(hours: 24)));
      }
    });

    test('DST transitions fire in an America/New_York subprocess', () async {
      final result = await Process.run(
        _findDart(),
        ['run', 'test/core/recurrence_dst_probe.dart'],
        environment: {...Platform.environment, 'TZ': 'America/New_York'},
      );

      expect(
        result.exitCode,
        0,
        reason: 'stdout: ${result.stdout}\nstderr: ${result.stderr}',
      );
    });
  });

  group('nextOccurrenceOnOrAfter', () {
    test('none has no occurrence', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 12),
          RecurrenceFrequency.none,
          now: DateTime(2026, 12, 8),
        ),
        isNull,
      );
    });

    test('daily returns an occurrence later today when its time is ahead', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 12, 1, 7),
          RecurrenceFrequency.daily,
          now: DateTime(2026, 12, 8, 6),
        ),
        DateTime(2026, 12, 8, 7),
      );
    });

    test('daily steps past a time that already passed today', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 12, 1, 7),
          RecurrenceFrequency.daily,
          now: DateTime(2026, 12, 8, 8),
        ),
        DateTime(2026, 12, 9, 7),
      );
    });

    test('weekly returns the occurrence still ahead today', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 12, 1, 7),
          RecurrenceFrequency.weekly,
          now: DateTime(2026, 12, 8, 6),
        ),
        DateTime(2026, 12, 8, 7),
      );
    });

    test('monthly clamps month-end while keeping the time of day', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 1, 31, 9),
          RecurrenceFrequency.monthly,
          now: DateTime(2026, 3, 1, 8),
        ),
        DateTime(2026, 3, 31, 9),
      );
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 1, 31, 9),
          RecurrenceFrequency.monthly,
          now: DateTime(2026, 2, 28, 8),
        ),
        DateTime(2026, 2, 28, 9),
      );
    });

    test('monthly keeps the month-end anchor after a clamped day passes', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 1, 31, 9),
          RecurrenceFrequency.monthly,
          now: DateTime(2026, 2, 28, 10),
        ),
        DateTime(2026, 3, 31, 9),
      );
    });

    test('honours a custom interval', () {
      expect(
        nextOccurrenceOnOrAfter(
          DateTime(2026, 12, 1, 7),
          RecurrenceFrequency.daily,
          interval: 3,
          now: DateTime(2026, 12, 7, 6),
        ),
        DateTime(2026, 12, 7, 7),
      );
    });

    test('daily keeps the wall-clock time across a DST change', () {
      final next = nextOccurrenceOnOrAfter(
        DateTime(2026, 3, 7, 9, 30),
        RecurrenceFrequency.daily,
        now: DateTime(2026, 3, 9, 8),
      );

      expect(next, DateTime(2026, 3, 9, 9, 30));
      expect(next!.hour, 9);
      expect(next.minute, 30);
    });
  });

  group('nextRecurrence', () {
    test('starts a fresh open copy on the next occurrence', () {
      final item = TodoItem(
        text: 'Water the plants',
        isCompleted: true,
        completedAt: DateTime(2026, 12, 9),
        dueDate: DateTime(2026, 12, 9, 8),
        hasDueTime: true,
        priorityIndex: ItemPriority.high.index,
        note: 'the big one',
        order: 4,
        tags: const ['home'],
        recurrenceIndex: RecurrenceFrequency.weekly.index,
        recurrenceInterval: 2,
      );

      final next = nextRecurrence(item, now: DateTime(2026, 12, 9))!;

      expect(next.id, isNot(item.id));
      expect(next.text, item.text);
      expect(next.isCompleted, isFalse);
      expect(next.completedAt, isNull);
      expect(next.dueDate, DateTime(2026, 12, 23, 8));
      expect(next.hasDueTime, isTrue);
      expect(next.priority, ItemPriority.high);
      expect(next.note, item.note);
      expect(next.order, 4);
      expect(next.tags, ['home']);
      expect(next.recurrence, RecurrenceFrequency.weekly);
      expect(next.recurrenceInterval, 2);
    });

    test('a date-only repeat with no due date starts at local midnight', () {
      final item = TodoItem(
        text: 'Stretch',
        recurrenceIndex: RecurrenceFrequency.daily.index,
      );

      final next = nextRecurrence(item, now: DateTime(2026, 12, 9, 14, 37))!;

      expect(next.dueDate, DateTime(2026, 12, 10));
      expect(next.hasDueTime, isFalse);
    });

    test('moves an overdue successor to the occurrence on or after now', () {
      final item = TodoItem(
        text: 'Take the bins out',
        dueDate: DateTime(2026, 12, 1, 7),
        hasDueTime: true,
        recurrenceIndex: RecurrenceFrequency.daily.index,
      );

      final next = nextRecurrence(item, now: DateTime(2026, 12, 19, 10))!;

      expect(next.dueDate, DateTime(2026, 12, 20, 7));
    });

    test('an overdue date-only successor lands on today', () {
      final item = TodoItem(
        text: 'Water the plants',
        dueDate: DateTime(2026, 12),
        recurrenceIndex: RecurrenceFrequency.daily.index,
      );

      final next = nextRecurrence(item, now: DateTime(2026, 12, 19, 10))!;

      expect(next.dueDate, DateTime(2026, 12, 19));
      expect(next.hasDueTime, isFalse);
    });

    test('one-off items have no next occurrence', () {
      expect(
        nextRecurrence(TodoItem(text: 'Once'), now: DateTime.now()),
        isNull,
      );
    });
  });
}
