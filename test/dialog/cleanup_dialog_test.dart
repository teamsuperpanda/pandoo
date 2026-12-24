import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/clean_dialog.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  group('CleanDialog', () {
    testWidgets('renders dialog', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const CleanDialog()));
      await tester.pumpAndSettle();

      expect(find.text('Archive Completed Items'), findsOneWidget);
      expect(
        find.text('Archive all completed items from this list?'),
        findsOneWidget,
      );
      expect(find.text('Cancel'), findsOneWidget);
      expect(find.text('Archive'), findsOneWidget);
    });

    testWidgets('uses text actions with error colour for archive', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const CleanDialog()));
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(FilledButton),
        ),
        findsNothing,
      );
      expect(find.byType(TextButton), findsNWidgets(2));
      final context = tester.element(find.byType(CleanDialog));
      final errorColor = Theme.of(context).colorScheme.error;
      expect(dialogActionForegroundColor(tester, 'Archive'), errorColor);
      expect(dialogActionForegroundColor(tester, 'Cancel'), isNull);
    });

    testWidgets('returns true when archive is pressed', (tester) async {
      bool? result;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showDialog<bool>(
                  context: context,
                  builder: (context) => const CleanDialog(),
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

      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();

      expect(result, isTrue);
    });

    testWidgets('returns false when cancel is pressed', (tester) async {
      bool? result;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showDialog<bool>(
                  context: context,
                  builder: (context) => const CleanDialog(),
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

      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(result, isFalse);
    });
  });
}
