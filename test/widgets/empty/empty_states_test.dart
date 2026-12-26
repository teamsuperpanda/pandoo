import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  group('HomeEmptyState', () {
    testWidgets('shows only the muted message and glyph, like Fox', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeEmptyState()));

      expect(find.byIcon(Icons.checklist_rounded), findsOneWidget);
      expect(find.text('No lists yet...'), findsOneWidget);
      expect(find.text('Create a list to get started.'), findsNothing);
      expect(find.byType(Image), findsNothing);
      expect(find.byType(FilledButton), findsNothing);
      expect(find.text('Create a list'), findsNothing);
    });
  });

  group('EmptyListState', () {
    testWidgets('shows an empty message and an add action', (tester) async {
      var added = 0;

      await tester.pumpWidget(
        wrapWithMaterialApp(EmptyListState(onAddItem: () => added++)),
      );

      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('Nothing here yet'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Add an item'));
      expect(added, 1);
    });
  });

  group('AllArchivedState', () {
    testWidgets('shows the archived message and opens the archive', (
      tester,
    ) async {
      var opened = 0;

      await tester.pumpWidget(
        wrapWithMaterialApp(AllArchivedState(onViewArchive: () => opened++)),
      );

      expect(find.text('All items archived'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Show archived'));
      expect(opened, 1);
    });
  });

  group('NoResultsState', () {
    testWidgets('shows the query and clears it from the action', (
      tester,
    ) async {
      var cleared = 0;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          NoResultsState(query: 'milk', onClearSearch: () => cleared++),
        ),
      );

      expect(find.text('No results'), findsOneWidget);
      expect(find.text('No items match "milk"'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Clear search'));
      expect(cleared, 1);
    });
  });
}
