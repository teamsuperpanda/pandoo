import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/tags.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/archive_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

/// Opens the inline editor through the row's 3-dot menu.
Future<void> openItemEditor(WidgetTester tester, String title) async {
  final tile = find
      .ancestor(of: find.text(title), matching: find.byType(ListTile))
      .first;
  final menu = find.descendant(
    of: tile,
    matching: find.byWidgetPredicate(
      (widget) => widget is PopupMenuButton<String>,
    ),
  );
  await tester.tap(menu.first);
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(PopupMenuItem<String>, 'Edit'));
  await tester.pumpAndSettle();
}

/// Whether any row inside the list is mid insert or remove animation.
bool _hasFadingRow(WidgetTester tester) {
  final fades = tester.widgetList<FadeTransition>(
    find.descendant(
      of: find.byType(AnimatedList),
      matching: find.byType(FadeTransition),
    ),
  );
  return fades.any((fade) => fade.opacity.value < 1 && fade.opacity.value > 0);
}

List<String?> _tileTitles(WidgetTester tester) {
  return tester
      .widgetList<Text>(
        find.descendant(of: find.byType(ListTile), matching: find.byType(Text)),
      )
      .map((text) => text.data)
      .toList();
}

Widget _wrapWithReducedMotion(Widget child) {
  return MaterialApp(
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(disableAnimations: true),
        child: Material(child: child),
      ),
    ),
  );
}

