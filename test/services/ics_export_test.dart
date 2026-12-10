import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:icalendar_parser/icalendar_parser.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/ics_export.dart';

ListModel _list(String name, List<TodoItem> items) =>
    ListModel(name: name, order: 0, items: items);

/// The events of [ics], parsed by a real RFC 5545 reader.
List<Map<String, dynamic>> _events(String ics) =>
    ICalendar.fromString(ics).data;

IcsDateTime _stamp(Map<String, dynamic> event, String key) =>
    event[key] as IcsDateTime;

void main() {
  group('buildIcsCalendar', () {
    test('wraps the events in a versioned calendar', () {
      final parsed = ICalendar.fromString(buildIcsCalendar(const []));

      expect(parsed.version, '2.0');
      expect(parsed.prodid, contains('Pandoo'));
      expect(parsed.data, isEmpty);
    });

    test('writes one event per open, dated item across every list', () {
      final ics = buildIcsCalendar([
        _list('Groceries', [
          TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
          TodoItem(
            id: 'done',
            text: 'Eggs',
            dueDate: DateTime(2026, 12, 10),
            isCompleted: true,
          ),
          TodoItem(
            id: 'gone',
            text: 'Bread',
            dueDate: DateTime(2026, 12, 11),
            isArchived: true,
          ),
          TodoItem(id: 'undated', text: 'Butter'),
        ]),
        _list('Chores', [
          TodoItem(id: 'bins', text: 'Bins', dueDate: DateTime(2026, 12, 12)),
        ]),
      ], now: DateTime.utc(2026, 12, 9, 8));

      expect(
        [for (final event in _events(ics)) event['uid']],
        ['milk@pandoo', 'bins@pandoo'],
      );
    });

    test('an item without a time becomes an all-day event', () {
      final ics = buildIcsCalendar([
        _list('Groceries', [
          TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
        ]),
      ]);

      final event = _events(ics).single;
      expect(_stamp(event, 'dtstart').dt, '20261210');
      expect(event['dtend'], isNull);
      expect(ics, contains('DTSTART;VALUE=DATE:20261210'));
    });

    test('an item with a time becomes a half-hour UTC event', () {
      final due = DateTime.utc(2026, 12, 10, 14, 30);
      final ics = buildIcsCalendar([
        _list('Chores', [
          TodoItem(id: 'bins', text: 'Bins', dueDate: due, hasDueTime: true),
        ]),
      ]);

      final event = _events(ics).single;
      expect(_stamp(event, 'dtstart').dt, '20261210T143000Z');
      expect(_stamp(event, 'dtend').dt, '20261210T150000Z');
      expect(_stamp(event, 'dtstart').toDateTime(), due);
    });

    test('UIDs stay the same when the same items are exported twice', () {
      final lists = [
        _list('Groceries', [
          TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
          TodoItem(
            id: 'bins',
            text: 'Bins',
            dueDate: DateTime(2026, 12, 11, 9),
            hasDueTime: true,
          ),
        ]),
      ];

      final first = [
        for (final event in _events(buildIcsCalendar(lists))) event['uid'],
      ];
      final second = [
        for (final event in _events(buildIcsCalendar(lists))) event['uid'],
      ];

      expect(second, first);
      expect(first, ['milk@pandoo', 'bins@pandoo']);
    });

    test('escapes commas, semicolons and newlines in text', () {
      final ics = buildIcsCalendar([
        _list('Groceries', [
          TodoItem(
            id: 'milk',
            text: 'Milk, eggs; bread',
            note: 'line one\nline two',
            dueDate: DateTime(2026, 12, 10),
          ),
        ]),
      ]);

      expect(ics, contains(r'SUMMARY:Milk\, eggs\; bread'));
      expect(ics, contains(r'DESCRIPTION:line one\nline two'));
      final event = _events(ics).single;
      expect(event['description'], r'line one\nline two');
    });

    test('folds long lines at 75 octets without splitting a character', () {
      final text = 'Ä' * 60;
      final ics = buildIcsCalendar([
        _list('Groceries', [
          TodoItem(id: 'long', text: text, dueDate: DateTime(2026, 12, 10)),
        ]),
      ]);

      for (final line in ics.trim().split('\r\n')) {
        expect(utf8.encode(line).length, lessThanOrEqualTo(75));
      }
      final event = _events(ics).single;
      expect(event['summary'], text);
    });

    test('uses CRLF line endings throughout', () {
      final ics = buildIcsCalendar([
        _list('Groceries', [
          TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
        ]),
      ]);

      expect(ics, endsWith('END:VCALENDAR\r\n'));
      expect('\n'.allMatches(ics).length, '\r\n'.allMatches(ics).length);
    });
  });

  group('exportIcsCalendar', () {
    test('writes the calendar under the export date', () async {
      final directory = Directory.systemTemp.createTempSync('pandoo_ics_');
      addTearDown(() => directory.deleteSync(recursive: true));

      final file = await exportIcsCalendar(
        lists: [
          _list('Groceries', [
            TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
          ]),
        ],
        now: DateTime(2026, 12, 6),
        directory: directory,
      );

      expect(file.path, endsWith('/pandoo-calendar-2026-12-06.ics'));
      expect(_events(file.readAsStringSync()).single['uid'], 'milk@pandoo');
    });

    test('keeps an earlier file from the same day', () async {
      final directory = Directory.systemTemp.createTempSync('pandoo_ics_');
      addTearDown(() => directory.deleteSync(recursive: true));
      final now = DateTime(2026, 12, 6);

      final first = await exportIcsCalendar(
        lists: const [],
        now: now,
        directory: directory,
      );
      final second = await exportIcsCalendar(
        lists: const [],
        now: now,
        directory: directory,
      );

      expect(first.path, endsWith('/pandoo-calendar-2026-12-06.ics'));
      expect(second.path, endsWith('/pandoo-calendar-2026-12-06-2.ics'));
    });
  });
}
