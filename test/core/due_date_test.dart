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

    test('leaves an already ordered list unchanged', () {
      final items = [
        TodoItem(text: 'a', dueDate: DateTime(2026, 12, 10)),
        TodoItem(text: 'b', dueDate: DateTime(2026, 12, 10)),
      ];

      expect(sortedByDueDate(items).map((item) => item.text), ['a', 'b']);
    });
  });
}
