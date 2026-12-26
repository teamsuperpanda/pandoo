import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/global_search.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

/// Longer than the search debounce, so the field has committed its query.
Future<void> _type(WidgetTester tester, String query) async {
  await tester.enterText(find.byKey(const Key('globalSearchField')), query);
  await tester.pump(const Duration(milliseconds: 200));
}

void main() {
  group('GlobalSearchScreen', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    testWidgets('groups results by list and opens the tapped item', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );
      await mockBox.putList(MockBox.createMockList('Milk run', 1));

      await tester.pumpWidget(wrapWithMaterialApp(const GlobalSearchScreen()));
      await _type(tester, 'milk');

      expect(find.text('Milk run'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);

      await tester.tap(find.text('Milk'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
    });

    testWidgets('searches once typing pauses', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const GlobalSearchScreen()));
      await tester.enterText(
        find.byKey(const Key('globalSearchField')),
        'milk',
      );
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('Milk'), findsNothing);

      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Milk'), findsOneWidget);
    });

    testWidgets('hides archived items until the toggle is on', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Pantry',
          0,
          items: [
            TodoItem(text: 'Olive oil', isArchived: true),
            TodoItem(text: 'Rice'),
          ],
        ),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const GlobalSearchScreen()));
      await _type(tester, 'olive');

      expect(find.text('Olive oil'), findsNothing);
      expect(find.text('Show archived'), findsOneWidget);

      await tester.tap(find.byKey(const Key('includeArchivedToggle')));
      await tester.pump();

      expect(find.text('Olive oil'), findsOneWidget);
    });

    testWidgets('opens an archived result with the toggle on', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Pantry',
          0,
          items: [
            TodoItem(text: 'Rice'),
            TodoItem(text: 'Retired note', isArchived: true),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const GlobalSearchScreen()));
      await _type(tester, 'retired');
      await tester.tap(find.byKey(const Key('includeArchivedToggle')));
      await tester.pump();

      await tester.tap(find.text('Retired note'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Retired note'), findsOneWidget);
    });

    testWidgets('scrolls a deeply buried result into view', (tester) async {
      const target = 'Deep needle';
      await mockBox.putList(
        MockBox.createMockList(
          'Long list',
          0,
          items: [
            for (var index = 0; index < 150; index++)
              TodoItem(
                text: index == 120
                    ? target
                    : 'Item $index with a description long enough to wrap '
                          'onto another line in a narrow view',
              ),
          ],
        ),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const GlobalSearchScreen()));
      await _type(tester, 'needle');

      await tester.tap(find.text(target));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      final tile = find.text(target);
      expect(tile, findsOneWidget);
      final screen = tester.getRect(find.byType(DetailScreen));
      final rect = tester.getRect(tile);
      expect(rect.top, greaterThanOrEqualTo(screen.top));
      expect(rect.bottom, lessThanOrEqualTo(screen.bottom));
    });

    testWidgets('highlights matches with a soft tertiaryContainer wash', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Groceries', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(
          const GlobalSearchScreen(),
          theme: AppTheme.light(),
        ),
      );
      await _type(tester, 'milk');

      final text = tester.widget<Text>(
        find
            .byWidgetPredicate(
              (widget) =>
                  widget is Text && widget.textSpan?.toPlainText() == 'Milk',
            )
            .first,
      );
      final spans = (text.textSpan! as TextSpan).children!.cast<TextSpan>();
      final highlighted = spans.firstWhere((span) => span.text == 'Milk');
      final scheme = AppTheme.light().colorScheme;

      expect(
        highlighted.style?.backgroundColor,
        scheme.tertiaryContainer.withValues(alpha: 0.5),
      );
      expect(highlighted.style?.fontWeight, isNot(FontWeight.bold));
      expect(highlighted.style?.color, isNull);
    });
  });
}
