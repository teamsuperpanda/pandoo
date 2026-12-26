// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:pandoo/core/action_icons.dart';
import 'package:pandoo/l10n/l10n.dart';

/// The date and time the due sheet returned. A null date means clear the due
/// date.
typedef DueDateSelection = ({DateTime? date, bool hasTime});

/// Opens the due-date bottom sheet with quick picks, the system date and time
/// pickers and a clear action. Returns null when dismissed without choosing.
Future<DueDateSelection?> showDueDateSheet({
  required BuildContext context,
  required DateTime? dueDate,
  required bool hasDueTime,
  DateTime Function()? clock,
}) {
  return showModalBottomSheet<DueDateSelection>(
    context: context,
    showDragHandle: true,
    builder: (context) => _DueDateSheet(
      dueDate: dueDate,
      hasDueTime: hasDueTime,
      clock: clock ?? DateTime.now,
    ),
  );
}

class _DueDateSheet extends StatefulWidget {
  const _DueDateSheet({
    required this.dueDate,
    required this.hasDueTime,
    required this.clock,
  });

  final DateTime? dueDate;
  final bool hasDueTime;

  /// The clock to read today from; tests pin it, the app uses now.
  final DateTime Function() clock;

  @override
  State<_DueDateSheet> createState() => _DueDateSheetState();
}

class _DueDateSheetState extends State<_DueDateSheet> {
  void _close(DateTime? date, {required bool hasTime}) {
    Navigator.of(context).pop<DueDateSelection>((date: date, hasTime: hasTime));
  }

  /// Keeps the existing time of day when the item already has one, so picking
  /// another day does not silently drop the reminder.
  DateTime _withExistingTime(DateTime day) {
    final current = widget.dueDate?.toLocal();
    if (widget.hasDueTime && current != null) {
      var candidate = DateTime(
        day.year,
        day.month,
        day.day,
        current.hour,
        current.minute,
      );
      final now = widget.clock();
      // A kept time of day can already be past on the chosen day, so roll it
      // to the next day instead of saving a reminder that can never fire.
      while (!candidate.isAfter(now)) {
        candidate = DateTime(
          candidate.year,
          candidate.month,
          candidate.day + 1,
          current.hour,
          current.minute,
        );
      }
      return candidate;
    }
    return DateTime(day.year, day.month, day.day);
  }

  void _pickQuickDay(DateTime day) {
    _close(_withExistingTime(day), hasTime: widget.hasDueTime);
  }

  Future<void> _pickDate() async {
    final now = widget.clock();
    final current = widget.dueDate?.toLocal();
    final firstDate = DateTime(now.year - 5);
    final lastDate = DateTime(now.year + 20);
    final initialDate = current == null
        ? now
        : current.isBefore(firstDate)
        ? firstDate
        : current.isAfter(lastDate)
        ? lastDate
        : current;
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (!mounted || picked == null) return;
    _close(_withExistingTime(picked), hasTime: widget.hasDueTime);
  }

  TimeOfDay _initialTime() {
    final now = widget.clock();
    final current = widget.dueDate?.toLocal();
    if (widget.hasDueTime && current != null) {
      return TimeOfDay.fromDateTime(current);
    }
    final sameDay =
        current == null ||
        (current.year == now.year &&
            current.month == now.month &&
            current.day == now.day);
    if (sameDay) {
      return TimeOfDay.fromDateTime(now.add(const Duration(hours: 1)));
    }
    return const TimeOfDay(hour: 9, minute: 0);
  }

  /// The day a picked time lands on. An undated list follows the same
  /// `now + 1 hour` default as [_initialTime], so a pick after 23:00 lands on
  /// the next day instead of in the past.
  DateTime _pickedDay() {
    final now = widget.clock();
    final seed = now.add(const Duration(hours: 1));
    final current = widget.dueDate?.toLocal();
    final sameDayWithoutTime =
        !widget.hasDueTime &&
        current != null &&
        current.year == now.year &&
        current.month == now.month &&
        current.day == now.day;
    if (current == null || sameDayWithoutTime) {
      return DateTime(seed.year, seed.month, seed.day);
    }
    return DateTime(current.year, current.month, current.day);
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _initialTime(),
    );
    if (!mounted || picked == null) return;
    final day = _pickedDay();
    _close(
      DateTime(day.year, day.month, day.day, picked.hour, picked.minute),
      hasTime: true,
    );
  }

  Widget _option({
    required Key key,
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? color,
  }) {
    return ListTile(
      key: key,
      leading: Icon(icon, color: color),
      title: Text(label, style: color == null ? null : TextStyle(color: color)),
      onTap: onTap,
    );
  }

  List<Widget> _quickOptions(MaterialLocalizations material) {
    final now = widget.clock();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = DateTime(now.year, now.month, now.day + 1);
    final nextWeek = DateTime(now.year, now.month, now.day + 7);
    String medium(DateTime day) => material.formatMediumDate(day);
    return [
      _option(
        key: const Key('dueSheetToday'),
        icon: Icons.today_outlined,
        label: context.l10n.todayTab,
        onTap: () => _pickQuickDay(today),
      ),
      _option(
        key: const Key('dueSheetTomorrow'),
        icon: Icons.event_outlined,
        label: medium(tomorrow),
        onTap: () => _pickQuickDay(tomorrow),
      ),
      _option(
        key: const Key('dueSheetNextWeek'),
        icon: Icons.date_range_outlined,
        label: medium(nextWeek),
        onTap: () => _pickQuickDay(nextWeek),
      ),
    ];
  }

  List<Widget> _pickerOptions(MaterialLocalizations material) {
    final theme = Theme.of(context);
    return [
      const Divider(),
      _option(
        key: const Key('dueSheetPickDate'),
        icon: ActionIcons.date,
        label: material.datePickerHelpText,
        onTap: _pickDate,
      ),
      _option(
        key: const Key('dueSheetPickTime'),
        icon: ActionIcons.time,
        label: material.timePickerDialHelpText,
        onTap: _pickTime,
      ),
      if (widget.dueDate != null)
        _option(
          key: const Key('dueSheetClear'),
          icon: Icons.clear,
          label: context.l10n.clearDueDate,
          color: theme.colorScheme.error,
          onTap: () => _close(null, hasTime: false),
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final material = MaterialLocalizations.of(context);
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 8),
              child: Text(
                context.l10n.dueDate,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ..._quickOptions(material),
            ..._pickerOptions(material),
          ],
        ),
      ),
    );
  }
}
