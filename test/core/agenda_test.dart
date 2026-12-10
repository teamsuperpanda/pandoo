import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/agenda.dart';
import 'package:pandoo/models/list_model.dart';

TodoItem _item(
  String text, {
  DateTime? dueDate,
  bool isCompleted = false,
  bool isArchived = false,
  bool hasDueTime = false,
  int order = 0,
}) {
  return TodoItem(
    text: text,
    dueDate: dueDate,
    isCompleted: isCompleted,
    isArchived: isArchived,
    hasDueTime: hasDueTime,
    order: order,
  );
}

ListModel _list(String name, List<TodoItem> items) =>
    ListModel(name: name, order: 0, items: items);

void main() {
  final now = DateTime(2026, 12, 10, 9, 30);
  final today = DateTime(2026, 12, 10);
  final tomorrow = DateTime(2026, 12, 11);
  final dayAfter = DateTime(2026, 12, 12);

  group('dueToday', () {
    test('collects today across lists and leaves completed, archived and '
        'other days out', () {
      final lists = [
        _list('Groceries', [
          _item('Milk', dueDate: today),
          _item('Bread', dueDate: today, isCompleted: true),
          _item('Eggs', dueDate: today, isArchived: true),
          _item('Butter', dueDate: tomorrow),
          _item('Undated'),
        ]),
        _list('Chores', [_item('Vacuum', dueDate: today)]),
      ];

      final entries = dueToday(lists, now);

      expect([
        for (final entry in entries) entry.item.text,
      ], unorderedEquals(['Milk', 'Vacuum']));
      expect(
        {for (final entry in entries) entry.item.text: entry.list.name},
        {'Milk': 'Groceries', 'Vacuum': 'Chores'},
      );
    });

    test('treats a day past midnight as the same day', () {
      final entries = dueToday([
        _list('Groceries', [_item('Milk', dueDate: today)]),
      ], DateTime(2026, 12, 10, 23, 59));

      expect(entries, hasLength(1));
    });

    test('orders by due time, then list name, then manual order', () {
      final entries = dueToday([
        _list('Zoo', [
          _item(
            'Evening',
            dueDate: DateTime(2026, 12, 10, 18),
            hasDueTime: true,
          ),
          _item(
            'Morning',
            dueDate: DateTime(2026, 12, 10, 8),
            hasDueTime: true,
          ),
        ]),
        _list('Alpha', [_item('Anytime', dueDate: today)]),
      ], now);

      expect(
        [for (final entry in entries) entry.item.text],
        ['Anytime', 'Morning', 'Evening'],
      );
    });

    test('is empty when nothing is due today', () {
      expect(
        dueToday([
          _list('Groceries', [_item('Milk', dueDate: tomorrow)]),
        ], now),
        isEmpty,
      );
    });
  });

  group('upcomingDays', () {
    test('groups the next 7 days by day and drops today, past and undated', () {
      final lists = [
        _list('Groceries', [
          _item('Milk', dueDate: tomorrow),
          _item('Bread', dueDate: dayAfter),
          _item('Eggs', dueDate: today),
          _item('Butter', dueDate: DateTime(2026, 12, 9)),
          _item('Undated'),
        ]),
        _list('Chores', [
          _item('Vacuum', dueDate: tomorrow),
          _item('Dust', dueDate: DateTime(2026, 12, 18)),
        ]),
      ];

      final days = upcomingDays(lists, now);

      expect([for (final day in days) day.day], [tomorrow, dayAfter]);
      expect(
        [for (final entry in days.first.entries) entry.item.text],
        ['Vacuum', 'Milk'],
      );
      expect(
        [for (final entry in days.last.entries) entry.item.text],
        ['Bread'],
      );
    });

    test('the window is exclusive of the day after it', () {
      final lists = [
        _list('Groceries', [
          _item('Last day', dueDate: DateTime(2026, 12, 17)),
          _item('One past', dueDate: DateTime(2026, 12, 18)),
        ]),
      ];

      expect(
        [for (final day in upcomingDays(lists, now)) day.day],
        [DateTime(2026, 12, 17)],
      );
    });

    test('a custom window widens the range', () {
      final lists = [
        _list('Groceries', [_item('Later', dueDate: DateTime(2026, 12, 20))]),
      ];

      expect(upcomingDays(lists, now), isEmpty);
      expect(upcomingDays(lists, now, days: 14), hasLength(1));
    });

    test('crosses a month boundary', () {
      final monthEnd = DateTime(2026, 12, 30, 12);
      final lists = [
        _list('Groceries', [
          _item('New year', dueDate: DateTime(2027)),
          _item('Epiphany', dueDate: DateTime(2027, 1, 6)),
          _item('Too far', dueDate: DateTime(2027, 1, 7)),
        ]),
      ];

      final days = upcomingDays(lists, monthEnd);

      expect(
        [for (final day in days) day.day],
        [DateTime(2027), DateTime(2027, 1, 6)],
      );
      expect([for (final day in days) day.entries.length], [1, 1]);
    });

    test('each calendar day across a daylight-saving change is one day', () {
      final beforeChange = DateTime(2026, 3, 28, 12);
      final lists = [
        _list('Groceries', [
          _item('First', dueDate: DateTime(2026, 3, 29)),
          _item('Second', dueDate: DateTime(2026, 3, 30)),
        ]),
      ];

      final days = upcomingDays(lists, beforeChange);

      expect(
        [for (final day in days) day.day],
        [DateTime(2026, 3, 29), DateTime(2026, 3, 30)],
      );
      expect(days.every((day) => day.entries.length == 1), isTrue);
    });
  });
}
