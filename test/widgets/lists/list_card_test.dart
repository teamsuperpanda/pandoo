import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';
import 'package:pandoo/widgets/shared/list_icon_badge.dart';

import '../../helpers/widget_wrapper.dart';
import '../helpers/mock_box.dart';

void main() {
  group('ListCard Widget', () {
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    testWidgets('renders list title and progress', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 1,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Shopping'), findsOneWidget);
      expect(find.text('0 of 1 completed'), findsOneWidget);
    });

    testWidgets('shows completed of total and the progress fraction', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 7,
              completedCount: 3,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('3 of 7 completed'), findsOneWidget);
      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, closeTo(3 / 7, 0.001));
      expect(
        find.bySemanticsLabel('Shopping. 3 of 7 completed'),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('shows pin icon when pinned', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Pinned List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.push_pin), findsOneWidget);
    });

    testWidgets('shows drag indicator for all lists', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Unpinned List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.drag_indicator), findsOneWidget);
    });

    testWidgets('exposes an operable reorder handle of at least 48dp', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      var movedUp = 0;
      var movedDown = 0;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 1,
              pinned: false,
              onMoveUp: () => movedUp++,
              onMoveDown: () => movedDown++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final handleFinder = find.bySemanticsLabel('Reorder list');
      expect(handleFinder, findsOneWidget);

      final size = tester.getSize(handleFinder);
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));

      final node = tester.getSemantics(handleFinder);
      expect(
        node.getSemanticsData().hasAction(SemanticsAction.customAction),
        isTrue,
      );
      final semanticsOwner = tester.binding.pipelineOwner.semanticsOwner!;
      semanticsOwner.performAction(
        node.id,
        SemanticsAction.customAction,
        CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Move up'),
        ),
      );
      await tester.pump();
      semanticsOwner.performAction(
        node.id,
        SemanticsAction.customAction,
        CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Move down'),
        ),
      );
      await tester.pump();

      expect(movedUp, 1);
      expect(movedDown, 1);
      handle.dispose();
    });

    testWidgets('hides the reorder handle when the list cannot move', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Reorder list'), findsNothing);
      expect(find.byIcon(Icons.drag_indicator), findsOneWidget);
      handle.dispose();
    });

    testWidgets('rename is its own labelled target, separate from open', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      var opened = false;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 3,
              onTap: () => opened = true,
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final renameFinder = find.bySemanticsLabel('Rename List');
      expect(renameFinder, findsOneWidget);
      expect(
        tester.getSemantics(renameFinder).hasFlag(SemanticsFlag.isButton),
        isTrue,
      );
      final openFinder = find.bySemanticsLabel('Shopping. 0 of 3 completed');
      expect(openFinder, findsOneWidget);
      expect(
        tester
            .getSemantics(openFinder)
            .getSemanticsData()
            .hasAction(SemanticsAction.tap),
        isTrue,
      );
      expect(find.bySemanticsLabel('Rename List: Shopping'), findsNothing);

      await tester.tap(renameFinder);
      await tester.pumpAndSettle();

      expect(opened, isFalse);
      expect(find.text('Rename List'), findsOneWidget);
      handle.dispose();
    });

    testWidgets('the more options menu keeps its semantic label', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byTooltip('More options'), findsOneWidget);
      final data = tester
          .getSemantics(find.byTooltip('More options'))
          .getSemanticsData();
      expect(data.tooltip, 'More options');
      expect(data.hasAction(SemanticsAction.tap), isTrue);
      handle.dispose();
    });

    testWidgets('shows no drag indicator when pinned', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Pinned List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.drag_indicator), findsNothing);
    });

    testWidgets('shows popup menu with pin and delete options', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Test List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      expect(find.text('Pin'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
    });

    testWidgets('popup menu entries have leading icons', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Test List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              onCustomize: () {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      Finder menuIcon(String label, IconData icon) => find.descendant(
        of: find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate((widget) => widget is PopupMenuItem),
        ),
        matching: find.byIcon(icon),
      );

      expect(
        menuIcon('Customize list', Icons.palette_outlined),
        findsOneWidget,
      );
      expect(menuIcon('Pin', Icons.push_pin), findsOneWidget);
      expect(menuIcon('Delete', Icons.delete_outline), findsOneWidget);
    });

    testWidgets('pinned card popup menu shows unpin', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Test List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              onCustomize: () {},
              index: 0,
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      Finder menuIcon(String label, IconData icon) => find.descendant(
        of: find.ancestor(
          of: find.text(label),
          matching: find.byWidgetPredicate((widget) => widget is PopupMenuItem),
        ),
        matching: find.byIcon(icon),
      );

      expect(menuIcon('Unpin', Icons.push_pin_outlined), findsOneWidget);
    });

    testWidgets('renders the chosen icon and colour as a badge', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              icon: 'star',
              color: 0xFF2196F3,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.star_outline), findsOneWidget);
      final badge = tester.widget<Container>(
        find
            .ancestor(
              of: find.byIcon(Icons.star_outline),
              matching: find.byType(Container),
            )
            .first,
      );
      expect(badge.decoration, isA<BoxDecoration>());
      expect(
        (badge.decoration! as BoxDecoration).color,
        const Color(0xFF2196F3),
      );
    });

    testWidgets(
      'an emoji badge renders the character, an unknown key a label',
      (tester) async {
        await tester.pumpWidget(
          wrapWithMaterialApp(
            Material(
              child: ListCard(
                title: 'Emoji',
                itemCount: 0,
                icon: '🍎',
                onTap: () {},
                onDelete: () {},
                onRename: (_) {},
                index: 0,
                pinned: false,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('🍎'), findsOneWidget);

        await tester.pumpWidget(
          wrapWithMaterialApp(
            Material(
              child: ListCard(
                title: 'Unknown',
                itemCount: 0,
                icon: 'bogus',
                onTap: () {},
                onDelete: () {},
                onRename: (_) {},
                index: 0,
                pinned: false,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text('bogus'), findsNothing);
        expect(find.byIcon(Icons.label_outline), findsOneWidget);
      },
    );

    testWidgets('an unstyled list renders no badge', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Plain',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ListIconBadge), findsNothing);
    });

    testWidgets('the menu customizes the list when the callback is set', (
      tester,
    ) async {
      var customized = 0;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              onCustomize: () => customized++,
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customize list'));
      await tester.pumpAndSettle();

      expect(customized, 1);
    });

    testWidgets('the menu leaves out customize without a callback', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              index: 0,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      expect(find.text('Customize list'), findsNothing);
    });

    testWidgets('renders title and item count for pinned lists', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Pinned',
              itemCount: 1,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              index: 0,
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Pinned'), findsOneWidget);
      expect(find.text('0 of 1 completed'), findsOneWidget);
    });

    testWidgets('an empty list shows No items with an empty bar', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        wrapWithMaterialApp(
          ListCard(
            title: 'Empty',
            itemCount: 0,
            index: 0,
            pinned: false,
            onTap: () {},
            onDelete: () {},
            onRename: (_) {},
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('No items'), findsOneWidget);
      expect(find.bySemanticsLabel('Empty. No items'), findsOneWidget);

      final bar = tester.widget<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bar.value, 0);
      handle.dispose();
    });

    testWidgets('an all-archived list shows its item count', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Column(
            children: [
              ListCard(
                title: 'One',
                itemCount: 0,
                archivedCount: 1,
                onTap: () {},
                onDelete: () {},
                onRename: (_) {},
                index: 0,
                pinned: false,
              ),
              ListCard(
                title: 'Three',
                itemCount: 0,
                archivedCount: 3,
                onTap: () {},
                onDelete: () {},
                onRename: (_) {},
                index: 1,
                pinned: false,
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('1 item'), findsOneWidget);
      expect(find.text('3 items'), findsOneWidget);
      expect(find.bySemanticsLabel('One. 1 item'), findsOneWidget);
      expect(find.bySemanticsLabel('Three. 3 items'), findsOneWidget);
      final bars = tester.widgetList<LinearProgressIndicator>(
        find.byType(LinearProgressIndicator),
      );
      expect(bars.every((bar) => bar.value == 0), isTrue);
      handle.dispose();
    });

    testWidgets('swipe right pins the list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: ListCard(
              title: 'Shopping',
              itemCount: 0,
              index: 0,
              pinned: false,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final dismissible = tester.widget<Dismissible>(find.byType(Dismissible));
      final dismissed = await dismissible.confirmDismiss!(
        DismissDirection.startToEnd,
      );
      await tester.pumpAndSettle();

      expect(dismissed, isFalse);
      expect(StorageService().getList('Shopping')!.pinned, isTrue);
    });

    testWidgets('surfaces a pin failure from the swipe action', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      mockBox.putError = StateError('write failed');
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: ListCard(
              title: 'Shopping',
              itemCount: 1,
              index: 0,
              pinned: false,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final dismissible = tester.widget<Dismissible>(find.byType(Dismissible));
      final dismissed = await dismissible.confirmDismiss!(
        DismissDirection.startToEnd,
      );
      await tester.pumpAndSettle();

      expect(dismissed, isFalse);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
    });

    testWidgets('swipe left asks for confirmation before deleting', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      var deleted = false;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: ListCard(
              title: 'Shopping',
              itemCount: 0,
              index: 0,
              pinned: false,
              onTap: () {},
              onDelete: () => deleted = true,
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Shopping'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Delete List'), findsOneWidget);
      expect(deleted, isFalse);

      await tester.tap(find.widgetWithText(TextButton, 'Delete'));
      await tester.pumpAndSettle();

      expect(deleted, isTrue);
    });
  });
}
