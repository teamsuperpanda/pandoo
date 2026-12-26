import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/due_date_sheet.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  group('showDueDateSheet', () {
    Future<DueDateSelection?> pickTime(
      WidgetTester tester, {
      required DateTime? dueDate,
      required bool hasDueTime,
      required DateTime clock,
    }) async {
      DueDateSelection? selection;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                selection = await showDueDateSheet(
                  context: context,
                  dueDate: dueDate,
                  hasDueTime: hasDueTime,
                  clock: () => clock,
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
      return selection;
    }

    testWidgets('an undated list past 23:00 picks tomorrow', (tester) async {
      final result = await pickTime(
        tester,
        dueDate: null,
        hasDueTime: false,
        clock: DateTime(2026, 12, 10, 23, 30),
      );

      expect(result?.date, DateTime(2026, 12, 11, 0, 30));
      expect(result?.hasTime, isTrue);
    });

    testWidgets('a dated list keeps its day when picking a time', (
      tester,
    ) async {
      final result = await pickTime(
        tester,
        dueDate: DateTime(2026, 12, 15),
        hasDueTime: false,
        clock: DateTime(2026, 12, 10, 23, 30),
      );

      expect(result?.date, DateTime(2026, 12, 15, 9));
      expect(result?.hasTime, isTrue);
    });

    Future<DueDateSelection?> pickQuickDay(
      WidgetTester tester, {
      required String optionKey,
      required DateTime? dueDate,
      required bool hasDueTime,
      required DateTime clock,
    }) async {
      DueDateSelection? selection;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                selection = await showDueDateSheet(
                  context: context,
                  dueDate: dueDate,
                  hasDueTime: hasDueTime,
                  clock: () => clock,
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(Key(optionKey)));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key(optionKey)));
      await tester.pumpAndSettle();
      return selection;
    }

    testWidgets('Today with a passed time rolls it to tomorrow', (
      tester,
    ) async {
      final result = await pickQuickDay(
        tester,
        optionKey: 'dueSheetToday',
        dueDate: DateTime(2026, 12, 15, 9),
        hasDueTime: true,
        clock: DateTime(2026, 12, 15, 15),
      );

      expect(result?.date, DateTime(2026, 12, 16, 9));
      expect(result?.hasTime, isTrue);
    });

    testWidgets('Today with a future time keeps it', (tester) async {
      final result = await pickQuickDay(
        tester,
        optionKey: 'dueSheetToday',
        dueDate: DateTime(2026, 12, 15, 9),
        hasDueTime: true,
        clock: DateTime(2026, 12, 15, 8),
      );

      expect(result?.date, DateTime(2026, 12, 15, 9));
      expect(result?.hasTime, isTrue);
    });

    testWidgets('a passed time on another day stays on that day', (
      tester,
    ) async {
      final result = await pickQuickDay(
        tester,
        optionKey: 'dueSheetTomorrow',
        dueDate: DateTime(2026, 12, 15, 9),
        hasDueTime: true,
        clock: DateTime(2026, 12, 15, 15),
      );

      expect(result?.date, DateTime(2026, 12, 16, 9));
      expect(result?.hasTime, isTrue);
    });
  });
}
