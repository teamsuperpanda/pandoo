import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/tag_list_screen.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

void main() {
  group('TagListScreen', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpTags(WidgetTester tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const TagListScreen()));
      await tester.pumpAndSettle();
    }

    testWidgets('lists every tag with its item count across all lists', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', tags: const ['work', 'home']),
            TodoItem(text: 'Bread', tags: const ['work']),
            // Archived items leave the counts.
            TodoItem(text: 'Eggs', tags: const ['work'], isArchived: true),
          ],
        ),
      );
      await mockBox.putList(
        MockBox.createMockList(
          'Chores',
          1,
          items: [
            TodoItem(text: 'Vacuum', tags: const ['home']),
          ],
        ),
      );
      await pumpTags(tester);

      expect(find.byKey(const Key('tagTile-home')), findsOneWidget);
      expect(find.byKey(const Key('tagTile-work')), findsOneWidget);
      expect(find.text('home'), findsOneWidget);
      expect(find.text('2 items'), findsNWidgets(2));
    });

    testWidgets('shows an empty state when nothing is tagged', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpTags(tester);

      expect(find.byKey(const Key('noTagsYet')), findsOneWidget);
      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('No tags yet'), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('tapping a tag opens the items carrying it', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk', tags: const ['work']),
            TodoItem(id: 'bread', text: 'Bread', tags: const ['home']),
            TodoItem(
              id: 'eggs',
              text: 'Eggs',
              tags: const ['work'],
              isArchived: true,
            ),
          ],
        ),
      );
      await pumpTags(tester);

      await tester.tap(find.byKey(const Key('tagTile-work')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('taggedItem-milk')), findsOneWidget);
      expect(find.byKey(const Key('taggedItem-bread')), findsNothing);
      expect(find.byKey(const Key('taggedItem-eggs')), findsNothing);
    });

    testWidgets('a tagged item opens its list', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk', tags: const ['work']),
          ],
        ),
      );
      await pumpTags(tester);

      await tester.tap(find.byKey(const Key('tagTile-work')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('taggedItem-milk')));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.byKey(const Key('tagFilter-work')), findsOneWidget);
    });
  });
}
