import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/quick_add_parser.dart';

void main() {
  group('parseQuickAdd', () {
    final now = DateTime(2026, 12, 10, 9, 30);

    test('reads a date and a time', () {
      final result = parseQuickAdd('Call mum tomorrow 5pm', now: now);

      expect(result.title, 'Call mum');
      expect(result.parsed, isTrue);
      expect(result.hasDueTime, isTrue);
      expect(result.dueDate, DateTime(2026, 12, 11, 17));
    });

    test('reads "today" with a 24 hour clock', () {
      final result = parseQuickAdd('Demo today 17:30', now: now);

      expect(result.title, 'Demo');
      expect(result.hasDueTime, isTrue);
      expect(result.dueDate, DateTime(2026, 12, 10, 17, 30));
    });

    test('reads a future time without a date as today', () {
      final result = parseQuickAdd('Standup 11am', now: now);

      expect(result.title, 'Standup');
      expect(result.hasDueTime, isTrue);
      expect(result.dueDate, DateTime(2026, 12, 10, 11));
    });

    test('rolls a bare time that already passed to tomorrow', () {
      final result = parseQuickAdd('Walk 5pm', now: DateTime(2026, 12, 10, 18));

      expect(result.title, 'Walk');
      expect(result.dueDate, DateTime(2026, 12, 11, 17));
      expect(result.hasDueTime, isTrue);
    });

    test('drops a leading "at" from the time phrase', () {
      final result = parseQuickAdd('Coffee at 5pm friday', now: now);

      expect(result.title, 'Coffee');
      expect(result.dueDate!.hour, 17);
      expect(result.dueDate!.weekday, DateTime.friday);
    });

    test('a weekday name means the next one, never today', () {
      var friday = DateTime(2026, 12, 10);
      while (friday.weekday != DateTime.friday) {
        friday = friday.add(const Duration(days: 1));
      }

      final result = parseQuickAdd('Retro fri', now: friday);

      expect(result.title, 'Retro');
      expect(result.hasDueTime, isFalse);
      expect(result.dueDate!.weekday, DateTime.friday);
      expect(result.dueDate!.isAfter(friday), isTrue);
      expect(
        result.dueDate!.difference(
          DateTime(friday.year, friday.month, friday.day),
        ),
        const Duration(days: 7),
      );
    });

    test('accepts long and short weekday names', () {
      for (final word in ['monday', 'Mon', 'TUESDAY', 'weds', 'thur', 'sun']) {
        final result = parseQuickAdd('Plan $word', now: now);
        expect(result.parsed, isTrue, reason: word);
        expect(result.title, 'Plan', reason: word);
        expect(result.dueDate!.weekday, isNot(0), reason: word);
      }
    });

    test('reads "in N days"', () {
      final result = parseQuickAdd('Water plants in 2 days', now: now);

      expect(result.title, 'Water plants');
      expect(result.hasDueTime, isFalse);
      expect(result.dueDate, DateTime(2026, 12, 12));
    });

    test('rolls over into the next month', () {
      final result = parseQuickAdd(
        'Report in 2 days',
        now: DateTime(2026, 1, 30, 8),
      );

      expect(result.dueDate, DateTime(2026, 2));
    });

    test('a date-only due date has no time component', () {
      final result = parseQuickAdd('Bins tomorrow', now: now);
      final due = result.dueDate!;

      expect(due.hour, 0);
      expect(due.minute, 0);
      expect(due, DateTime(2026, 12, 11));
      expect(result.hasDueTime, isFalse);
    });

    test('keeps an unrecognised line whole and undated', () {
      final result = parseQuickAdd('buy 2 apples', now: now);

      expect(result.title, 'buy 2 apples');
      expect(result.parsed, isFalse);
      expect(result.dueDate, isNull);
      expect(result.hasDueTime, isFalse);
    });

    test('rejects an impossible clock', () {
      expect(parseQuickAdd('Lunch 13pm', now: now).parsed, isFalse);
      expect(parseQuickAdd('Lunch 25:00', now: now).parsed, isFalse);
    });

    test('keeps the raw text when only a date phrase is given', () {
      final result = parseQuickAdd('tomorrow', now: now);

      expect(result.title, 'tomorrow');
      expect(result.dueDate, DateTime(2026, 12, 11));
    });

    test('is case insensitive', () {
      final result = parseQuickAdd('CALL MUM TOMORROW 5PM', now: now);

      expect(result.title, 'CALL MUM');
      expect(result.dueDate, DateTime(2026, 12, 11, 17));
    });

    test('collapses whitespace and drops a trailing separator', () {
      final result = parseQuickAdd('  Pay   rent  , tomorrow  ', now: now);

      expect(result.title, 'Pay rent');
      expect(result.dueDate, DateTime(2026, 12, 11));
    });

    test('returns an empty title for an empty line', () {
      final result = parseQuickAdd('   ', now: now);

      expect(result.title, isEmpty);
      expect(result.parsed, isFalse);
      expect(result.dueDate, isNull);
    });
  });
}