void main() {
  group('DetailScreen Widget', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    testWidgets('renders list title in app bar', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
    });

    testWidgets('a coloured list shows no badge in the app bar', (
      tester,
    ) async {
      await mockBox.putList(
        ListModel(name: 'Shopping', order: 0, color: 0xFF2196F3),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.byIcon(Icons.shopping_cart_outlined), findsNothing);
    });

    testWidgets('announces the list name as the screen heading', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final title = tester.getSemantics(
        find.bySemanticsLabel('Rename List: Shopping'),
      );
      expect(title.hasFlag(SemanticsFlag.isHeader), isTrue);
      handle.dispose();
    });

    testWidgets('shows back button', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });

    testWidgets('renders todo items', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
    });

    testWidgets('groups items stably by completion', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Completed first', isCompleted: true),
            TodoItem(text: 'Incomplete first'),
            TodoItem(text: 'Completed second', isCompleted: true),
            TodoItem(text: 'Incomplete second'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final titles = tester
          .widgetList<Text>(
            find.descendant(
              of: find.byType(ListTile),
              matching: find.byType(Text),
            ),
          )
          .map((text) => text.data)
          .toList();

      expect(titles, [
        'Incomplete first',
        'Incomplete second',
        'Completed first',
        'Completed second',
      ]);
    });

    testWidgets('renders add item widget', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.add), findsOneWidget);
    });

    testWidgets('offers clean completed in the overflow menu', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', isCompleted: true),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.cleaning_services_rounded), findsNothing);

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.cleaning_services_rounded), findsOneWidget);
      final item = tester.widget<PopupMenuItem<void>>(
        find.widgetWithText(PopupMenuItem<void>, 'Clean Items'),
      );
      expect(item.enabled, isTrue);
    });

    testWidgets('disables clean completed when nothing is completed', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Bread')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();

      final item = tester.widget<PopupMenuItem<void>>(
        find.widgetWithText(PopupMenuItem<void>, 'Clean Items'),
      );
      expect(item.enabled, isFalse);
    });

    testWidgets('renders search field', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    testWidgets('search filters todo items', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
            TodoItem(text: 'Almond Milk'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('searchField')), 'Milk');
      await tester.pumpAndSettle();

      // Milk appears in both search field and list item
      expect(find.text('Milk'), findsNWidgets(2));
      expect(find.text('Almond Milk'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);
    });

    testWidgets('search is case insensitive', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('searchField')), 'milk');
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);
    });

    testWidgets('clearing search restores all items', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('searchField')), 'Milk');
      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsNothing);

      await tester.tap(find.byIcon(Icons.clear));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
    });

    testWidgets('shows the empty list state without an add button', (
      tester,
    ) async {
      await mockBox.put('Shopping', MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EmptyListState), findsOneWidget);
      expect(find.text('Nothing here yet'), findsOneWidget);
      expect(find.byType(FilledButton), findsNothing);
      expect(find.byKey(const Key('addItemField')), findsOneWidget);
    });

    testWidgets('shows the all-archived state and opens the archive', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', isArchived: true),
            TodoItem(text: 'Bread', isCompleted: true, isArchived: true),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byType(AllArchivedState), findsOneWidget);
      expect(find.byType(EmptyListState), findsNothing);
      expect(find.text('All items archived'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Show archived'));
      await tester.pumpAndSettle();

      expect(find.byType(ArchiveScreen), findsOneWidget);
    });

    testWidgets('shows the no-results state with the query and clears it', (
      tester,
    ) async {
      await mockBox.put(
        'Shopping',
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('searchField')), 'zzz');
      await tester.pumpAndSettle();

      expect(find.byType(NoResultsState), findsOneWidget);
      expect(find.text('No items match "zzz"'), findsOneWidget);

      await tester.tap(find.widgetWithText(FilledButton, 'Clear search'));
      await tester.pumpAndSettle();

      expect(find.byType(NoResultsState), findsNothing);
      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
    });

    testWidgets('surfaces an add failure and keeps the typed text', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      mockBox.putError = StateError('write failed');

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, 'New item');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(find.text('New item'), findsOneWidget);
    });

    testWidgets('surfaces a toggle failure', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      mockBox.putError = StateError('write failed');

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
    });

    testWidgets('surfaces a swipe delete failure and keeps the row', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      mockBox.putError = StateError('write failed');

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(find.text('Milk'), findsOneWidget);
    });
    testWidgets('clean completed archives items and undo restores them', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Done one', isCompleted: true),
            TodoItem(text: 'Keep'),
            TodoItem(text: 'Done two', isCompleted: true),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<void>, 'Clean Items'));
      await tester.pumpAndSettle();
      expect(
        find.text('Archive all completed items from this list?'),
        findsOneWidget,
      );
      await tester.tap(find.widgetWithText(TextButton, 'Archive'));
      await tester.pumpAndSettle();

      expect(find.text('Completed items archived'), findsOneWidget);
      expect(find.text('Show archived'), findsOneWidget);
      final archived = StorageService().getList('Shopping')!.items;
      expect(archived.map((i) => i.text), ['Done one', 'Keep', 'Done two']);
      expect(archived.where((i) => i.isArchived).map((i) => i.text), [
        'Done one',
        'Done two',
      ]);
      expect(find.text('Done one'), findsNothing);

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      final cleanItem = tester.widget<PopupMenuItem<void>>(
        find.widgetWithText(PopupMenuItem<void>, 'Clean Items'),
      );
      expect(cleanItem.enabled, isFalse);
      await tester.tapAt(const Offset(10, 10));
      await tester.pumpAndSettle();

      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      final restored = StorageService().getList('Shopping')!.items;
      expect(restored.any((i) => i.isArchived), isFalse);
      expect(find.text('Done one'), findsOneWidget);
      expect(find.text('Done two'), findsOneWidget);
    });

    testWidgets('the archived snackbar opens the archive screen', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Done one', isCompleted: true)],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<void>, 'Clean Items'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Archive'));
      await tester.pumpAndSettle();

      await tester.tap(
        find.descendant(
          of: find.byType(SnackBar),
          matching: find.text('Show archived'),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ArchiveScreen), findsOneWidget);
      expect(find.text('Done one'), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('the archived snackbar fits at 320dp and a 2x text scale', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);

      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Done one', isCompleted: true),
            TodoItem(text: 'Keep'),
          ],
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('de'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(2)),
              child: const Material(child: DetailScreen(listTitle: 'Shopping')),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(
          PopupMenuItem<void>,
          'Erledigte Einträge Archivieren',
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      await tester.tap(find.widgetWithText(TextButton, 'Archiv'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Erledigte Einträge archiviert'), findsOneWidget);
      expect(find.text('Archivierte anzeigen'), findsOneWidget);
      expect(find.text('Rückgängig'), findsOneWidget);

      await tester.tap(find.text('Archivierte anzeigen'));
      await tester.pumpAndSettle();

      expect(find.byType(ArchiveScreen), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'the archived snackbar action is ignored after the screen is popped',
      (tester) async {
        await mockBox.putList(
          MockBox.createMockList(
            'Shopping',
            0,
            items: [TodoItem(text: 'Done one', isCompleted: true)],
          ),
        );

        await tester.pumpWidget(
          wrapWithMaterialApp(
            Builder(
              builder: (context) => Scaffold(
                body: TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (context) =>
                          const DetailScreen(listTitle: 'Shopping'),
                    ),
                  ),
                  child: const Text('Open'),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('Open'));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(const Key('detailOverflowButton')));
        await tester.pumpAndSettle();
        await tester.tap(
          find.widgetWithText(PopupMenuItem<void>, 'Clean Items'),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.widgetWithText(TextButton, 'Archive'));
        await tester.pumpAndSettle();

        await tester.tap(find.byIcon(Icons.arrow_back));
        await tester.pumpAndSettle();

        expect(find.text('Show archived'), findsOneWidget);
        await tester.tap(find.text('Show archived'));
        await tester.pumpAndSettle();

        expect(tester.takeException(), isNull);
        expect(find.byType(ArchiveScreen), findsNothing);
      },
    );

    testWidgets('archived items are hidden from the list and search', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(
              text: 'Archived milk',
              isCompleted: true,
              isArchived: true,
            ),
            TodoItem(text: 'Milk'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Archived milk'), findsNothing);

      await tester.enterText(find.byKey(const Key('searchField')), 'milk');
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Archived milk'), findsNothing);
    });

    testWidgets('the menu opens the archive screen', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Archive'));
      await tester.pumpAndSettle();

      expect(find.byType(ArchiveScreen), findsOneWidget);
    });

    testWidgets('swipe left deletes an item', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsNothing);
      expect(StorageService().getList('Shopping')!.items.map((i) => i.text), [
        'Bread',
      ]);
    });

    testWidgets('swipe delete offers undo and restores the item', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsNothing);
      expect(find.text('Item deleted'), findsOneWidget);

      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items.map((i) => i.text), [
        'Milk',
        'Bread',
      ]);
      expect(find.text('Milk'), findsOneWidget);
      expect(
        StorageService().getList('Shopping')!.items.map((item) => item.text),
        ['Milk', 'Bread'],
      );
    });

    testWidgets('undo works while a search filter is active', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('searchField')), 'Milk');
      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsNothing);

      final milkTile = find.descendant(
        of: find.byType(ListTile),
        matching: find.text('Milk'),
      );
      await tester.drag(milkTile, const Offset(-500, 0));
      await tester.pumpAndSettle();
      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      expect(
        find.descendant(of: find.byType(ListTile), matching: find.text('Milk')),
        findsOneWidget,
      );
    });

    testWidgets('exposes completion on the checkbox, not a button', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread', isCompleted: true),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      SemanticsNode checkbox(String title) => tester.getSemantics(
        find.descendant(
          of: find.widgetWithText(ListTile, title),
          matching: find.byType(Checkbox),
        ),
      );

      final incomplete = checkbox('Milk');
      expect(incomplete.hasFlag(SemanticsFlag.hasCheckedState), isTrue);
      expect(incomplete.hasFlag(SemanticsFlag.isChecked), isFalse);
      expect(incomplete.hasFlag(SemanticsFlag.isButton), isFalse);
      expect(
        incomplete.getSemanticsData().hasAction(SemanticsAction.tap),
        isTrue,
      );
      expect(incomplete.getSemanticsData().label, 'Incomplete: Milk');

      final completed = checkbox('Bread');
      expect(completed.hasFlag(SemanticsFlag.hasCheckedState), isTrue);
      expect(completed.hasFlag(SemanticsFlag.isChecked), isTrue);
      expect(completed.getSemanticsData().label, 'Completed: Bread');

      final rows = tester.getSemantics(
        find.ancestor(
          of: find.descendant(
            of: find.widgetWithText(ListTile, 'Milk'),
            matching: find.byType(Checkbox),
          ),
          matching: find.bySemanticsLabel('Incomplete: Milk'),
        ),
      );
      expect(rows.hasFlag(SemanticsFlag.hasCheckedState), isFalse);
      expect(rows.getSemanticsData().hasAction(SemanticsAction.tap), isTrue);
      expect(
        rows.getSemanticsData().hasAction(SemanticsAction.longPress),
        isFalse,
      );
      handle.dispose();
    });

    testWidgets('a screen-reader tap opens the editor without completing', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final row = tester.getSemantics(
        find.ancestor(
          of: find.byType(Checkbox),
          matching: find.bySemanticsLabel('Incomplete: Milk'),
        ),
      );
      tester.binding.pipelineOwner.semanticsOwner!.performAction(
        row.id,
        SemanticsAction.tap,
      );
      await tester.pumpAndSettle();

      expect(find.byKey(Key('editItemField-${item.id}')), findsOneWidget);
      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
      handle.dispose();
    });

    testWidgets('tapping a row does not open anything', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Milk'));
      await tester.pumpAndSettle();

      expect(find.byKey(Key('editItemField-${item.id}')), findsNothing);
      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
    });

    testWidgets('the row menu Edit opens the editor without completing', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await openItemEditor(tester, 'Milk');

      expect(find.byKey(Key('editItemField-${item.id}')), findsOneWidget);
      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
    });

    testWidgets('tapping the checkbox still toggles completion', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isTrue,
      );
    });

    testWidgets('editing from the row menu cancels and keeps the item', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milc');
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            item,
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await openItemEditor(tester, 'Milc');

      final editField = find.byKey(Key('editItemField-${item.id}'));
      expect(editField, findsOneWidget);

      await tester.enterText(editField, 'Milk');
      await tester.tap(find.byTooltip('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Milc'), findsOneWidget);
      expect(
        find.descendant(of: find.byType(ListTile), matching: find.text('Milk')),
        findsNothing,
      );
      expect(StorageService().getList('Shopping')!.items.first.text, 'Milc');
    });

    testWidgets('editing an item saves the text and keeps completion', (
      tester,
    ) async {
      final item = TodoItem(
        text: 'Milc',
        isCompleted: true,
        completedAt: DateTime.utc(2026, 1, 2),
      );
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await openItemEditor(tester, 'Milc');

      expect(find.byIcon(Icons.save), findsOneWidget);
      expect(find.byIcon(Icons.check), findsNothing);

      await tester.enterText(
        find.byKey(Key('editItemField-${item.id}')),
        '  Milk  ',
      );
      await tester.tap(find.byTooltip('Save'));
      await tester.pumpAndSettle();

      final saved = StorageService().getList('Shopping')!.items.single;
      expect(saved.text, 'Milk');
      expect(saved.id, item.id);
      expect(saved.isCompleted, isTrue);
      expect(saved.completedAt, DateTime.utc(2026, 1, 2));
      expect(
        find.descendant(of: find.byType(ListTile), matching: find.text('Milk')),
        findsOneWidget,
      );
    });

    testWidgets('saving an edit offers undo that restores the previous text', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milc', isCompleted: true);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await openItemEditor(tester, 'Milc');
      await tester.enterText(
        find.byKey(Key('editItemField-${item.id}')),
        'Milk',
      );
      await tester.tap(find.byTooltip('Save'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items.single.text, 'Milk');

      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      final restored = StorageService().getList('Shopping')!.items.single;
      expect(restored.text, 'Milc');
      expect(restored.isCompleted, isTrue);
      expect(
        find.descendant(of: find.byType(ListTile), matching: find.text('Milc')),
        findsOneWidget,
      );
    });

    testWidgets('exports the list as CSV from the overflow menu', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      final exported = <ListModel>[];
      final shared = <File>[];
      await tester.pumpWidget(
        wrapWithMaterialApp(
          DetailScreen(
            listTitle: 'Shopping',
            exportCsv: (list) async {
              exported.add(list);
              return File('/tmp/pandoo-Shopping.csv');
            },
            shareCsv: (file) async => shared.add(file),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Export CSV'));
      await tester.pumpAndSettle();

      expect(exported.single.items.single.text, 'Milk');
      expect(shared.single.path, '/tmp/pandoo-Shopping.csv');
      expect(find.textContaining('Saved to'), findsOneWidget);
    });

    testWidgets('reports a share failure without blaming the write', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(
          DetailScreen(
            listTitle: 'Shopping',
            exportCsv: (list) async => File('/tmp/pandoo-Shopping.csv'),
            shareCsv: (file) async => throw StateError('share failed'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Export CSV'));
      await tester.pumpAndSettle();

      expect(
        find.text('The file could not be shared. Try again.'),
        findsOneWidget,
      );
      expect(
        find.text('The file could not be written. Try again.'),
        findsNothing,
      );
    });

    testWidgets('reports a write failure', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(
          DetailScreen(
            listTitle: 'Shopping',
            exportCsv: (list) async => throw StateError('write failed'),
            shareCsv: (file) async {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Export CSV'));
      await tester.pumpAndSettle();

      expect(
        find.text('The file could not be written. Try again.'),
        findsOneWidget,
      );
    });

    testWidgets('checking a row writes completion immediately', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
            TodoItem(text: 'Done', isCompleted: true),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
      expect(_tileTitles(tester), ['Milk', 'Bread', 'Done']);

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Milk'),
        matching: find.byType(Checkbox),
      );
      await tester.tap(checkbox);
      await tester.pump();

      expect(
        StorageService().getList('Shopping')!.items.first.isCompleted,
        isTrue,
      );

      await tester.pumpAndSettle();

      final title = tester
          .widgetList<AnimatedDefaultTextStyle>(
            find.ancestor(
              of: find.text('Milk'),
              matching: find.byType(AnimatedDefaultTextStyle),
            ),
          )
          .first;
      expect(title.style.decoration, TextDecoration.lineThrough);
      expect(_tileTitles(tester), ['Bread', 'Milk', 'Done']);
    });

    testWidgets('two checkbox taps before a rebuild toggle back', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(Checkbox));
      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
    });

    testWidgets('a second tap during a slow completion write toggles back', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      final gate = Completer<void>();
      mockBox.putGate = gate;

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );

      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      gate.complete();
      mockBox.putGate = null;
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
    });

    testWidgets('three taps during a slow completion write keep tap parity', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      final gate = Completer<void>();
      mockBox.putGate = gate;

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      await tester.tap(find.byType(Checkbox));
      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      gate.complete();
      mockBox.putGate = null;
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isTrue,
      );
    });

    testWidgets('toggling the last row twice clears the check and strike', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Bread'),
        matching: find.byType(Checkbox),
      );
      final title = find.ancestor(
        of: find.text('Bread'),
        matching: find.byType(AnimatedDefaultTextStyle),
      );

      // The last row keeps its slot when it completes, so nothing else moves.
      await tester.tap(checkbox);
      await tester.pumpAndSettle();
      expect(
        StorageService().getList('Shopping')!.items.last.isCompleted,
        isTrue,
      );
      expect(tester.widget<Checkbox>(checkbox).value, isTrue);
      expect(
        tester.widget<AnimatedDefaultTextStyle>(title.first).style.decoration,
        TextDecoration.lineThrough,
      );

      await tester.tap(checkbox);
      await tester.pumpAndSettle();
      expect(
        StorageService().getList('Shopping')!.items.last.isCompleted,
        isFalse,
      );
      expect(tester.widget<Checkbox>(checkbox).value, isFalse);
      expect(
        tester.widget<AnimatedDefaultTextStyle>(title.first).style.decoration,
        TextDecoration.none,
      );
      expect(_tileTitles(tester), ['Milk', 'Bread']);
    });

    testWidgets('adding an item animates it in', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('addItemField')), 'Bread');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));

      expect(find.text('Bread'), findsOneWidget);
      expect(_hasFadingRow(tester), isTrue);

      await tester.pumpAndSettle();
      expect(find.text('Bread'), findsOneWidget);
      expect(_hasFadingRow(tester), isFalse);
    });

    testWidgets('keeps the add field focused for quick consecutive adds', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final field = find.byKey(const Key('addItemField'));
      await tester.enterText(field, 'Bread');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('Bread'), findsOneWidget);
      expect(tester.widget<TextField>(field).focusNode?.hasFocus, isTrue);

      await tester.enterText(field, 'Eggs');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Eggs'), findsOneWidget);
      expect(tester.widget<TextField>(field).focusNode?.hasFocus, isTrue);
    });

    testWidgets('deleting an item animates it out', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      var fading = false;
      for (var frame = 0; frame < 40 && !fading; frame++) {
        await tester.pump(const Duration(milliseconds: 20));
        fading =
            _hasFadingRow(tester) && find.text('Milk').evaluate().isNotEmpty;
      }

      expect(fading, isTrue);
      await tester.pumpAndSettle();
      expect(find.text('Milk'), findsNothing);
      expect(StorageService().getList('Shopping')!.items.single.text, 'Bread');
    });

    testWidgets('reduce motion skips the completion delay', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
            TodoItem(text: 'Done', isCompleted: true),
          ],
        ),
      );

      await tester.pumpWidget(
        _wrapWithReducedMotion(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Milk'),
        matching: find.byType(Checkbox),
      );
      await tester.tap(checkbox);
      await tester.pump();
      await tester.pump();

      // No animation clock advanced, yet the write already happened.
      expect(
        StorageService().getList('Shopping')!.items.first.isCompleted,
        isTrue,
      );
      await tester.pumpAndSettle();
      expect(_tileTitles(tester), ['Bread', 'Milk', 'Done']);
    });

    testWidgets('reduce motion skips the add animation', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );

      await tester.pumpWidget(
        _wrapWithReducedMotion(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('addItemField')), 'Bread');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
      await tester.pump();

      expect(find.text('Bread'), findsOneWidget);
      expect(_hasFadingRow(tester), isFalse);
    });

    testWidgets('overflow menu entries have leading icons', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();

      Finder menuIcon(String label, IconData icon) => find.descendant(
        of: find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate((widget) => widget is PopupMenuItem),
        ),
        matching: find.byIcon(icon),
      );

      expect(
        menuIcon('Due date', Icons.calendar_today_outlined),
        findsOneWidget,
      );
      expect(menuIcon('Sort by priority', Icons.flag_outlined), findsOneWidget);
      expect(find.text('Sort by due date'), findsNothing);
      expect(
        menuIcon('Export CSV', Icons.file_download_outlined),
        findsOneWidget,
      );
      expect(menuIcon('Tags', Icons.sell_outlined), findsOneWidget);
      expect(
        menuIcon('Clean Items', Icons.cleaning_services_rounded),
        findsOneWidget,
      );
      expect(menuIcon('Archive', Icons.archive_outlined), findsOneWidget);
    });
  });

  group('DetailScreen due dates', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    double rowTop(WidgetTester tester, String text) =>
        tester.getTopLeft(find.text(text)).dy;

    Future<void> openListDueDate(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<void>, 'Due date'));
      await tester.pumpAndSettle();
    }

    testWidgets('the overflow due date offers quick days and saves today', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await pumpDetail(tester);

      await openListDueDate(tester);

      expect(find.byKey(const Key('dueSheetToday')), findsOneWidget);
      expect(find.byKey(const Key('dueSheetTomorrow')), findsOneWidget);
      expect(find.byKey(const Key('dueSheetNextWeek')), findsOneWidget);
      expect(find.byKey(const Key('dueSheetPickDate')), findsOneWidget);
      expect(find.byKey(const Key('dueSheetPickTime')), findsOneWidget);

      await tester.tap(find.byKey(const Key('dueSheetToday')));
      await tester.pumpAndSettle();

      final today = DateTime.now();
      final saved = StorageService().getList('Shopping')!;
      expect(saved.dueDate, DateTime(today.year, today.month, today.day));
      expect(saved.hasDueTime, isFalse);
      expect(find.byKey(const Key('detailListDueDate')), findsOneWidget);
    });

    testWidgets('the date picker saves a date-only list due date', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await pumpDetail(tester);

      await openListDueDate(tester);
      await tester.ensureVisible(find.byKey(const Key('dueSheetPickDate')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetPickDate')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      final today = DateTime.now();
      final saved = StorageService().getList('Shopping')!;
      expect(saved.dueDate, DateTime(today.year, today.month, today.day));
      expect(saved.hasDueTime, isFalse);
    });

    testWidgets('the time picker keeps the day and adds the time', (
      tester,
    ) async {
      final today = DateTime.now();
      final due = DateTime(today.year, today.month, today.day, 14, 30);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, dueDate: due, hasDueTime: true),
      );
      await pumpDetail(tester);

      await openListDueDate(tester);
      await tester.ensureVisible(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      final saved = StorageService().getList('Shopping')!;
      expect(saved.dueDate, due);
      expect(saved.hasDueTime, isTrue);
    });

    testWidgets('clearing the date removes it from the screen', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          dueDate: DateTime(2026, 12, 9, 14, 30),
          hasDueTime: true,
        ),
      );
      await pumpDetail(tester);

      expect(find.byKey(const Key('detailListDueDate')), findsOneWidget);

      await openListDueDate(tester);
      await tester.ensureVisible(find.byKey(const Key('dueSheetClear')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetClear')));
      await tester.pumpAndSettle();

      final saved = StorageService().getList('Shopping')!;
      expect(saved.dueDate, isNull);
      expect(saved.hasDueTime, isFalse);
      expect(find.byKey(const Key('detailListDueDate')), findsNothing);
    });

    testWidgets('a failed write keeps the old list due date and reports it', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, dueDate: DateTime(2026, 12, 9)),
      );
      await pumpDetail(tester);
      mockBox.putError = StateError('disk full');

      await openListDueDate(tester);
      await tester.ensureVisible(find.byKey(const Key('dueSheetClear')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetClear')));
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(
        StorageService().getList('Shopping')!.dueDate,
        DateTime(2026, 12, 9),
      );
    });

    testWidgets('the list due date row fits at a large text scale', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          dueDate: DateTime(2026, 12, 9, 14, 30),
          hasDueTime: true,
        ),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(3)),
              child: const DetailScreen(listTitle: 'Shopping'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.byKey(const Key('detailListDueDate')), findsOneWidget);
    });

    testWidgets('a set priority shows a marker on the row', (tester) async {
      final urgent = TodoItem(text: 'Milk', priorityIndex: 3);
      final plain = TodoItem(text: 'Bread');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [urgent, plain]),
      );
      await pumpDetail(tester);

      expect(find.byKey(Key('priorityMarker-${urgent.id}')), findsOneWidget);
      expect(find.byKey(Key('priorityMarker-${plain.id}')), findsNothing);
    });

    testWidgets('the editor sets and clears a priority', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.tap(find.byKey(Key('priorityButton-${item.id}')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(CheckedPopupMenuItem<ItemPriority>, 'High'),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.priority,
        ItemPriority.high,
      );

      await tester.tap(find.byKey(Key('priorityButton-${item.id}')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(CheckedPopupMenuItem<ItemPriority>, 'None'),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.priority,
        ItemPriority.none,
      );
    });

    testWidgets('the menu sorts open items by priority', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Plain'),
            TodoItem(text: 'Urgent', priorityIndex: 3),
            TodoItem(text: 'Soon', priorityIndex: 2),
          ],
        ),
      );
      await pumpDetail(tester);

      expect(rowTop(tester, 'Plain'), lessThan(rowTop(tester, 'Urgent')));

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(PopupMenuItem<void>, 'Sort by priority'),
      );
      await tester.pumpAndSettle();

      expect(rowTop(tester, 'Urgent'), lessThan(rowTop(tester, 'Soon')));
      expect(rowTop(tester, 'Soon'), lessThan(rowTop(tester, 'Plain')));
    });

    testWidgets('priority chips filter the list and clear again', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Plain'),
            TodoItem(text: 'Urgent', priorityIndex: 3),
            TodoItem(text: 'Soon', priorityIndex: 2),
          ],
        ),
      );
      await pumpDetail(tester);

      // No chip for a priority the list does not hold.
      expect(find.byKey(const Key('priorityFilter-high')), findsOneWidget);
      expect(find.byKey(const Key('priorityFilter-medium')), findsOneWidget);
      expect(find.byKey(const Key('priorityFilter-low')), findsNothing);

      await tester.tap(find.byKey(const Key('priorityFilter-high')));
      await tester.pumpAndSettle();

      expect(find.text('Urgent'), findsOneWidget);
      expect(find.text('Soon'), findsNothing);
      expect(find.text('Plain'), findsNothing);

      await tester.tap(find.byKey(const Key('priorityFilter-high')));
      await tester.pumpAndSettle();

      expect(find.text('Plain'), findsOneWidget);
      expect(find.text('Soon'), findsOneWidget);
      expect(find.text('Urgent'), findsOneWidget);
    });

    testWidgets('adding an item clears the priority filter', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Urgent', priorityIndex: 3)],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('priorityFilter-high')));
      await tester.pumpAndSettle();
      expect(find.text('Urgent'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('addItemField')), 'Milk');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
    });

    testWidgets('a filter whose chip disappears is pruned', (tester) async {
      final urgent = TodoItem(text: 'Urgent', priorityIndex: 3);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [urgent]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('priorityFilter-high')));
      await tester.pumpAndSettle();
      expect(find.text('Urgent'), findsOneWidget);

      await StorageService().deleteItemFromList('Shopping', urgent.id);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('priorityFilter-high')), findsNothing);

      await StorageService().addItemToList('Shopping', 'Milk');
      final added = StorageService().getList('Shopping')!.items.single;
      await StorageService().setItemPriority(
        'Shopping',
        added.id,
        ItemPriority.high,
      );
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
    });

    testWidgets('the priority sort keeps manual order for equal priorities', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Medium first', priorityIndex: 2),
            TodoItem(text: 'Medium second', priorityIndex: 2, order: 1),
            TodoItem(text: 'High item', priorityIndex: 3, order: 2),
            TodoItem(text: 'Plain', order: 3),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(PopupMenuItem<void>, 'Sort by priority'),
      );
      await tester.pumpAndSettle();

      final order = ['High item', 'Medium first', 'Medium second', 'Plain'];
      for (var index = 1; index < order.length; index++) {
        expect(
          rowTop(tester, order[index - 1]),
          lessThan(rowTop(tester, order[index])),
        );
      }
    });

    testWidgets('chips are hidden when no item has a priority', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      expect(find.byType(FilterChip), findsNothing);
    });

    testWidgets('announces the priority with the row', (tester) async {
      final handle = tester.ensureSemantics();
      final item = TodoItem(text: 'Milk', priorityIndex: 3);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      expect(
        find.bySemanticsLabel('Incomplete: Milk, Priority High'),
        findsOneWidget,
      );
      handle.dispose();
    });
  });

  group('DetailScreen notes', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('the row hints at a note only when there is one', (
      tester,
    ) async {
      final noted = TodoItem(text: 'Milk', note: 'two\nlines');
      final plain = TodoItem(text: 'Bread');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [noted, plain]),
      );
      await pumpDetail(tester);

      expect(find.byKey(Key('noteToggle-${noted.id}')), findsOneWidget);
      expect(find.byKey(Key('noteToggle-${plain.id}')), findsNothing);
      expect(find.text('two\nlines'), findsNothing);
    });

    testWidgets('the note expands in the row and collapses again', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milk', note: 'two\nlines');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(Key('noteToggle-${item.id}')));
      await tester.pumpAndSettle();

      expect(find.text('two\nlines'), findsOneWidget);
      // The row keeps its title and checkbox; expanding must not complete it.
      expect(find.text('Milk'), findsOneWidget);
      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );

      await tester.tap(find.byKey(Key('noteToggle-${item.id}')));
      await tester.pumpAndSettle();

      expect(find.text('two\nlines'), findsNothing);
    });

    testWidgets('exposes the note toggle as a row semantics action', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      final item = TodoItem(text: 'Milk', note: 'two\nlines');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      final row = find.ancestor(
        of: find.byType(Checkbox),
        matching: find.bySemanticsLabel(RegExp('^Incomplete: Milk')),
      );
      List<String?> actionLabels() => tester
          .getSemantics(row)
          .getSemanticsData()
          .customSemanticsActionIds!
          .map((id) => CustomSemanticsAction.getAction(id)?.label)
          .toList();

      expect(actionLabels(), contains('Expand Note: two\nlines'));

      final node = tester.getSemantics(row);
      final data = node.getSemanticsData();
      final expandId = data.customSemanticsActionIds!.firstWhere(
        (id) =>
            CustomSemanticsAction.getAction(id)!.label?.startsWith('Expand') ??
            false,
      );
      tester.binding.pipelineOwner.semanticsOwner!.performAction(
        node.id,
        SemanticsAction.customAction,
        expandId,
      );
      await tester.pumpAndSettle();

      expect(find.text('two\nlines'), findsOneWidget);
      expect(actionLabels(), contains('Collapse Note: two\nlines'));
      handle.dispose();
    });

    testWidgets('an expanded note survives a list rebuild', (tester) async {
      final item = TodoItem(text: 'Milk', note: 'two\nlines');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(Key('noteToggle-${item.id}')));
      await tester.pumpAndSettle();
      expect(find.text('two\nlines'), findsOneWidget);

      // A search change remounts the rows, which used to drop the expansion.
      await tester.enterText(find.byKey(const Key('searchField')), 'Mil');
      await tester.pumpAndSettle();

      expect(find.text('two\nlines'), findsOneWidget);
    });

    testWidgets('the editor saves a note', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(Key('editNoteField-${item.id}')),
        'ask about\nMonday',
      );
      await tester.tap(find.byIcon(Icons.save));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.note,
        'ask about\nMonday',
      );
      expect(find.byKey(Key('editNoteField-${item.id}')), findsNothing);
      expect(find.byKey(Key('noteToggle-${item.id}')), findsOneWidget);
    });

    testWidgets('the editor offers an undo that restores the note', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milk', note: 'old note');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(Key('editNoteField-${item.id}')),
        'new note',
      );
      await tester.tap(find.byIcon(Icons.save));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.note,
        'new note',
      );

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.note,
        'old note',
      );
    });

    testWidgets('clearing the note in the editor removes it', (tester) async {
      final item = TodoItem(text: 'Milk', note: 'old note');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      expect(find.byKey(Key('editNoteField-${item.id}')), findsOneWidget);
      await tester.enterText(find.byKey(Key('editNoteField-${item.id}')), '');
      await tester.tap(find.byIcon(Icons.save));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items.single.note, isEmpty);
      expect(find.byKey(Key('noteToggle-${item.id}')), findsNothing);
    });

    testWidgets('search matches item text only and has no notes toggle', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Milk', note: 'buy oat milk')],
        ),
      );
      await pumpDetail(tester);

      expect(find.byKey(const Key('searchNotesToggle')), findsNothing);

      await tester.enterText(find.byKey(const Key('searchField')), 'oat');
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsNothing);
      expect(find.byType(NoResultsState), findsOneWidget);
    });
  });

  group('DetailScreen manual order', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    List<String?> titles(WidgetTester tester) => tester
        .widgetList<Text>(
          find.descendant(
            of: find.byType(ListTile),
            matching: find.byType(Text),
          ),
        )
        .map((text) => text.data)
        .toList();

    Future<void> dragOnto(
      WidgetTester tester,
      String draggedId,
      String targetText,
    ) async {
      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(ValueKey(draggedId)).first),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await gesture.moveBy(const Offset(0, 8));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text(targetText)));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();
    }

    testWidgets('rows follow the manual order, not the stored sequence', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'third', text: 'Third', order: 2),
            TodoItem(id: 'first', text: 'First'),
            TodoItem(id: 'second', text: 'Second', order: 1),
          ],
        ),
      );
      await pumpDetail(tester);

      expect(titles(tester), ['First', 'Second', 'Third']);
    });

    testWidgets('dragging a row down reaches the last position', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
            TodoItem(id: 'eggs', text: 'Eggs', order: 2),
          ],
        ),
      );
      await pumpDetail(tester);

      await dragOnto(tester, 'milk', 'Eggs');

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Bread', 'Eggs', 'Milk']);
      expect(items.map((item) => item.order), [0, 1, 2]);
      expect(titles(tester), ['Bread', 'Eggs', 'Milk']);
    });

    testWidgets('dragging a row up inserts it before the target', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
            TodoItem(id: 'eggs', text: 'Eggs', order: 2),
          ],
        ),
      );
      await pumpDetail(tester);

      await dragOnto(tester, 'eggs', 'Milk');

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Eggs', 'Milk', 'Bread']);
      expect(items.map((item) => item.order), [0, 1, 2]);
      expect(titles(tester), ['Eggs', 'Milk', 'Bread']);
    });

    testWidgets('dragging the handle reorders without a long press', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
          ],
        ),
      );
      await pumpDetail(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const Key('dragHandle-milk'))),
      );
      await tester.pump();
      await gesture.moveBy(const Offset(0, 8));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Bread')));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Bread', 'Milk']);
    });

    testWidgets('a drag cannot pull a completed row into the open section', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'done', text: 'Done', order: 1, isCompleted: true),
          ],
        ),
      );
      await pumpDetail(tester);

      await dragOnto(tester, 'done', 'Milk');

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Milk', 'Done']);
      expect(items.map((item) => item.order), [0, 1]);
      expect(titles(tester), ['Milk', 'Done']);
    });

    testWidgets('move actions stay inside the completed boundary', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'open_first', text: 'Open first'),
            TodoItem(id: 'open_last', text: 'Open last', order: 1),
            TodoItem(
              id: 'done_first',
              text: 'Done first',
              order: 2,
              isCompleted: true,
            ),
          ],
        ),
      );
      await pumpDetail(tester);

      Semantics handleFor(String id) => tester.widget<Semantics>(
        find
            .ancestor(
              of: find.byKey(Key('dragHandle-$id')),
              matching: find.byWidgetPredicate(
                (widget) =>
                    widget is Semantics &&
                    widget.properties.label == 'Drag to reorder',
              ),
            )
            .first,
      );
      Set<String?> moveLabels(String id) => {
        for (final action
            in handleFor(id).properties.customSemanticsActions?.keys ??
                const Iterable<CustomSemanticsAction>.empty())
          action.label,
      };

      expect(moveLabels('open_first'), {'Move down'});
      expect(moveLabels('open_last'), {'Move up'});
      expect(moveLabels('done_first'), isEmpty);

      await tester.tap(find.byKey(const Key('itemMenu-open_last')));
      await tester.pumpAndSettle();
      expect(find.text('Move up'), findsOneWidget);
      expect(find.text('Move down'), findsNothing);
      tester.state<NavigatorState>(find.byType(Navigator)).pop();
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('itemMenu-done_first')));
      await tester.pumpAndSettle();
      expect(find.text('Move up'), findsNothing);
      expect(find.text('Move down'), findsNothing);
    });

    testWidgets('completing a row keeps every manual order', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
            TodoItem(id: 'done', text: 'Done', order: 2, isCompleted: true),
          ],
        ),
      );
      await pumpDetail(tester);

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Milk'),
        matching: find.byType(Checkbox),
      );
      await tester.tap(checkbox);
      await tester.pumpAndSettle();

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.order), [0, 1, 2]);
      expect(titles(tester), ['Bread', 'Milk', 'Done']);
    });

    testWidgets('long pressing a row lifts it without opening the editor', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(id: 'milk', text: 'Milk')],
        ),
      );
      await pumpDetail(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('milk')).first),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await gesture.up();
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('editItemField-milk')), findsNothing);
      expect(find.text('Milk'), findsOneWidget);
    });

    testWidgets('rows are only draggable while manual order is active', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
          ],
        ),
      );
      await pumpDetail(tester);
      expect(find.byType(LongPressDraggable<String>), findsNWidgets(2));

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(PopupMenuItem<void>, 'Sort by priority'),
      );
      await tester.pumpAndSettle();

      expect(find.byType(LongPressDraggable<String>), findsNothing);
    });
  });

  group('DetailScreen tags', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('a tagged row shows compact tag chips', (tester) async {
      final tagged = TodoItem(text: 'Milk', tags: const ['work']);
      final plain = TodoItem(text: 'Bread');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [tagged, plain]),
      );
      await pumpDetail(tester);

      expect(find.byKey(Key('tagChip-${tagged.id}-work')), findsOneWidget);
      expect(find.byKey(Key('tagChip-${plain.id}-work')), findsNothing);
    });

    testWidgets('the editor adds tags from the text field and saves them', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(Key('editTagsField-${item.id}')),
        ' Work, Home',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.byKey(Key('editTagChip-${item.id}-work')), findsOneWidget);
      expect(find.byKey(Key('editTagChip-${item.id}-home')), findsOneWidget);

      await tester.tap(find.byIcon(Icons.save));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items.single.tags, [
        'work',
        'home',
      ]);
      expect(find.byKey(Key('tagChip-${item.id}-work')), findsOneWidget);
    });

    testWidgets('the editor removes a tag the item already has', (
      tester,
    ) async {
      final item = TodoItem(text: 'Milk', tags: const ['work', 'home']);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.tap(
        find.descendant(
          of: find.byKey(Key('editTagChip-${item.id}-work')),
          matching: find.byIcon(Icons.clear),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byIcon(Icons.save));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items.single.tags, ['home']);
      expect(find.byKey(Key('tagChip-${item.id}-work')), findsNothing);
      expect(find.byKey(Key('tagChip-${item.id}-home')), findsOneWidget);
    });

    testWidgets('tag chips filter the list and clear again', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', tags: const ['work']),
            TodoItem(text: 'Bread', tags: const ['home']),
            TodoItem(text: 'Eggs'),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('tagFilter-work')));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);
      expect(find.text('Eggs'), findsNothing);

      await tester.tap(find.byKey(const Key('tagFilter-work')));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Eggs'), findsOneWidget);
    });

    testWidgets('two selected tags show items carrying either', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', tags: const ['work']),
            TodoItem(text: 'Bread', tags: const ['home']),
            TodoItem(text: 'Eggs'),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('tagFilter-work')));
      await tester.tap(find.byKey(const Key('tagFilter-home')));
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Eggs'), findsNothing);
    });

    testWidgets('tag chips are hidden when no item has a tag', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      expect(find.byKey(const Key('tagFilter-work')), findsNothing);
    });

    testWidgets('adding an item clears the tag filter', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', tags: const ['work']),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('tagFilter-work')));
      await tester.pumpAndSettle();

      await tester.enterText(find.byKey(const Key('addItemField')), 'Eggs');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.text('Eggs'), findsOneWidget);
    });

    testWidgets('a multi-word tag stays one tag', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(Key('editTagsField-${item.id}')),
        'Home Depot',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(
        find.byKey(Key('editTagChip-${item.id}-home depot')),
        findsOneWidget,
      );
      expect(find.byKey(Key('editTagChip-${item.id}-home')), findsNothing);
    });

    testWidgets('a rejected tag stays in the field', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      final tooLong = 'x' * (maxTagLength + 1);
      final field = find.byKey(Key('editTagsField-${item.id}'));
      await openItemEditor(tester, 'Milk');
      await tester.enterText(field, tooLong);
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(tester.widget<TextField>(field).controller!.text, tooLong);
    });

    testWidgets('the overflow menu opens the tag list', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', tags: const ['work']),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Tags').last);
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('tagTile-work')), findsOneWidget);
    });
  });

  group('DetailScreen subtasks', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Chores')),
      );
      await tester.pumpAndSettle();
    }

    Future<void> seed({List<TodoItem>? items}) async {
      await mockBox.putList(MockBox.createMockList('Chores', 0, items: items));
    }

    testWidgets('a child renders indented under its parent', (tester) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
          TodoItem(id: 'bins', text: 'Bins', order: 2),
        ],
      );
      await pumpDetail(tester);

      final parentTop = tester.getTopLeft(find.text('Clean the flat')).dy;
      final childTop = tester.getTopLeft(find.text('Kitchen')).dy;
      final binsTop = tester.getTopLeft(find.text('Bins')).dy;
      expect(childTop, greaterThan(parentTop));
      expect(binsTop, greaterThan(childTop));
      expect(
        tester.getTopLeft(find.text('Kitchen')).dx,
        greaterThan(tester.getTopLeft(find.text('Clean the flat')).dx),
      );
    });

    testWidgets('a parent shows how many children are completed', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(
            id: 'kitchen',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
            isCompleted: true,
          ),
          TodoItem(id: 'bath', text: 'Bathroom', parentId: 'parent', order: 2),
        ],
      );
      await pumpDetail(tester);

      expect(find.text('1 of 2 completed'), findsOneWidget);
    });

    testWidgets('only a top-level item offers to add a subtask', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      expect(find.byKey(const Key('itemMenu-parent')), findsOneWidget);
      expect(find.byKey(const Key('itemMenu-child')), findsOneWidget);
      expect(
        find.ancestor(
          of: find.byKey(const ValueKey('parent')).first,
          matching: find.byType(LongPressDraggable<String>),
        ),
        findsOneWidget,
      );
      expect(
        find.ancestor(
          of: find.byKey(const ValueKey('child')).first,
          matching: find.byType(LongPressDraggable<String>),
        ),
        findsNothing,
      );

      expect(find.byKey(const Key('dragHandle-parent')), findsOneWidget);
      expect(find.byKey(const Key('dragHandle-child')), findsNothing);

      await tester.tap(find.byKey(const Key('itemMenu-child')));
      await tester.pumpAndSettle();
      expect(find.text('Add subtask'), findsNothing);
      expect(find.text('Move up'), findsNothing);
      expect(find.text('Move down'), findsNothing);
    });

    testWidgets('the item menu adds a subtask to a top-level item', (
      tester,
    ) async {
      await seed(
        items: [TodoItem(id: 'parent', text: 'Clean the flat')],
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('itemMenu-parent')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(PopupMenuItem<String>, 'Add subtask'),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('subtaskField')), 'Kitchen');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.text), ['Clean the flat', 'Kitchen']);
      expect(items.last.parentId, 'parent');
      expect(find.text('Kitchen'), findsOneWidget);
    });

    testWidgets('a subtask added to a completed parent keeps it completed', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat', isCompleted: true),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('itemMenu-parent')));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(PopupMenuItem<String>, 'Add subtask'),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byKey(const Key('subtaskField')), 'Kitchen');
      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      final list = StorageService().getList('Chores')!;
      expect(list.items.first.isCompleted, isTrue);
      expect(list.items.last.isCompleted, isFalse);
      expect(find.text('0 of 1 completed'), findsOneWidget);
    });

    testWidgets('completing a parent asks before completing its children', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(
        find.descendant(
          of: find.widgetWithText(ListTile, 'Clean the flat'),
          matching: find.byType(Checkbox),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Complete subtasks?'), findsOneWidget);
      expect(
        StorageService().getList('Chores')!.items.first.isCompleted,
        isFalse,
      );

      await tester.tap(find.text('Complete subtasks'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.isCompleted), [true, true]);
      expect(find.text('1 of 1 completed'), findsOneWidget);
    });

    testWidgets('the prompt can complete only the parent', (tester) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(
        find.descendant(
          of: find.widgetWithText(ListTile, 'Clean the flat'),
          matching: find.byType(Checkbox),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Only this item'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.first.isCompleted, isTrue);
      expect(items.last.isCompleted, isFalse);
    });

    testWidgets('cancelling the prompt leaves everything unchanged', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(
        find.descendant(
          of: find.widgetWithText(ListTile, 'Clean the flat'),
          matching: find.byType(Checkbox),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.isCompleted), [false, false]);
      final checkbox = tester.widget<Checkbox>(find.byType(Checkbox).first);
      expect(checkbox.value, isFalse);
    });

    testWidgets('a queued tap does not undo completing only the parent', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Clean the flat'),
        matching: find.byType(Checkbox),
      );
      final onChanged = tester.widget<Checkbox>(checkbox).onChanged!;
      onChanged(false);
      onChanged(false);
      await tester.pumpAndSettle();

      expect(find.text('Complete subtasks?'), findsOneWidget);
      await tester.tap(find.text('Only this item'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.first.isCompleted, isTrue);
      expect(items.last.isCompleted, isFalse);
      expect(find.text('Complete subtasks?'), findsNothing);
    });

    testWidgets('a queued tap does not reopen the prompt after cancel', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      final checkbox = find.descendant(
        of: find.widgetWithText(ListTile, 'Clean the flat'),
        matching: find.byType(Checkbox),
      );
      final onChanged = tester.widget<Checkbox>(checkbox).onChanged!;
      onChanged(false);
      onChanged(false);
      await tester.pumpAndSettle();

      expect(find.text('Complete subtasks?'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      expect(find.text('Complete subtasks?'), findsNothing);
      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.isCompleted), [false, false]);
    });

    testWidgets('un-completing a parent leaves the children alone', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat', isCompleted: true),
          TodoItem(
            id: 'child',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
            isCompleted: true,
          ),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(
        find.descendant(
          of: find.widgetWithText(ListTile, 'Clean the flat'),
          matching: find.byType(Checkbox),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Complete subtasks?'), findsNothing);
      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.isCompleted), [false, true]);
    });

    testWidgets('deleting a parent names and deletes its children', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(
            id: 'kitchen',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
          ),
          TodoItem(id: 'bath', text: 'Bathroom', parentId: 'parent', order: 2),
          TodoItem(id: 'bins', text: 'Bins', order: 3),
        ],
      );
      await pumpDetail(tester);

      await tester.drag(find.text('Clean the flat'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('2 subtasks will also be deleted.'), findsOneWidget);
      final dialog = find.byType(AlertDialog);
      final errorColor = Theme.of(tester.element(dialog)).colorScheme.error;
      expect(
        find.descendant(of: dialog, matching: find.byType(FilledButton)),
        findsNothing,
      );
      expect(dialogActionForegroundColor(tester, 'Delete'), errorColor);
      expect(dialogActionForegroundColor(tester, 'Cancel'), isNull);
      await tester.tap(find.widgetWithText(TextButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Chores')!.items.map((i) => i.text), [
        'Bins',
      ]);
    });

    testWidgets('deleting a parent and undoing restores ids and order', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(
            id: 'kitchen',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
          ),
          TodoItem(id: 'bath', text: 'Bathroom', parentId: 'parent', order: 2),
          TodoItem(id: 'bins', text: 'Bins', order: 3),
        ],
      );
      await pumpDetail(tester);

      await tester.drag(find.text('Clean the flat'), const Offset(-500, 0));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Chores')!.items.map((i) => i.id), [
        'bins',
      ]);

      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.map((i) => i.id), ['parent', 'kitchen', 'bath', 'bins']);
      expect(items.map((i) => i.order), [0, 1, 2, 3]);
      expect(items[1].parentId, 'parent');
      expect(items[2].parentId, 'parent');
    });

    testWidgets(
      'the item delete confirmation uses text actions with error colour',
      (tester) async {
        final handle = tester.ensureSemantics();
        await seed(items: [TodoItem(text: 'Milk')]);
        await pumpDetail(tester);

        final row = find.ancestor(
          of: find.byType(Checkbox),
          matching: find.bySemanticsLabel('Incomplete: Milk'),
        );
        final node = tester.getSemantics(row);
        final deleteId = node
            .getSemanticsData()
            .customSemanticsActionIds!
            .firstWhere(
              (id) => CustomSemanticsAction.getAction(id)?.label == 'Delete',
            );
        tester.binding.pipelineOwner.semanticsOwner!.performAction(
          node.id,
          SemanticsAction.customAction,
          deleteId,
        );
        await tester.pumpAndSettle();

        final dialog = find.byType(AlertDialog);
        final errorColor = Theme.of(tester.element(dialog)).colorScheme.error;
        expect(
          find.descendant(of: dialog, matching: find.byType(FilledButton)),
          findsNothing,
        );
        expect(dialogActionForegroundColor(tester, 'Delete'), errorColor);
        expect(dialogActionForegroundColor(tester, 'Cancel'), isNull);

        await tester.tap(find.widgetWithText(TextButton, 'Delete'));
        await tester.pumpAndSettle();
        expect(find.text('Milk'), findsNothing);
        handle.dispose();
      },
    );

    testWidgets('deleting a child keeps its parent', (tester) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
        ],
      );
      await pumpDetail(tester);

      await tester.drag(find.text('Kitchen'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Chores')!.items.map((i) => i.text), [
        'Clean the flat',
      ]);
    });

    testWidgets('a matching child stays under its parent in a search', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
          TodoItem(id: 'bins', text: 'Bins', order: 2),
        ],
      );
      await pumpDetail(tester);

      await tester.enterText(find.byKey(const Key('searchField')), 'Kitchen');
      await tester.pumpAndSettle();

      // The query itself and the row both read "Kitchen".
      expect(find.text('Kitchen'), findsNWidgets(2));
      expect(find.text('Clean the flat'), findsOneWidget);
      expect(find.text('Bins'), findsNothing);
      final row = find.descendant(
        of: find.byType(ListTile),
        matching: find.text('Kitchen'),
      );
      expect(
        tester.getTopLeft(row).dx,
        greaterThan(tester.getTopLeft(find.text('Clean the flat')).dx),
      );
    });

    testWidgets('a child of a filtered-out parent shows as a top-level row', (
      tester,
    ) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(
            id: 'child',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
            priorityIndex: 3,
          ),
        ],
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('priorityFilter-high')));
      await tester.pumpAndSettle();

      expect(find.text('Kitchen'), findsOneWidget);
      expect(find.text('Clean the flat'), findsNothing);
      // The orphaned child is a row with a parent, so it cannot be dragged and
      // its menu has no subtask or move entries even though it renders at the
      // top level.
      expect(
        find.ancestor(
          of: find.byKey(const ValueKey('child')).first,
          matching: find.byType(LongPressDraggable<String>),
        ),
        findsNothing,
      );
      expect(find.byKey(const Key('dragHandle-parent')), findsNothing);
      expect(find.byKey(const Key('dragHandle-child')), findsNothing);

      await tester.tap(find.byKey(const Key('itemMenu-child')));
      await tester.pumpAndSettle();
      expect(find.text('Add subtask'), findsNothing);
      expect(find.text('Move up'), findsNothing);
      expect(find.text('Move down'), findsNothing);
    });

    testWidgets('dragging a parent moves its children with it', (tester) async {
      await seed(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat'),
          TodoItem(id: 'child', text: 'Kitchen', parentId: 'parent', order: 1),
          TodoItem(id: 'bins', text: 'Bins', order: 2),
        ],
      );
      await pumpDetail(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('parent')).first),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await gesture.moveBy(const Offset(0, 8));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Bins')));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();

      final items = StorageService().getList('Chores')!.items;
      expect(items.map((item) => item.text), [
        'Bins',
        'Clean the flat',
        'Kitchen',
      ]);
      expect(items.last.parentId, 'parent');
      expect(items.map((item) => item.order), [0, 1, 2]);
    });

    testWidgets('a subtask row fits at a large text scale', (tester) async {
      await seed(
        items: [
          TodoItem(
            id: 'parent',
            text: 'Clean the flat',
            note: 'Every room',
            priorityIndex: 3,
          ),
          TodoItem(
            id: 'child',
            text: 'Kitchen',
            parentId: 'parent',
            order: 1,
            note: 'Wipe the counters',
          ),
        ],
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: const TextScaler.linear(3)),
              child: const DetailScreen(listTitle: 'Chores'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('0 of 1 completed'), findsOneWidget);
      expect(find.byKey(const Key('itemMenu-parent')), findsOneWidget);
    });
  });

  group('DetailScreen item menu', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    testWidgets('the row menu has no due date entry', (tester) async {
      final item = TodoItem(id: 'milk', text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('itemMenu-milk')));
      await tester.pumpAndSettle();

      expect(find.text('Due date'), findsNothing);
    });

    testWidgets('priority filter chips color their flag from the theme', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Low', priorityIndex: 1),
            TodoItem(text: 'Medium', priorityIndex: 2),
            TodoItem(text: 'High', priorityIndex: 3),
          ],
        ),
      );
      await pumpDetail(tester);

      final colors = Theme.of(
        tester.element(find.byType(DetailScreen)),
      ).colorScheme;
      Color iconColor(String priority) => tester
          .widget<Icon>(
            find
                .descendant(
                  of: find.byKey(Key('priorityFilter-$priority')),
                  matching: find.byType(Icon),
                )
                .first,
          )
          .color!;

      expect(
        iconColor('low'),
        Color.lerp(colors.primary, colors.surface, 0.45),
      );
      expect(iconColor('medium'), colors.primary);
      expect(
        iconColor('high'),
        Color.lerp(colors.primary, colors.onSurface, 0.45),
      );
    });

    testWidgets('sets the priority from the row menu', (tester) async {
      final item = TodoItem(id: 'milk', text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('itemMenu-milk')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<String>, 'Priority'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('priorityOption-high')));
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.priority,
        ItemPriority.high,
      );
      expect(find.byKey(const Key('priorityMarker-milk')), findsOneWidget);
    });

    testWidgets('moves an item down from the row menu', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk'),
            TodoItem(id: 'bread', text: 'Bread', order: 1),
          ],
        ),
      );
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('itemMenu-milk')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Move down'));
      await tester.pumpAndSettle();

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Bread', 'Milk']);
    });

    testWidgets('marks sort toggles with a trailing check', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await pumpDetail(tester);

      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.check), findsNothing);

      await tester.tap(
        find.widgetWithText(PopupMenuItem<void>, 'Sort by priority'),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.check), findsOneWidget);
    });
  });
}
