// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/recurrence_dialog.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  Future<(RecurrenceFrequency, int)?> openDialog(
    WidgetTester tester, {
    required RecurrenceFrequency frequency,
    required int interval,
    required Future<void> Function(WidgetTester tester) interact,
  }) async {
    (RecurrenceFrequency, int)? result;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Material(
          child: Builder(
            builder: (context) => FloatingActionButton(
              onPressed: () async {
                result = await showDialog<(RecurrenceFrequency, int)>(
                  context: context,
                  builder: (ctx) => RecurrenceDialog(
                    frequency: frequency,
                    interval: interval,
                  ),
                );
              },
              child: const Icon(Icons.repeat),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    await interact(tester);
    return result;
  }

  group('RecurrenceDialog', () {
    testWidgets('saving an unchanged rule returns it', (tester) async {
      final result = await openDialog(
        tester,
        frequency: RecurrenceFrequency.weekly,
        interval: 2,
        interact: (tester) async {
          await tester.tap(find.text('Save'));
          await tester.pumpAndSettle();
        },
      );

      expect(result, (RecurrenceFrequency.weekly, 2));
    });

    testWidgets('turning the repeat off saves none', (tester) async {
      final result = await openDialog(
        tester,
        frequency: RecurrenceFrequency.daily,
        interval: 1,
        interact: (tester) async {
          await tester.tap(find.byKey(const Key('recurrenceFrequency')));
          await tester.pumpAndSettle();
          await tester.tap(find.text('None').last);
          await tester.pumpAndSettle();
          await tester.tap(find.text('Save'));
          await tester.pumpAndSettle();
        },
      );

      expect(result, (RecurrenceFrequency.none, 1));
    });

    testWidgets('a typed interval is returned', (tester) async {
      final result = await openDialog(
        tester,
        frequency: RecurrenceFrequency.monthly,
        interval: 1,
        interact: (tester) async {
          await tester.enterText(
            find.byKey(const Key('recurrenceInterval')),
            '3',
          );
          await tester.pumpAndSettle();
          // The preview spells the rule out.
          expect(find.text('Every 3 months'), findsOneWidget);
          await tester.tap(find.text('Save'));
          await tester.pumpAndSettle();
        },
      );

      expect(result, (RecurrenceFrequency.monthly, 3));
    });

    testWidgets('cancelling returns nothing', (tester) async {
      final result = await openDialog(
        tester,
        frequency: RecurrenceFrequency.daily,
        interval: 1,
        interact: (tester) async {
          await tester.tap(find.text('Cancel'));
          await tester.pumpAndSettle();
        },
      );

      expect(result, isNull);
    });
  });

  group('recurrenceLabel', () {
    test('names the unit at one interval and spells out a custom one', () {
      final l10n = lookupAppLocalizations(const Locale('en'));

      expect(recurrenceLabel(l10n, RecurrenceFrequency.none, 1), 'Repeat');
      expect(recurrenceLabel(l10n, RecurrenceFrequency.daily, 1), 'Daily');
      expect(
        recurrenceLabel(l10n, RecurrenceFrequency.daily, 3),
        'Every 3 days',
      );
      expect(
        recurrenceLabel(l10n, RecurrenceFrequency.weekly, 2),
        'Every 2 weeks',
      );
      expect(
        recurrenceLabel(l10n, RecurrenceFrequency.yearly, 4),
        'Every 4 years',
      );
    });
  });
}
