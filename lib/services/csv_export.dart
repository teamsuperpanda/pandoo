// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:pandoo/core/due_date.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// RFC 4180 CSV for a single list, one way out to a spreadsheet or another app.
///
/// The JSON backup exists for restore; this is the leaving format, so it
/// carries no ids, no completion times and skips archived items.

/// Columns written by [buildListCsv]: the text, whether it is completed, the
/// due date (a calendar date when it has no time, an ISO 8601 UTC instant when
/// it does, empty when there is none), the priority name, the note, the manual
/// order and the tags joined by commas.
const List<String> csvHeader = [
  'text',
  'completed',
  'dueDate',
  'priority',
  'note',
  'order',
  'tags',
];

/// Byte order mark so Excel detects UTF-8 instead of the local codepage.
const String csvBom = '\uFEFF';

/// The CSV body for [list]: the header row, one row per item, CRLF line ends.
String buildListCsv(ListModel list) {
  final rows = <List<String>>[
    csvHeader,
    for (final item in list.items)
      if (!item.isArchived)
        [
          item.text,
          '${item.isCompleted}',
          serializeDueDate(item.dueDate, hasTime: item.hasDueTime) ?? '',
          item.priority.name,
          item.note,
          '${item.order}',
          item.tags.join(','),
        ],
  ];
  return '${rows.map((row) => row.map(_quoteField).join(',')).join('\r\n')}\r\n';
}

String _quoteField(String value) {
  if (!value.contains(RegExp('[",\r\n]'))) return value;
  return '"${value.replaceAll('"', '""')}"';
}

/// `pandoo-groceries-2026-12-06.csv`, from the list name and the export date.
///
/// Two names can slug alike ("Café" and "Caf"), so [sequence] adds `-2`, `-3`
/// and so on rather than letting one export replace another.
String csvFileName(String listName, DateTime date, {int? sequence}) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  final suffix = sequence == null || sequence <= 1 ? '' : '-$sequence';
  return 'pandoo-${_slug(listName)}-${local.year}-$month-$day$suffix.csv';
}

String _slug(String name) {
  final slug = name
      .trim()
      .replaceAll(RegExp('[^A-Za-z0-9._-]+'), '-')
      .replaceAll(RegExp(r'^[-.]+|[-.]+$'), '');
  return slug.isEmpty ? 'list' : slug;
}

/// Writes [list] as UTF-8 with a BOM and returns the file.
///
/// [now] and [directory] exist for tests; in the app the file lands in the
/// documents directory.
Future<File> exportListCsv({
  required ListModel list,
  DateTime? now,
  Directory? directory,
}) async {
  final date = now ?? DateTime.now();
  final targetDirectory = directory ?? await getApplicationDocumentsDirectory();
  final file = _unusedCsvFile(targetDirectory, list.name, date);
  await file.writeAsString('$csvBom${buildListCsv(list)}', flush: true);
  return file;
}

File _unusedCsvFile(Directory directory, String listName, DateTime date) {
  for (var sequence = 1; ; sequence++) {
    final candidate = File(
      '${directory.path}/${csvFileName(listName, date, sequence: sequence)}',
    );
    if (!candidate.existsSync()) return candidate;
  }
}

/// Hands [file] to the OS share sheet.
Future<void> shareCsvFile(File file) async {
  await SharePlus.instance.share(
    ShareParams(
      files: [XFile(file.path, mimeType: 'text/csv')],
      subject: file.uri.pathSegments.last,
    ),
  );
}
