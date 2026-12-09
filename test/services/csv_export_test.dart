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
        'text,completed,dueDate\r\n'
        '"buy milk, bread",false,\r\n'
        '"say ""hi""",true,\r\n'
        '"line one\nline two",false,\r\n'
        'plain,false,\r\n',
      );
    });

    test('writes only the header for an empty list', () {
      expect(
        buildListCsv(ListModel(name: 'Empty', order: 0)),
        'text,completed,dueDate\r\n',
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

      expect(buildListCsv(list), 'text,completed,dueDate\r\nlive,false,\r\n');
    });

    test('writes the due date as an ISO 8601 UTC instant', () {
      final list = ListModel(
        name: 'Dated',
        order: 0,
        items: [
          TodoItem(text: 'later', dueDate: DateTime(2026, 12, 9, 14, 30)),
          TodoItem(text: 'undated'),
        ],
      );

      final dueDate = DateTime(2026, 12, 9, 14, 30).toUtc().toIso8601String();
      expect(
        buildListCsv(list),
        'text,completed,dueDate\r\n'
        'later,false,$dueDate\r\n'
        'undated,false,\r\n',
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
        'text,completed,dueDate\r\n"Milk, eggs",false,\r\n',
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
