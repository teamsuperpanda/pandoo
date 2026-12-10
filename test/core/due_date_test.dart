import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/due_date.dart';
import 'package:pandoo/models/list_model.dart';

void main() {
  group('dueDateStatus', () {
    test('reports overdue, today and upcoming by calendar day', () {
      final now = DateTime(2026, 12, 9, 12);

      expect(dueDateStatus(DateTime(2026, 12, 8), now), DueDateStatus.overdue);
      expect(dueDateStatus(DateTime(2026, 12, 9), now), DueDateStatus.today);
      expect(
        dueDateStatus(DateTime(2026, 12, 10), now),
        DueDateStatus.upcoming,
      );
    });

    test(
      'a date picked at local midnight stays today after a UTC round trip',
      () {
        final picked = DateTime(2026, 12, 9);
        final stored = picked.toUtc();

        expect(
          dueDateStatus(stored, DateTime(2026, 12, 9, 23, 59)),
          DueDateStatus.today,
        );
      },
    );

    test('a UTC instant is judged on its day in the local zone', () {
      final due = DateTime.utc(2026, 12, 9, 12);
      final local = due.toLocal();
      final startOfThatDay = DateTime(local.year, local.month, local.day);

      expect(dueDateStatus(due, startOfThatDay), DueDateStatus.today);
      expect(
        dueDateStatus(due, startOfThatDay.add(const Duration(days: 1))),
        DueDateStatus.overdue,
      );
      expect(
        dueDateStatus(due, startOfThatDay.subtract(const Duration(days: 1))),
        DueDateStatus.upcoming,
      );
    });

    test('a timed item is overdue once its time has passed', () {
      final due = DateTime(2026, 12, 9, 9);

      expect(
        dueDateStatus(due, DateTime(2026, 12, 9, 8), hasTime: true),
        DueDateStatus.today,
      );
      expect(
        dueDateStatus(due, DateTime(2026, 12, 9, 20), hasTime: true),
        DueDateStatus.overdue,
      );
      // Without a time the day alone decides, so 20:00 is still today.
      expect(
        dueDateStatus(due, DateTime(2026, 12, 9, 20)),
        DueDateStatus.today,
      );
      expect(
        dueDateStatus(due, DateTime(2026, 12, 8, 23), hasTime: true),
        DueDateStatus.upcoming,
      );
    });
  });

  group('serializeDueDate', () {
    test('keeps a date-only due date as its calendar day', () {
      final picked = DateTime(2026, 12, 9);

      final text = serializeDueDate(picked, hasTime: false);

      expect(text, '2026-12-09');
      expect(text, isNot(contains('T')));
    });

    test('writes a timed due date as an instant', () {
      final due = DateTime(2026, 12, 9, 14, 30);

      expect(
        serializeDueDate(due, hasTime: true),
        due.toUtc().toIso8601String(),
      );
      expect(serializeDueDate(null, hasTime: true), isNull);
    });

    test('a date-only value comes back on the same day', () {
      final picked = DateTime(2026);

      final restored = DateTime.parse(
        serializeDueDate(picked, hasTime: false)!,
      );

      expect(restored, picked);
      expect(restored.isUtc, isFalse);
    });

    test('an older instant still parses as the instant it was written', () {
      final instant = DateTime.utc(2026, 12, 9, 14, 30);

      expect(DateTime.parse(instant.toIso8601String()), instant);
    });
  });

  group('sortedByDueDate', () {
    test('puts dated items first, earliest first, and keeps undated order', () {
      final items = [
        TodoItem(text: 'no date A'),
        TodoItem(text: 'later', dueDate: DateTime(2026, 12, 20)),
        TodoItem(text: 'no date B'),
        TodoItem(text: 'sooner', dueDate: DateTime(2026, 12, 10)),
      ];

      expect(sortedByDueDate(items).map((item) => item.text), [
        'sooner',
        'later',
        'no date A',
        'no date B',
      ]);
    });

    test('keeps the incoming order for equal due dates', () {
      final items = [
        TodoItem(text: 'b', dueDate: DateTime(2026, 12, 10)),
        TodoItem(text: 'a', dueDate: DateTime(2026, 12, 10)),
        TodoItem(text: 'c', dueDate: DateTime(2026, 12, 10)),
      ];

      expect(sortedByDueDate(items).map((item) => item.text), ['b', 'a', 'c']);
    });

    test('leaves an already ordered list unchanged', () {
      final items = [
        TodoItem(text: 'a', dueDate: DateTime(2026, 12, 10)),
        TodoItem(text: 'b', dueDate: DateTime(2026, 12, 10)),
      ];

      expect(sortedByDueDate(items).map((item) => item.text), ['a', 'b']);
    });
  });
}
