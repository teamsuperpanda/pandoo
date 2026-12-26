// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';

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
  DateTime? now,
}) {
  return switch (dueDateStatus(
    dueDate,
    now ?? DateTime.now(),
    hasTime: hasTime,
  )) {
    DueDateStatus.overdue => colors.error,
    DueDateStatus.today => colors.primary,
    DueDateStatus.upcoming => colors.onSurfaceVariant,
  };
}

/// Rebuilds [builder] at local midnight, because [dueDateColor] is judged
/// against today and an open screen would otherwise stay stale until an
/// unrelated rebuild. [now] is injectable so tests can cross midnight.
class DueDateDayBuilder extends StatefulWidget {
  const DueDateDayBuilder({
    required this.dueDate,
    required this.hasTime,
    required this.builder,
    this.now,
    super.key,
  });

  final DateTime? dueDate;
  final bool hasTime;
  final Widget Function(BuildContext context, DateTime now) builder;
  final DateTime Function()? now;

  @override
  State<DueDateDayBuilder> createState() => _DueDateDayBuilderState();
}

class _DueDateDayBuilderState extends State<DueDateDayBuilder> {
  Timer? _timer;
  late DateTime _scheduledAt;

  DateTime _readNow() => widget.now?.call() ?? DateTime.now();

  @override
  void initState() {
    super.initState();
    _scheduledAt = _readNow();
    _scheduleDayChange();
  }

  @override
  void didUpdateWidget(covariant DueDateDayBuilder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.dueDate != widget.dueDate ||
        oldWidget.hasTime != widget.hasTime ||
        oldWidget.now != widget.now) {
      _scheduledAt = _readNow();
      _scheduleDayChange();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _scheduleDayChange() {
    _timer?.cancel();
    if (widget.dueDate == null) return;
    final now = _scheduledAt.toLocal();
    final nextDay = DateTime(now.year, now.month, now.day + 1);
    _timer = Timer(nextDay.difference(now), () {
      if (!mounted) return;
      setState(() {
        _scheduledAt = _readNow();
      });
      _scheduleDayChange();
    });
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _readNow());
}
