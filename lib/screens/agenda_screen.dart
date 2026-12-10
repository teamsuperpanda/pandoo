// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';
import 'package:pandoo/core/agenda.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/ics_export.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

/// Every open item due today, and the ones due in the next
/// [upcomingWindowDays] days grouped by day, across all lists.
class AgendaScreen extends StatefulWidget {
  const AgendaScreen({super.key, this.clock, this.exportIcs, this.shareIcs});

  /// The clock to read the day from; tests pin it, the app uses now.
  final DateTime Function()? clock;

  /// Runs the calendar export. Defaults to [exportIcsCalendar]; tests replace
  /// it so no file is written.
  final Future<File> Function(Iterable<ListModel> lists)? exportIcs;

  /// Hands the written file to the OS. Defaults to [shareIcsFile]; tests inject
  /// a spy so no platform channel is touched.
  final Future<void> Function(File file)? shareIcs;

  @override
  State<AgendaScreen> createState() => _AgendaScreenState();
}

class _AgendaScreenState extends State<AgendaScreen>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// An agenda left open overnight keeps yesterday's views until something
  /// rebuilds it, so a resume reads the clock again.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) setState(() {});
  }

  Future<void> _exportCalendar() async {
    final l10n = context.l10n;
    final File file;
    try {
      final lists = StorageService().getAllLists();
      file =
          await (widget.exportIcs ??
              (Iterable<ListModel> lists) =>
                  exportIcsCalendar(lists: lists))(lists);
    } on Object catch (error) {
      debugPrint('AgendaScreen failed to export calendar: $error');
      if (mounted) {
        showErrorSnackBar(
          context,
          title: l10n.exportCalendar,
          message: l10n.csvFailedMessage,
        );
      }
      return;
    }
    try {
      await (widget.shareIcs ?? shareIcsFile)(file);
    } on Object catch (error) {
      debugPrint('AgendaScreen failed to share calendar: $error');
      if (mounted) {
        showErrorSnackBar(
          context,
          title: l10n.exportCalendar,
          message: l10n.csvShareFailedMessage,
        );
      }
      return;
    }
    if (!mounted) return;
    showAppSnackBar(
      context,
      title: l10n.exportCalendar,
      message: l10n.backupSavedMessage(file.path),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Semantics(header: true, child: Text(l10n.agendaTitle)),
          actions: [
            IconButton(
              key: const Key('exportCalendar'),
              icon: const Icon(Icons.edit_calendar_outlined),
              tooltip: l10n.exportCalendar,
              onPressed: () => unawaited(_exportCalendar()),
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(text: l10n.todayTab),
              Tab(text: l10n.upcomingTab),
            ],
          ),
        ),
        body: ValueListenableBuilder<Box<ListModel>>(
          valueListenable: StorageService().getBoxNotifier(),
          builder: (context, _, _) {
            final lists = StorageService().getAllLists();
            final today = widget.clock?.call() ?? DateTime.now();
            return TabBarView(
              children: [
                _TodayTab(entries: dueToday(lists, today)),
                _UpcomingTab(days: upcomingDays(lists, today)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TodayTab extends StatelessWidget {
  const _TodayTab({required this.entries});

  final List<AgendaEntry> entries;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return _AgendaEmpty(
        icon: Icons.event_available,
        message: context.l10n.nothingDueToday,
        stateKey: const Key('agendaEmptyToday'),
      );
    }
    return ContentWidth(
      child: ListView(
        children: [for (final entry in entries) _AgendaTile(entry: entry)],
      ),
    );
  }
}

class _UpcomingTab extends StatelessWidget {
  const _UpcomingTab({required this.days});

  final List<AgendaDay> days;

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) {
      return _AgendaEmpty(
        icon: Icons.event_note,
        message: context.l10n.noUpcomingItems,
        stateKey: const Key('agendaEmptyUpcoming'),
      );
    }
    final locale = Localizations.localeOf(context).toString();
    return ContentWidth(
      child: ListView(
        children: [
          for (final day in days) ...[
            _DayHeader(day: day.day, locale: locale),
            for (final entry in day.entries) _AgendaTile(entry: entry),
          ],
        ],
      ),
    );
  }
}

class _DayHeader extends StatelessWidget {
  const _DayHeader({required this.day, required this.locale});

  final DateTime day;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      key: Key('agendaDay-${day.year}-${day.month}-${day.day}'),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Semantics(
        header: true,
        child: Text(
          DateFormat.MMMEd(locale).format(day),
          style: theme.textTheme.titleSmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}

class _AgendaTile extends StatelessWidget {
  const _AgendaTile({required this.entry});

  final AgendaEntry entry;

  @override
  Widget build(BuildContext context) {
    final item = entry.item;
    final due = item.dueDate!.toLocal();
    final time = item.hasDueTime
        ? MaterialLocalizations.of(
            context,
          ).formatTimeOfDay(TimeOfDay.fromDateTime(due))
        : null;
    return ListTile(
      key: Key('agendaItem-${entry.list.id}-${item.id}'),
      leading: const Icon(Icons.radio_button_unchecked),
      title: Text(item.text),
      subtitle: Text(entry.list.name),
      trailing: time == null ? null : Text(time),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (context) =>
              DetailScreen(listTitle: entry.list.name, focusItemId: item.id),
          settings: RouteSettings(name: '/detail/${entry.list.name}'),
        ),
      ),
    );
  }
}

class _AgendaEmpty extends StatelessWidget {
  const _AgendaEmpty({
    required this.icon,
    required this.message,
    required this.stateKey,
  });

  final IconData icon;
  final String message;
  final Key stateKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      key: stateKey,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.primary),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
