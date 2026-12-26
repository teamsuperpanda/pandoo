import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';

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

    testWidgets('shows pin icon when pinned with spacing before the title', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Pinned List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.push_pin), findsOneWidget);
      final pinRect = tester.getRect(find.byIcon(Icons.push_pin));
      final titleRect = tester.getRect(find.text('Pinned List'));
      expect(pinRect.right, lessThanOrEqualTo(titleRect.left));
      expect(titleRect.left - pinRect.right, greaterThanOrEqualTo(8));
    });

    testWidgets('shows no visible drag indicator for an unpinned card', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Unpinned List',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.drag_indicator), findsNothing);
    });

    testWidgets('exposes reorder actions on the card semantics node', (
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
              itemCount: 1,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              pinned: false,
              onMoveUp: () => movedUp++,
              onMoveDown: () => movedDown++,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Reorder list'), findsNothing);
      final cardFinder = find.bySemanticsLabel('Shopping. 0 of 1 completed');
      expect(cardFinder, findsOneWidget);
      final size = tester.getSize(cardFinder);
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));

      final node = tester.getSemantics(cardFinder);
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

    testWidgets('omits the reorder actions when the list cannot move', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 1,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Reorder list'), findsNothing);
      final node = tester.getSemantics(
        find.bySemanticsLabel('Shopping. 0 of 1 completed'),
      );
      expect(
        node.getSemanticsData().hasAction(SemanticsAction.customAction),
        isFalse,
      );
      handle.dispose();
    });

    testWidgets('tapping the title opens the list instead of renaming', (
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
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.bySemanticsLabel('Rename List'), findsNothing);
      expect(find.bySemanticsLabel('Rename List: Shopping'), findsNothing);
      final openFinder = find.bySemanticsLabel('Shopping. 0 of 3 completed');
      expect(openFinder, findsOneWidget);
      expect(
        tester
            .getSemantics(openFinder)
            .getSemanticsData()
            .hasAction(SemanticsAction.tap),
        isTrue,
      );

      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();

      expect(opened, isTrue);
      expect(find.text('Rename List'), findsNothing);
      handle.dispose();
    });

    testWidgets('the menu renames the list through the dialog', (tester) async {
      String? renamed;
      var opened = false;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () => opened = true,
              onDelete: () {},
              onRename: (String newName) => renamed = newName,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Rename'));
      await tester.pumpAndSettle();
      expect(find.text('Rename List'), findsOneWidget);
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'Groceries',
      );
      await tester.tap(find.widgetWithText(TextButton, 'Rename'));
      await tester.pumpAndSettle();

      expect(opened, isFalse);
      expect(renamed, 'Groceries');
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
              pinned: true,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.drag_indicator), findsNothing);
    });

    testWidgets('shows the due date label and semantics suffix when dated', (
      tester,
    ) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 1,
              dueDate: DateTime(2026, 12, 9, 14, 30),
              hasDueTime: true,
              onTap: () {},
              onDelete: () {},
              onRename: (String newName) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('listDueDate-Shopping')), findsOneWidget);
      final dueLabel = tester.widget<Text>(
        find.byKey(const Key('listDueDate-Shopping')),
      );
      expect(dueLabel.data, contains('Dec 9, 2026'));
      expect(
        find.bySemanticsLabel(
          RegExp(r'^Shopping\. 0 of 1 completed, Due date Dec 9, 2026 '),
        ),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('the menu opens the due date sheet when the callback is set', (
      tester,
    ) async {
      var dueTapped = 0;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              onDueDate: () => dueTapped++,
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Due date'));
      await tester.pumpAndSettle();

      expect(dueTapped, 1);
    });

    testWidgets('the menu leaves out due date without a callback', (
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
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.more_vert));
      await tester.pumpAndSettle();

      expect(find.text('Due date'), findsNothing);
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
              onDueDate: () {},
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
      expect(
        menuIcon('Due date', Icons.calendar_today_outlined),
        findsOneWidget,
      );
      expect(menuIcon('Pin', Icons.push_pin), findsOneWidget);
      expect(menuIcon('Rename', Icons.edit_outlined), findsOneWidget);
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

    testWidgets('fills the card with the chosen colour', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              color: 0xFF2196F3,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final card = tester.widget<Card>(find.byType(Card));
      expect(card.color, const Color(0xFF2196F3));
    });

    testWidgets('leaves the card untinted without a colour', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Plain',
              itemCount: 0,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final theme = Theme.of(tester.element(find.byType(Card)));
      final base =
          theme.cardTheme.color ?? theme.colorScheme.surfaceContainerLow;
      final card = tester.widget<Card>(find.byType(Card));
      expect(card.color, base);
    });

    testWidgets('a colour-only list renders no colour dot or icon badge', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              color: 0xFF2196F3,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
              pinned: false,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(Icon), findsOneWidget);
      expect(find.byIcon(Icons.more_vert), findsOneWidget);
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
                pinned: false,
              ),
              ListCard(
                title: 'Three',
                itemCount: 0,
                archivedCount: 3,
                onTap: () {},
                onDelete: () {},
                onRename: (_) {},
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

    testWidgets('an unpinned card title starts at the card content inset', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Unpinned List',
              itemCount: 0,
              pinned: false,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final cardRect = tester.getRect(find.byType(Card));
      final titleRect = tester.getRect(find.text('Unpinned List'));
      expect(titleRect.left - cardRect.left, 32);
    });

    testWidgets('a pinned card keeps the spacer between pin and title', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Pinned List',
              itemCount: 0,
              pinned: true,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final cardRect = tester.getRect(find.byType(Card));
      final pinRect = tester.getRect(find.byIcon(Icons.push_pin));
      final titleRect = tester.getRect(find.text('Pinned List'));
      expect(pinRect.left - cardRect.left, 32);
      expect(titleRect.left - pinRect.right, 12);
    });

    testWidgets('the card ink and swipe backgrounds share the 16 dp radius', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Material(
            child: ListCard(
              title: 'Shopping',
              itemCount: 0,
              pinned: false,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
          theme: AppTheme.light(),
        ),
      );
      await tester.pumpAndSettle();

      final ink = tester
          .widgetList<InkWell>(
            find.descendant(
              of: find.byType(Card),
              matching: find.byType(InkWell),
            ),
          )
          .first;
      expect(ink.borderRadius, BorderRadius.circular(AppSpacing.radiusLg));

      final dismissible = tester.widget<Dismissible>(find.byType(Dismissible));
      for (final background in [
        dismissible.background! as Container,
        dismissible.secondaryBackground! as Container,
      ]) {
        final decoration = background.decoration! as BoxDecoration;
        expect(
          decoration.borderRadius,
          BorderRadius.circular(AppSpacing.radiusLg),
        );
      }

      final cardMaterial = tester.widget<Material>(
        find
            .descendant(of: find.byType(Card), matching: find.byType(Material))
            .first,
      );
      expect(cardMaterial.clipBehavior, Clip.antiAlias);
      final shape = cardMaterial.shape! as RoundedRectangleBorder;
      expect(shape.borderRadius, BorderRadius.circular(AppSpacing.radiusLg));
    });
  });
}
