// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pandoo/core/recurrence.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';

/// How a repeat rule reads on the item row and in the dialog.
String recurrenceLabel(
  AppLocalizations l10n,
  RecurrenceFrequency frequency,
  int interval,
) {
  final count = interval < 1 ? 1 : interval;
  return switch (frequency) {
    RecurrenceFrequency.none => l10n.repeat,
    RecurrenceFrequency.daily =>
      count == 1 ? l10n.repeatDaily : l10n.repeatEveryDays(count),
    RecurrenceFrequency.weekly =>
      count == 1 ? l10n.repeatWeekly : l10n.repeatEveryWeeks(count),
    RecurrenceFrequency.monthly =>
      count == 1 ? l10n.repeatMonthly : l10n.repeatEveryMonths(count),
    RecurrenceFrequency.yearly =>
      count == 1 ? l10n.repeatYearly : l10n.repeatEveryYears(count),
  };
}

/// Picks how often an item repeats: one of the named units and an interval, so
/// "every 3 weeks" is one rule. Returns null when the user cancels.
class RecurrenceDialog extends StatefulWidget {
  const RecurrenceDialog({
    required this.frequency,
    required this.interval,
    super.key,
  });

  final RecurrenceFrequency frequency;
  final int interval;

  @override
  State<RecurrenceDialog> createState() => _RecurrenceDialogState();
}

class _RecurrenceDialogState extends State<RecurrenceDialog> {
  late RecurrenceFrequency _frequency = widget.frequency;
  late final TextEditingController _intervalController = TextEditingController(
    text: '${widget.interval < 1 ? 1 : widget.interval}',
  );

  @override
  void dispose() {
    _intervalController.dispose();
    super.dispose();
  }

  int get _interval {
    final typed = int.tryParse(_intervalController.text) ?? 1;
    return typed.clamp(1, maxRecurrenceInterval);
  }

  void _submit() {
    Navigator.pop(context, (_frequency, _interval));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // None is the cleared state, so its label is the shared "None" string.
    final labels = {
      RecurrenceFrequency.none: l10n.priorityNone,
      RecurrenceFrequency.daily: l10n.repeatDaily,
      RecurrenceFrequency.weekly: l10n.repeatWeekly,
      RecurrenceFrequency.monthly: l10n.repeatMonthly,
      RecurrenceFrequency.yearly: l10n.repeatYearly,
    };
    return AlertDialog(
      title: Semantics(header: true, child: Text(l10n.repeat)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DropdownButtonFormField<RecurrenceFrequency>(
            key: const Key('recurrenceFrequency'),
            initialValue: _frequency,
            decoration: InputDecoration(labelText: l10n.repeat),
            items: [
              for (final entry in labels.entries)
                DropdownMenuItem(value: entry.key, child: Text(entry.value)),
            ],
            onChanged: (value) =>
                setState(() => _frequency = value ?? RecurrenceFrequency.none),
          ),
          if (_frequency != RecurrenceFrequency.none) ...[
            const SizedBox(height: 16),
            TextField(
              key: const Key('recurrenceInterval'),
              controller: _intervalController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              maxLength: 3,
              decoration: InputDecoration(
                labelText: l10n.repeatEvery,
                counterText: '',
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 8),
            Text(
              recurrenceLabel(l10n, _frequency, _interval),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.save)),
      ],
      actionsPadding: const EdgeInsets.all(16),
    );
  }
}
