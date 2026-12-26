import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/archive_screen.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

import '../helpers/fake_notification_scheduler.dart';
import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

void main() {
  group('ArchiveScreen', () {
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

    testWidgets('shows an empty state when nothing is archived', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('No archived items'), findsOneWidget);
    });

    testWidgets('lists only archived items', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Archived milk', isArchived: true),
            TodoItem(text: 'Active bread'),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Archived milk'), findsOneWidget);
      expect(find.text('Active bread'), findsNothing);
    });

    testWidgets('restore returns the item to the list', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Archived milk', isArchived: true)],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Restore'));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();

      final items = StorageService().getList('Shopping')!.items;
      expect(items.single.isArchived, isFalse);
    });

    testWidgets('restore re-arms a timed list reminder', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Archived milk', isArchived: true)],
          dueDate: DateTime.now().add(const Duration(hours: 2)),
          hasDueTime: true,
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Restore'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.single.body, 'Archived milk');
    });

    testWidgets('permanent delete re-arms a timed list reminder', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Active bread'),
            TodoItem(text: 'Archived milk', isArchived: true),
          ],
          dueDate: DateTime.now().add(const Duration(hours: 2)),
          hasDueTime: true,
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Permanently Delete'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.single.body, 'Active bread');
    });

    testWidgets('surfaces a restore failure and keeps the item archived', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Archived milk', isArchived: true)],
        ),
      );
      mockBox.putError = StateError('write failed');

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Restore'));
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(
        StorageService().getList('Shopping')!.items.single.isArchived,
        isTrue,
      );
    });

    testWidgets('permanent delete removes the item after confirmation', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            TodoItem(text: 'Archived milk', isArchived: true),
            TodoItem(text: 'Archived bread', isArchived: true),
          ],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Delete').first);
      await tester.pumpAndSettle();
      final dialog = find.byType(AlertDialog);
      final errorColor = Theme.of(tester.element(dialog)).colorScheme.error;
      expect(
        find.descendant(of: dialog, matching: find.byType(FilledButton)),
        findsNothing,
      );
      expect(
        dialogActionForegroundColor(tester, 'Permanently Delete'),
        errorColor,
      );
      expect(dialogActionForegroundColor(tester, 'Cancel'), isNull);
      await tester.tap(find.widgetWithText(TextButton, 'Permanently Delete'));
      await tester.pumpAndSettle();
      await tester.pumpAndSettle();

      final items = StorageService().getList('Shopping')!.items;
      expect(items.map((item) => item.text), ['Archived bread']);
    });

    testWidgets('cancel keeps the archived item', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Archived milk', isArchived: true)],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(const ArchiveScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byTooltip('Delete'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Shopping')!.items, hasLength(1));
      expect(find.text('Archived milk'), findsOneWidget);
    });
  });
}
