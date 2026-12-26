// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pandoo/core/due_date.dart';

/// `DateFormat.yMMMd` for a locale, built once and reused by every due-date
/// label rather than per row per frame.
final _dateFormats = <String, DateFormat>{};

DateFormat dateFormatFor(String locale) =>
    _dateFormats.putIfAbsent(locale, () => DateFormat.yMMMd(locale));

/// The due date as a medium date and, when it carries a time, the local time.
String formatDueDate(
  BuildContext context,
  DateTime dueDate, {
  required bool hasTime,
}) {
  final local = dueDate.toLocal();
  final date = dateFormatFor(
    Localizations.localeOf(context).toString(),
  ).format(local);
  if (!hasTime) return date;
  final time = MaterialLocalizations.of(
    context,
  ).formatTimeOfDay(TimeOfDay.fromDateTime(local));
  return '$date $time';
}

/// Overdue in the error colour, today in the accent and upcoming muted.
Color dueDateColor(
  ColorScheme colors,
  DateTime dueDate, {
  required bool hasTime,
}) {
  return switch (dueDateStatus(dueDate, DateTime.now(), hasTime: hasTime)) {
    DueDateStatus.overdue => colors.error,
    DueDateStatus.today => colors.primary,
    DueDateStatus.upcoming => colors.onSurfaceVariant,
  };
}
