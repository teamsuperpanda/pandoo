import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/whats_new_dialog.dart';
import 'package:pandoo/models/changelog_entry.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  group('WhatsNewDialog', () {
    testWidgets('renders the bundled release highlights', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const WhatsNewDialog()));
      await tester.pumpAndSettle();

      expect(find.text("What's new"), findsOneWidget);
      expect(find.text('Version 3.0.0'), findsOneWidget);
      expect(find.text('Lists and tasks'), findsOneWidget);
      expect(
        find.text(
          'Multiple lists with pinning, drag reordering, rename and delete.',
        ),
        findsOneWidget,
      );
      expect(find.text('Close'), findsOneWidget);
    });

    testWidgets('renders versions newest first with groups and items', (
      tester,
    ) async {
      const entries = [
        ChangelogEntry(
          version: '2.1.0',
          groups: [
            ChangelogGroup(title: 'Features', items: ['Newest item']),
          ],
        ),
        ChangelogEntry(
          version: '2.0.0',
          groups: [
            ChangelogGroup(title: 'Bug fixes', items: ['Older item']),
          ],
        ),
      ];

      await tester.pumpWidget(
        wrapWithMaterialApp(const WhatsNewDialog(entries: entries)),
      );
      await tester.pumpAndSettle();

      expect(find.text('Version 2.1.0'), findsOneWidget);
      expect(find.text('Version 2.0.0'), findsOneWidget);
      expect(find.text('Features'), findsOneWidget);
      expect(find.text('Bug fixes'), findsOneWidget);
      expect(find.text('Newest item'), findsOneWidget);
      expect(find.text('Older item'), findsOneWidget);

      final newest = tester.getTopLeft(find.text('Version 2.1.0')).dy;
      final older = tester.getTopLeft(find.text('Version 2.0.0')).dy;
      expect(newest, lessThan(older));
    });

    testWidgets('handles an empty changelog', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const WhatsNewDialog(entries: [])),
      );
      await tester.pumpAndSettle();

      expect(find.text("What's new"), findsOneWidget);
      expect(find.text('Close'), findsOneWidget);
      expect(find.byType(SingleChildScrollView), findsOneWidget);
    });

    testWidgets('close button pops the dialog', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (context) => const WhatsNewDialog(),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      expect(find.byType(WhatsNewDialog), findsOneWidget);

      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.byType(WhatsNewDialog), findsNothing);
    });
  });
}
