// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/core/os_intent.dart';
import 'package:pandoo/models/list_model.dart';

TodoItem _item(
  String text, {
  DateTime? dueDate,
  bool isCompleted = false,
  bool hasDueTime = false,
  int order = 0,
}) => TodoItem(
  text: text,
  dueDate: dueDate,
  isCompleted: isCompleted,
  hasDueTime: hasDueTime,
  order: order,
);

ListModel _list(String name, List<TodoItem> items, {int order = 0}) =>
    ListModel(name: name, order: order, items: items);

void main() {
  group('intent links', () {
    test('an add item intent opens the quick-add preview with the text', () {
      final link = parseDeepLink(buildIntentAddLink('Buy milk & eggs'));

      expect(
        link,
        isA<QuickAddLink>().having((l) => l.text, 'text', 'Buy milk & eggs'),
      );
    });

    test('an open list intent opens the list by name', () {
      final link = parseDeepLink(buildIntentListLink('Shopping List'));

      expect(
        link,
        isA<OpenListLink>().having(
          (l) => l.listName,
          'listName',
          'Shopping List',
        ),
      );
    });

    test('an open list link keeps a slash inside the list name', () {
      final uri = buildIntentListLink('Home/Work');

      expect(uri.toString(), 'pandoo://list/Home%2FWork');
      expect(
        parseDeepLink(uri),
        isA<OpenListLink>().having((l) => l.listName, 'listName', 'Home/Work'),
      );
    });

    test('a read Today intent opens the Today route', () {
      expect(parseDeepLink(buildIntentTodayLink()), isA<OpenTodayLink>());
    });
  });

  group('findListByName', () {
    final lists = [_list('Work', []), _list('Shopping List', [])];

    test('matches the exact name', () {
      expect(findListByName(lists, 'Work')?.name, 'Work');
    });

    test('ignores case and surrounding space', () {
      expect(findListByName(lists, '  shopping list ')?.name, 'Shopping List');
    });

    test('prefers an exact name when another differs only by case', () {
      final both = [_list('Work', []), _list('work', [])];

      expect(findListByName(both, 'work')?.name, 'work');
      expect(findListByName(both, 'Work')?.name, 'Work');
      expect(findListByName(both, 'WORK')?.name, 'Work');
    });

    test('returns null for a missing or empty name', () {
      expect(findListByName(lists, 'Home'), isNull);
      expect(findListByName(lists, '   '), isNull);
      expect(findListByName(const [], 'Work'), isNull);
    });
  });

  group('todaySummary', () {
    final now = DateTime(2026, 12, 11, 9, 30);
    final today = DateTime(2026, 12, 11);
    final tomorrow = DateTime(2026, 12, 12);

    test('lists the open items due today with their list name', () {
      final lists = [
        _list('Work', [
          _item('Send the report', dueDate: today, hasDueTime: true),
          _item('Plan the week', dueDate: tomorrow),
          _item('Done already', dueDate: today, isCompleted: true),
        ]),
        _list('Shopping List', [
          _item('Milk', dueDate: today),
          _item('No date'),
        ]),
      ];

      expect(
        todaySummary(lists, now),
        '- Milk (Shopping List)\n- Send the report (Work)',
      );
    });

    test('is empty when nothing is due today', () {
      final lists = [
        _list('Work', [_item('Plan the week', dueDate: tomorrow)]),
      ];

      expect(todaySummary(lists, now), isEmpty);
    });
  });

  group('buildTodaySnapshot', () {
    test('stamps the local date before the item lines', () {
      final lists = [
        _list('Shopping', [_item('Milk', dueDate: DateTime(2026, 12, 11))]),
      ];

      expect(
        buildTodaySnapshot(lists, DateTime(2026, 12, 11, 23, 30)),
        'date=2026-12-11\n- Milk (Shopping)',
      );
    });

    test('keeps the date stamp when nothing is due today', () {
      expect(
        buildTodaySnapshot(const [], DateTime(2026, 12, 12, 1)),
        'date=2026-12-12',
      );
    });
  });
}
