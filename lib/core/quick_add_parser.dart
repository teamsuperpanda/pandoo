/// One line of quick-add text read without a network call or a model.
///
/// The rules are English only. Anything the parser does not recognise stays in
/// [title], so an unknown word never loses the user's text: a line whose date
/// phrase is not recognised is simply saved as a title with no due date.
/// Locale-aware words are a documented follow-up (see `docs` note in the README);
/// English is the fallback for every locale.
class QuickAddResult {
  const QuickAddResult({
    required this.title,
    required this.dueDate,
    required this.hasDueTime,
    required this.parsed,
  });

  /// The text with any recognised date or time phrase removed. When nothing is
  /// left (the line was only a date), this is the collapsed raw text instead.
  final String title;

  /// Local calendar day, with a time of day when [hasDueTime] is true.
  final DateTime? dueDate;

  /// Whether [dueDate] carries a meaningful time of day.
  final bool hasDueTime;

  /// Whether a date or a time was recognised at all.
  final bool parsed;
}

final _amPm = RegExp(
  r'(?:\bat\s+)?\b(\d{1,2})(?::(\d{2}))?\s*([ap])\.?m\.?\b',
  caseSensitive: false,
);
final _clock = RegExp(r'(?:\bat\s+)?\b(\d{1,2}):(\d{2})\b');
final _today = RegExp(r'\btoday\b', caseSensitive: false);
final _tomorrow = RegExp(r'\btomorrow\b', caseSensitive: false);
final _inDays = RegExp(r'\bin\s+(\d{1,3})\s+days?\b', caseSensitive: false);
final _weekday = RegExp(
  r'\b(?:on\s+)?(monday|mon|tuesday|tues|tue|wednesday|weds|wed|thursday'
  r'|thurs|thur|thu|friday|fri|saturday|sat|sunday|sun)\b',
  caseSensitive: false,
);

const _weekdayNumbers = <String, int>{
  'monday': DateTime.monday,
  'mon': DateTime.monday,
  'tuesday': DateTime.tuesday,
  'tues': DateTime.tuesday,
  'tue': DateTime.tuesday,
  'wednesday': DateTime.wednesday,
  'weds': DateTime.wednesday,
  'wed': DateTime.wednesday,
  'thursday': DateTime.thursday,
  'thurs': DateTime.thursday,
  'thur': DateTime.thursday,
  'thu': DateTime.thursday,
  'friday': DateTime.friday,
  'fri': DateTime.friday,
  'saturday': DateTime.saturday,
  'sat': DateTime.saturday,
  'sunday': DateTime.sunday,
  'sun': DateTime.sunday,
};

class _Span {
  const _Span(this.start, this.end);

  final int start;
  final int end;
}

class _TimeHit {
  const _TimeHit(this.span, this.hour, this.minute);

  final _Span span;
  final int hour;
  final int minute;
}

class _DateHit {
  const _DateHit(this.span, this.dayOffset);

  final _Span span;
  final int dayOffset;
}

/// Reads [raw] as a title plus an optional due date.
///
/// Recognises `today`, `tomorrow`, `in N days`, an English weekday name (the
/// next such weekday, never today) and an optional time (`5pm`, `9am`,
/// `17:30`, with an optional leading `at`). A time without a date means today,
/// or tomorrow when that time has already passed. The recognised phrase is
/// removed from the title.
QuickAddResult parseQuickAdd(String raw, {required DateTime now}) {
  final collapsed = raw.trim().replaceAll(RegExp(r'\s+'), ' ');
  if (collapsed.isEmpty) {
    return const QuickAddResult(
      title: '',
      dueDate: null,
      hasDueTime: false,
      parsed: false,
    );
  }

  final today = DateTime(now.year, now.month, now.day);
  final time = _findTime(collapsed);
  final date = _findDate(collapsed, today.weekday);

  if (time == null && date == null) {
    return QuickAddResult(
      title: collapsed,
      dueDate: null,
      hasDueTime: false,
      parsed: false,
    );
  }

  final spans = <_Span>[
    if (time != null) time.span,
    if (date != null) date.span,
  ]..sort((a, b) => a.start - b.start);
  var remaining = collapsed;
  for (final span in spans.reversed) {
    remaining = remaining.replaceRange(span.start, span.end, ' ');
  }

  final offset = date?.dayOffset ?? 0;
  final day = DateTime(today.year, today.month, today.day + offset);
  var dueDate = time == null
      ? day
      : DateTime(day.year, day.month, day.day, time.hour, time.minute);
  // A bare time that has already gone means the next one, not an overdue item.
  if (time != null && date == null && !dueDate.isAfter(now)) {
    dueDate = DateTime(
      dueDate.year,
      dueDate.month,
      dueDate.day + 1,
      dueDate.hour,
      dueDate.minute,
    );
  }
  final title = _cleanTitle(remaining);

  return QuickAddResult(
    title: title.isEmpty ? collapsed : title,
    dueDate: dueDate,
    hasDueTime: time != null,
    parsed: true,
  );
}

_TimeHit? _findTime(String text) {
  final amPm = _amPm.firstMatch(text);
  if (amPm != null) {
    final hour12 = int.parse(amPm.group(1)!);
    final minute = int.tryParse(amPm.group(2) ?? '') ?? 0;
    if (hour12 >= 1 && hour12 <= 12 && minute <= 59) {
      final afternoon = amPm.group(3)!.toLowerCase() == 'p';
      final hour = (hour12 % 12) + (afternoon ? 12 : 0);
      return _TimeHit(_Span(amPm.start, amPm.end), hour, minute);
    }
  }

  final clock = _clock.firstMatch(text);
  if (clock != null) {
    final hour = int.parse(clock.group(1)!);
    final minute = int.parse(clock.group(2)!);
    if (hour <= 23 && minute <= 59) {
      return _TimeHit(_Span(clock.start, clock.end), hour, minute);
    }
  }
  return null;
}

_DateHit? _findDate(String text, int weekday) {
  final inDays = _inDays.firstMatch(text);
  if (inDays != null) {
    return _DateHit(
      _Span(inDays.start, inDays.end),
      int.parse(inDays.group(1)!).clamp(0, 3650),
    );
  }

  final today = _today.firstMatch(text);
  if (today != null) return _DateHit(_Span(today.start, today.end), 0);

  final tomorrow = _tomorrow.firstMatch(text);
  if (tomorrow != null) return _DateHit(_Span(tomorrow.start, tomorrow.end), 1);

  final day = _weekday.firstMatch(text);
  if (day != null) {
    final target = _weekdayNumbers[day.group(1)!.toLowerCase()]!;
    var offset = (target - weekday) % 7;
    // A weekday name means the next one, never a phrase that means today.
    if (offset == 0) offset = 7;
    return _DateHit(_Span(day.start, day.end), offset);
  }
  return null;
}

String _cleanTitle(String text) {
  return text
      .replaceAll(RegExp(r'^[\s,;:\-]+'), '')
      .replaceAll(RegExp(r'[\s,;:\-]+$'), '')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}
