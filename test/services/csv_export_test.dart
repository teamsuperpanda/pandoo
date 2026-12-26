import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/csv_export.dart';

void main() {
  group('buildListCsv', () {
    test('quotes commas, double quotes and newlines per RFC 4180', () {
      final list = ListModel(
        name: 'Mixed',
        order: 0,
        items: [
          TodoItem(text: 'buy milk, bread'),
          TodoItem(text: 'say "hi"', isCompleted: true),
          TodoItem(text: 'line one\nline two'),
          TodoItem(text: 'plain'),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\n'
        '"buy milk, bread",false,none,,0,\r\n'
        '"say ""hi""",true,none,,0,\r\n'
        '"line one\nline two",false,none,,0,\r\n'
        'plain,false,none,,0,\r\n',
      );
    });

    test('writes only the header for an empty list', () {
      expect(
        buildListCsv(ListModel(name: 'Empty', order: 0)),
        'text,completed,priority,note,order,tags\r\n',
      );
    });

    test('skips archived items', () {
      final list = ListModel(
        name: 'Mixed',
        order: 0,
        items: [
          TodoItem(text: 'live'),
          TodoItem(text: 'archived', isArchived: true),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\nlive,false,none,,0,\r\n',
      );
    });

    test('writes the priority name', () {
      final list = ListModel(
        name: 'Urgent',
        order: 0,
        items: [
          TodoItem(text: 'call', priorityIndex: ItemPriority.high.index),
          TodoItem(text: 'email', priorityIndex: ItemPriority.low.index),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\n'
        'call,false,high,,0,\r\n'
        'email,false,low,,0,\r\n',
      );
    });

    test('writes the note, quoting a multi-line one', () {
      final list = ListModel(
        name: 'Noted',
        order: 0,
        items: [
          TodoItem(text: 'call', note: 'ask about\nMonday'),
          TodoItem(text: 'email'),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\n'
        'call,false,none,"ask about\nMonday",0,\r\n'
        'email,false,none,,0,\r\n',
      );
    });

    test('writes the manual order', () {
      final list = ListModel(
        name: 'Ordered',
        order: 0,
        items: [
          TodoItem(text: 'second', order: 2),
          TodoItem(text: 'first', order: 1),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\n'
        'second,false,none,,2,\r\n'
        'first,false,none,,1,\r\n',
      );
    });

    test('writes the tags joined by commas, quoted when they need it', () {
      final list = ListModel(
        name: 'Tagged',
        order: 0,
        items: [
          TodoItem(text: 'call', tags: const ['work', 'urgent']),
          TodoItem(text: 'email'),
          TodoItem(text: 'file', tags: const ['needs,quotes']),
        ],
      );

      expect(
        buildListCsv(list),
        'text,completed,priority,note,order,tags\r\n'
        'call,false,none,,0,"work,urgent"\r\n'
        'email,false,none,,0,\r\n'
        'file,false,none,,0,"needs,quotes"\r\n',
      );
    });
  });

  group('exportListCsv', () {
    test('writes UTF-8 with a BOM under the list name and date', () async {
      final directory = Directory.systemTemp.createTempSync('pandoo_csv_');
      addTearDown(() => directory.deleteSync(recursive: true));

      final file = await exportListCsv(
        list: ListModel(
          name: 'Groceries',
          order: 0,
          items: [TodoItem(text: 'Milk, eggs')],
        ),
        now: DateTime(2026, 12, 6),
        directory: directory,
      );

      expect(file.path, endsWith('/pandoo-Groceries-2026-12-06.csv'));
      final bytes = file.readAsBytesSync();
      expect(bytes.sublist(0, 3), [0xEF, 0xBB, 0xBF]);
      expect(
        utf8.decode(bytes.sublist(3)),
        'text,completed,priority,note,order,tags\r\n"Milk, eggs",false,none,,0,\r\n',
      );
    });

    test('keeps an earlier file when two names slug alike', () async {
      final directory = Directory.systemTemp.createTempSync('pandoo_csv_');
      addTearDown(() => directory.deleteSync(recursive: true));
      final now = DateTime(2026, 12, 6);

      final first = await exportListCsv(
        list: ListModel(
          name: 'Café',
          order: 0,
          items: [TodoItem(text: 'one')],
        ),
        now: now,
        directory: directory,
      );
      final second = await exportListCsv(
        list: ListModel(
          name: 'Caf',
          order: 0,
          items: [TodoItem(text: 'two')],
        ),
        now: now,
        directory: directory,
      );

      expect(first.path, endsWith('/pandoo-Caf-2026-12-06.csv'));
      expect(second.path, endsWith('/pandoo-Caf-2026-12-06-2.csv'));
      expect(first.readAsStringSync(), contains('one'));
      expect(second.readAsStringSync(), contains('two'));
    });
  });
}
