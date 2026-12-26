// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:pandoo/models/list_model.dart';

/// How many days after today the Upcoming view looks. Today has its own view,
/// and past-due lists stay on the dashboard, so neither appears here.
const int upcomingWindowDays = 7;

/// One open item of a list due on a day, with the list that holds it.
class AgendaEntry {
  const AgendaEntry({required this.list, required this.item});

  final ListModel list;
  final TodoItem item;
}

/// The open items due on one local calendar day.
class AgendaDay {
  const AgendaDay({required this.day, required this.entries});

  /// Local midnight of the day, so every entry here shares one calendar day.
  final DateTime day;
  final List<AgendaEntry> entries;
}

/// Local midnight of [moment]'s calendar day.
DateTime localDay(DateTime moment) {
  final local = moment.toLocal();
  return DateTime(local.year, local.month, local.day);
}

/// Every open item of a list due on [now]'s calendar day, earliest due time
/// first.
List<AgendaEntry> dueToday(Iterable<ListModel> lists, DateTime now) {
  final today = localDay(now);
  return _sorted([
    for (final entry in _openEntries(lists))
      if (localDay(entry.list.dueDate!).isAtSameMomentAs(today)) entry,
  ]);
}

/// Open items of lists due in the [days] days after [now]'s day, grouped by
/// local day, earliest day first. Undated, past-due and today's lists are
/// excluded.
List<AgendaDay> upcomingDays(
  Iterable<ListModel> lists,
  DateTime now, {
  int days = upcomingWindowDays,
}) {
  final today = localDay(now);
  final byDay = <DateTime, List<AgendaEntry>>{};
  for (final entry in _openEntries(lists)) {
    final day = localDay(entry.list.dueDate!);
    final offset = _daysBetween(today, day);
    if (offset < 1 || offset > days) continue;
    (byDay[day] ??= []).add(entry);
  }
  final dayKeys = byDay.keys.toList()..sort();
  return [
    for (final day in dayKeys)
      AgendaDay(day: day, entries: _sorted(byDay[day]!)),
  ];
}

/// Whole calendar days from [from] to [to], counted in UTC so a 23 or 25 hour
/// daylight-saving day still counts as one.
int _daysBetween(DateTime from, DateTime to) => DateTime.utc(
  to.year,
  to.month,
  to.day,
).difference(DateTime.utc(from.year, from.month, from.day)).inDays;

Iterable<AgendaEntry> _openEntries(Iterable<ListModel> lists) sync* {
  for (final list in lists) {
    if (list.dueDate == null) continue;
    for (final item in list.items) {
      if (item.isArchived || item.isCompleted) continue;
      yield AgendaEntry(list: list, item: item);
    }
  }
}

List<AgendaEntry> _sorted(List<AgendaEntry> entries) =>
    [...entries]..sort((a, b) {
      final byTime = a.list.dueDate!.compareTo(b.list.dueDate!);
      if (byTime != 0) return byTime;
      final byList = a.list.name.compareTo(b.list.name);
      if (byList != 0) return byList;
      return a.item.order.compareTo(b.item.order);
    });
