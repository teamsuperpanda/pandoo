import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';

import '../../helpers/fake_notification_scheduler.dart';
import '../../helpers/widget_wrapper.dart';
import '../helpers/mock_box.dart';

void main() {
  group('ShowLists Widget', () {
    late MockBox mockBox;
    late FakeNotificationScheduler scheduler;
    late NotificationService previousService;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      scheduler = FakeNotificationScheduler();
      previousService = NotificationService.overrideInstance;
      NotificationService.overrideInstance = NotificationService.withScheduler(
        scheduler,
      );
    });

    tearDown(() async {
      NotificationService.overrideInstance = previousService;
      await scheduler.dispose();
    });

    testWidgets('renders empty list when no lists exist', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.byType(ReorderableListView), findsOneWidget);
    });

    testWidgets('renders list cards when lists exist', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await mockBox.putList(MockBox.createMockList('Work', 1));

      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.text('Work'), findsOneWidget);
      expect(find.text('No items'), findsNWidgets(2));
    });

    testWidgets('shows item count for each list', (tester) async {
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

      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.text('0 of 2 completed'), findsOneWidget);
    });

    testWidgets('excludes archived items from progress', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', isCompleted: true),
            TodoItem(text: 'Bread'),
            TodoItem(text: 'Eggs', isCompleted: true, isArchived: true),
          ],
        ),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.text('1 of 2 completed'), findsOneWidget);
    });

    testWidgets('shows the item count for a list of only archived items', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Milk', isCompleted: true, isArchived: true),
            TodoItem(text: 'Bread', isCompleted: true, isArchived: true),
          ],
        ),
      );

      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.text('2 items'), findsOneWidget);
      expect(find.text('No items'), findsNothing);
    });

    testWidgets('wraps each card in a delayed drag listener by pin state', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Pinned', 0, pinned: true));
      await mockBox.putList(MockBox.createMockList('One', 0));
      await mockBox.putList(MockBox.createMockList('Two', 1));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      final listeners = tester
          .widgetList<ReorderableDelayedDragStartListener>(
            find.byType(ReorderableDelayedDragStartListener),
          )
          .toList();
      expect(listeners, hasLength(3));
      expect(listeners.map((listener) => listener.enabled), [
        false,
        true,
        true,
      ]);
      expect(listeners.map((listener) => listener.index), [0, 1, 2]);
      expect(find.byIcon(Icons.drag_indicator), findsNothing);
    });

    testWidgets('the card reorder actions move an unpinned list', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await mockBox.putList(MockBox.createMockList('One', 0));
      await mockBox.putList(MockBox.createMockList('Two', 1));
      await mockBox.putList(MockBox.createMockList('Three', 2));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Reorder list'), findsNothing);
      tester.binding.pipelineOwner.semanticsOwner!.performAction(
        tester.getSemantics(find.bySemanticsLabel('One. No items')).id,
        SemanticsAction.customAction,
        CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Move down'),
        ),
      );
      await tester.pumpAndSettle();

      expect(StorageService().getAllLists().map((l) => l.name), [
        'Two',
        'One',
        'Three',
      ]);
      handle.dispose();
    });

    testWidgets('tapping a card title opens the list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('the card menu renames the list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rename'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'Groceries',
      );
      await tester.tap(find.widgetWithText(TextButton, 'Rename'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Groceries'), isNotNull);
      expect(find.text('Groceries'), findsOneWidget);
    });

    testWidgets('the card menu sets the list due date from the sheet', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Due date'));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('dueSheetToday')), findsOneWidget);
      await tester.tap(find.byKey(const Key('dueSheetToday')));
      await tester.pumpAndSettle();

      final today = DateTime.now();
      final list = StorageService().getList('Shopping')!;
      expect(list.dueDate, DateTime(today.year, today.month, today.day));
      expect(find.byKey(const Key('listDueDate-Shopping')), findsOneWidget);
    });

    testWidgets('reorders unpinned lists from a drag callback', (tester) async {
      await mockBox.putList(MockBox.createMockList('One', 0));
      await mockBox.putList(MockBox.createMockList('Two', 1));
      await mockBox.putList(MockBox.createMockList('Three', 2));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      final list = tester.widget<ReorderableListView>(
        find.byType(ReorderableListView),
      );
      list.onReorderItem!(0, 2);
      await tester.pumpAndSettle();

      expect(StorageService().getAllLists().map((l) => l.name), [
        'Two',
        'One',
        'Three',
      ]);
      expect(StorageService().getAllLists().map((l) => l.order), [0, 1, 2]);
    });

    testWidgets('rejects a drag across the pinned boundary with feedback', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Pinned', 0, pinned: true));
      await mockBox.putList(MockBox.createMockList('One', 0));
      await mockBox.putList(MockBox.createMockList('Two', 1));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      final list = tester.widget<ReorderableListView>(
        find.byType(ReorderableListView),
      );

      // Unpinned dropped into the pinned section.
      list.onReorderItem!(2, 0);
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Pinned lists stay at the top. Use the menu to pin or unpin.',
        ),
        findsOneWidget,
      );

      // Pinned dragged down into the unpinned section.
      list.onReorderItem!(0, 2);
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Pinned lists stay at the top. Use the menu to pin or unpin.',
        ),
        findsOneWidget,
      );

      expect(StorageService().getAllLists().map((l) => l.name), [
        'Pinned',
        'One',
        'Two',
      ]);
    });

    testWidgets('deleting a list offers undo and restores it fully', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          pinned: true,
          items: [
            TodoItem(text: 'Milk'),
            TodoItem(text: 'Bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      final card = tester.widget<ListCard>(find.byType(ListCard));
      card.onDelete();
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsNothing);
      expect(find.text('List deleted'), findsOneWidget);

      tester.widget<SnackBar>(find.byType(SnackBar)).action!.onPressed();
      await tester.pumpAndSettle();

      final restored = StorageService().getList('Shopping')!;
      expect(restored.pinned, isTrue);
      expect(restored.items.map((item) => item.text), ['Milk', 'Bread']);
      expect(find.text('Shopping'), findsOneWidget);
    });

    testWidgets('deleting a list cancels its reminder', (tester) async {
      final list = MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
        dueDate: DateTime(2026, 12, 10, 10),
        hasDueTime: true,
      );
      await mockBox.putList(list);

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      tester.widget<ListCard>(find.byType(ListCard)).onDelete();
      await tester.pumpAndSettle();

      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });

    testWidgets('first launch with an empty box renders no cards', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const ShowLists()));
      await tester.pumpAndSettle();

      expect(find.byType(ListCard), findsNothing);
      expect(find.byType(ReorderableListView), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    for (final (name, theme) in [
      ('light', AppTheme.light()),
      ('dark', AppTheme.dark()),
    ]) {
      testWidgets('flies the list title into the detail app bar in $name', (
        tester,
      ) async {
        await mockBox.putList(MockBox.createMockList('Shopping', 0));

        await tester.pumpWidget(
          wrapWithMaterialApp(const Scaffold(body: ShowLists()), theme: theme),
        );
        await tester.pumpAndSettle();

        final listId = StorageService().getList('Shopping')!.id;
        final cardRect = tester.getRect(find.text('Shopping'));
        final cardHero = tester.widget<Hero>(
          find.descendant(
            of: find.byType(ListCard),
            matching: find.byType(Hero),
          ),
        );
        expect(cardHero.tag, listId);

        await tester.tap(find.byType(LinearProgressIndicator));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 100));

        // Mid-flight only the shuttle shows the title: both routes hold a
        // placeholder in place of their Hero.
        expect(find.text('Shopping'), findsOneWidget);
        expect(
          find.descendant(
            of: find.byType(AppBar),
            matching: find.text('Shopping'),
          ),
          findsNothing,
        );

        // The flight blends the card colour into the app bar foreground, so it
        // stays legible over the page until the title reaches the bar.
        final pageColour = theme.colorScheme.onSurface;
        final barColour = theme.appBarTheme.foregroundColor!;
        final span = _colourDistance(pageColour, barColour);

        final early = _shuttleColour(tester);
        expect(
          _colourDistance(early, pageColour) +
              _colourDistance(early, barColour),
          closeTo(span, 0.01),
        );
        expect(
          _colourDistance(early, pageColour),
          lessThanOrEqualTo(_colourDistance(early, barColour)),
        );

        await tester.pump(const Duration(milliseconds: 170));
        final late = _shuttleColour(tester);
        expect(
          _colourDistance(late, barColour),
          lessThanOrEqualTo(_colourDistance(late, pageColour)),
        );

        await tester.pumpAndSettle();

        final appBarHero = tester.widget<Hero>(
          find.descendant(of: find.byType(AppBar), matching: find.byType(Hero)),
        );
        expect(appBarHero.tag, listId);

        await tester.pageBack();
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 30));

        // The pop starts on the bar, so the title leaves as the bar foreground.
        final popStart = _shuttleColour(tester);
        expect(
          _colourDistance(popStart, barColour),
          lessThanOrEqualTo(_colourDistance(popStart, pageColour)),
        );

        await tester.pumpAndSettle();

        expect(find.text('Shopping'), findsOneWidget);
        expect(find.byType(Hero), findsOneWidget);
        expect(tester.getRect(find.text('Shopping')), cardRect);
      });
    }

    testWidgets('skips the title Hero when animations are disabled', (
      tester,
    ) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Hero), findsNothing);

      await tester.tap(find.byType(LinearProgressIndicator));
      await tester.pump();
      expect(find.byType(Hero), findsNothing);
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.byType(Hero), findsNothing);
    });

    testWidgets('customizing a card stores the colour', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customize list'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('listStyleColor-purple')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Save'));
      await tester.pumpAndSettle();

      final list = StorageService().getList('Shopping')!;
      expect(list.color, const Color(0xFF9C27B0).toARGB32());
    });

    testWidgets('skips the title Hero under iOS reduce motion', (tester) async {
      tester.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(reduceMotion: true);
      addTearDown(
        tester.platformDispatcher.clearAccessibilityFeaturesTestValue,
      );
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: ShowLists())),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Hero), findsNothing);

      await tester.tap(find.byType(LinearProgressIndicator));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.byType(Hero), findsNothing);
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.byType(Hero), findsNothing);
    });
  });
}

/// The colour the flying title is painted with, read from its rendered style.
Color _shuttleColour(WidgetTester tester) {
  final style = tester
      .renderObject<RenderParagraph>(find.text('Shopping'))
      .text
      .style;
  return style!.color!;
}

/// Sum of the channel gaps, enough to compare two colours along one blend.
double _colourDistance(Color a, Color b) =>
    (a.r - b.r).abs() + (a.g - b.g).abs() + (a.b - b.b).abs();
