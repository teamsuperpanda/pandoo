// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:convert';
import 'dart:io';

import 'package:pandoo/models/list_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// RFC 5545 calendar for every open, dated item across all lists.
///
/// A one-way export into the user's calendar app: it never reads the device
/// calendar, so it needs no permission. Items without a time become all-day
/// events and timed items a [timedEventDuration] block starting at their due
/// time.

/// How long a timed event runs; an item carries a due moment, not an end.
const Duration timedEventDuration = Duration(minutes: 30);

/// The calendar body for [lists]: CRLF line endings and folded at 75 octets.
String buildIcsCalendar(Iterable<ListModel> lists, {DateTime? now}) {
  final stamp = _utcStamp(now ?? DateTime.now());
  final lines = <String>[
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//Team Super Panda//Pandoo//EN',
    'CALSCALE:GREGORIAN',
    'METHOD:PUBLISH',
  ];
  for (final list in lists) {
    for (final item in list.items) {
      final due = item.dueDate;
      if (due == null || item.isArchived || item.isCompleted) continue;
      lines.addAll(_event(item, due, stamp));
    }
  }
  lines.add('END:VCALENDAR');
  return '${lines.map(_fold).join('\r\n')}\r\n';
}

Iterable<String> _event(TodoItem item, DateTime due, String stamp) sync* {
  yield 'BEGIN:VEVENT';
  yield 'UID:${item.id}@pandoo';
  yield 'DTSTAMP:$stamp';
  if (item.hasDueTime) {
    final start = due.toUtc();
    yield 'DTSTART:${_utcStamp(start)}';
    yield 'DTEND:${_utcStamp(start.add(timedEventDuration))}';
  } else {
    final local = due.toLocal();
    yield 'DTSTART;VALUE=DATE:${_dateStamp(local)}';
  }
  yield 'SUMMARY:${escapeIcsText(item.text)}';
  if (item.note.isNotEmpty) {
    yield 'DESCRIPTION:${escapeIcsText(item.note)}';
  }
  yield 'END:VEVENT';
}

/// Escapes a text property value: backslash first, then the characters RFC
/// 5545 reserves, with a line break written as a literal `\n`.
String escapeIcsText(String value) => value
    .replaceAll(r'\', r'\\')
    .replaceAll('\r\n', r'\n')
    .replaceAll('\n', r'\n')
    .replaceAll('\r', r'\n')
    .replaceAll(',', r'\,')
    .replaceAll(';', r'\;');

/// Folds [line] so no physical line exceeds 75 octets, continuation lines
/// starting with a space, as RFC 5545 section 3.1 requires. A multi-byte
/// character is never split.
String _fold(String line) {
  const limit = 75;
  final out = StringBuffer();
  var octets = 0;
  for (final rune in line.runes) {
    final width = utf8.encode(String.fromCharCode(rune)).length;
    if (octets + width > limit) {
      out.write('\r\n ');
      octets = 1;
    }
    out.writeCharCode(rune);
    octets += width;
  }
  return out.toString();
}

String _utcStamp(DateTime value) {
  final utc = value.toUtc();
  return '${_dateStamp(utc)}T'
      '${utc.hour.toString().padLeft(2, '0')}'
      '${utc.minute.toString().padLeft(2, '0')}'
      '${utc.second.toString().padLeft(2, '0')}Z';
}

String _dateStamp(DateTime value) =>
    '${value.year.toString().padLeft(4, '0')}'
    '${value.month.toString().padLeft(2, '0')}'
    '${value.day.toString().padLeft(2, '0')}';

/// `pandoo-calendar-2026-12-10.ics`, numbered when the day already has one.
String icsFileName(DateTime date, {int? sequence}) {
  final local = date.toLocal();
  final suffix = sequence == null || sequence <= 1 ? '' : '-$sequence';
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return 'pandoo-calendar-${local.year}-$month-$day$suffix.ics';
}

/// Writes [lists] as UTF-8 and returns the file.
///
/// [now] and [directory] exist for tests; in the app the file lands in the
/// documents directory.
Future<File> exportIcsCalendar({
  required Iterable<ListModel> lists,
  DateTime? now,
  Directory? directory,
}) async {
  final date = now ?? DateTime.now();
  final targetDirectory = directory ?? await getApplicationDocumentsDirectory();
  final file = _unusedIcsFile(targetDirectory, date);
  await file.writeAsString(buildIcsCalendar(lists, now: date), flush: true);
  return file;
}

File _unusedIcsFile(Directory directory, DateTime date) {
  for (var sequence = 1; ; sequence++) {
    final candidate = File(
      '${directory.path}/${icsFileName(date, sequence: sequence)}',
    );
    if (!candidate.existsSync()) return candidate;
  }
}

/// Hands [file] to the OS share sheet.
Future<void> shareIcsFile(File file) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'text/calendar')],
      subject: file.uri.pathSegments.last,
    ),
  );
}
