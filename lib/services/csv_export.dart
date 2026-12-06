// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:io';

import 'package:pandoo/models/list_model.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// RFC 4180 CSV for a single list, one way out to a spreadsheet or another app.
///
/// The JSON backup exists for restore; this is the leaving format, so it
/// carries no ids and nothing the model does not have.

/// Columns written by [buildListCsv]. There are no due dates or timestamps
/// because [TodoItem] stores none.
const List<String> csvHeader = ['text', 'completed'];

/// Byte order mark so Excel detects UTF-8 instead of the local codepage.
const String csvBom = '\uFEFF';

/// The CSV body for [list]: the header row, one row per item, CRLF line ends.
String buildListCsv(ListModel list) {
  final rows = <List<String>>[
    csvHeader,
    for (final item in list.items) [item.text, '${item.isCompleted}'],
  ];
  return '${rows.map((row) => row.map(_field).join(',')).join('\r\n')}\r\n';
}

String _field(String value) {
  if (!value.contains(RegExp('[",\r\n]'))) return value;
  return '"${value.replaceAll('"', '""')}"';
}

/// `pandoo-groceries-2026-12-06.csv`, from the list name and the export date.
String csvFileName(String listName, DateTime date) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  return 'pandoo-${_slug(listName)}-${local.year}-$month-$day.csv';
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
  final file = File('${targetDirectory.path}/${csvFileName(list.name, date)}');
  await file.writeAsString('$csvBom${buildListCsv(list)}', flush: true);
  return file;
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
