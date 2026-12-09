import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/global_search.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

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
      await tester.enterText(
        find.byKey(const Key('globalSearchField')),
        'milk',
      );
      await tester.pump();

      expect(find.text('Milk run'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);

      await tester.tap(find.text('Milk'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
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
      await tester.enterText(
        find.byKey(const Key('globalSearchField')),
        'olive',
      );
      await tester.pump();

      expect(find.text('Olive oil'), findsNothing);

      await tester.tap(find.byKey(const Key('includeArchivedToggle')));
      await tester.pump();

      expect(find.text('Olive oil'), findsOneWidget);
    });
  });
}
