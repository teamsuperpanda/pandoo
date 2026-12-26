import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/fake_notification_scheduler.dart';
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

void main() {
  group('DetailScreen reminders', () {
    late MockBox mockBox;
    late FakeNotificationScheduler scheduler;
    late NotificationService service;

    setUp(() async {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      await StorageService().markLegacyItemRemindersSwept();
      scheduler = FakeNotificationScheduler();
      service = NotificationService.withScheduler(scheduler);
      NotificationService.overrideInstance = service;
    });

    tearDown(() async {
      await service.dispose();
      await scheduler.dispose();
    });

    Future<void> pumpDetail(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();
    }

    ListModel timedList({List<TodoItem>? items}) {
      final due = DateTime.now().add(const Duration(hours: 2));
      return MockBox.createMockList(
        'Shopping',
        0,
        items: items ?? [TodoItem(text: 'Milk')],
        dueDate: due,
        hasDueTime: true,
      );
    }

    Future<void> saveListWithTime(WidgetTester tester) async {
      await tester.tap(find.byKey(const Key('detailOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<void>, 'Due date'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('dueSheetPickTime')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();
    }

    testWidgets('completing an item updates the list reminder body', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(text: 'Milk'),
          TodoItem(text: 'Bread'),
        ],
      );
      await mockBox.putList(list);
      await pumpDetail(tester);

      final milkRow = find.widgetWithText(ListTile, 'Milk');
      await tester.tap(
        find.descendant(of: milkRow, matching: find.byType(Checkbox)),
      );
      await tester.pumpAndSettle();

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForList(list.id));
      expect(notification.title, 'Shopping');
      expect(notification.body, 'Bread');
    });

    testWidgets('deleting an item updates the list reminder body', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(text: 'Milk'),
          TodoItem(text: 'Bread'),
        ],
      );
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled, hasLength(1));
      scheduler.cancelled.clear();
      await pumpDetail(tester);

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.last.body, 'Bread');
      expect(scheduler.cancelled, isEmpty);
    });

    testWidgets('adding an item updates the list reminder body', (
      tester,
    ) async {
      final list = timedList();
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled.single.body, 'Milk');
      await pumpDetail(tester);

      await tester.enterText(find.byKey(const Key('addItemField')), 'Bread');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.last.body, 'Milk, Bread');
    });

    testWidgets('giving a list a due time schedules its reminder', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      await saveListWithTime(tester);

      final notification = scheduler.scheduled.single;
      final list = StorageService().getList('Shopping')!;
      expect(notification.id, notificationIdForList(list.id));
      expect(notification.title, 'Shopping');
      expect(notification.body, 'Milk');
      expect(list.dueDate, isNotNull);
      expect(list.hasDueTime, isTrue);
    });

    testWidgets('a denied permission offers the settings deep link', (
      tester,
    ) async {
      scheduler
        ..enabled = false
        ..permissionGranted = false;
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      await saveListWithTime(tester);

      expect(find.text('Turn on due date reminders'), findsOneWidget);
      await tester.tap(find.text('Turn on notifications'));
      await tester.pumpAndSettle();

      expect(scheduler.settingsOpened, isTrue);
    });

    testWidgets('an already granted permission skips the explanation', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      await saveListWithTime(tester);

      expect(find.text('Turn on due date reminders'), findsNothing);
      expect(scheduler.settingsOpened, isFalse);
    });

    testWidgets('declining the explanation is remembered for later saves', (
      tester,
    ) async {
      scheduler
        ..enabled = false
        ..permissionGranted = false;
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await pumpDetail(tester);

      await saveListWithTime(tester);
      expect(find.text('Turn on due date reminders'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await saveListWithTime(tester);

      expect(find.text('Turn on due date reminders'), findsNothing);
      expect(scheduler.settingsOpened, isFalse);
    });

    testWidgets('undoing a delete restores the list reminder', (tester) async {
      final list = timedList();
      await mockBox.putList(list);
      await pumpDetail(tester);

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();
      expect(scheduler.scheduled, isEmpty);
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForList(list.id));
      expect(notification.title, 'Shopping');
      expect(notification.body, 'Milk');
    });

    testWidgets('renaming the list moves its reminder', (tester) async {
      final list = timedList();
      await mockBox.putList(list);
      await pumpDetail(tester);

      await tester.tap(find.text('Shopping'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextField),
        ),
        'Groceries',
      );
      await tester.tap(find.text('Rename'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.single.title, 'Groceries');
      expect(scheduler.scheduled.last.payload, 'pandoo://list/Groceries');
    });

    testWidgets('editing an item updates the list reminder body', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(id: 'milk', text: 'Milk'),
          TodoItem(id: 'bread', text: 'Bread', order: 1),
        ],
      );
      await mockBox.putList(list);
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(const Key('editItemField-milk')),
        'Oat milk',
      );
      await tester.tap(find.byTooltip('Save'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.last.body, 'Oat milk, Bread');
    });

    testWidgets('undoing an item edit restores the list reminder body', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(id: 'milk', text: 'Milk'),
          TodoItem(id: 'bread', text: 'Bread', order: 1),
        ],
      );
      await mockBox.putList(list);
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      await tester.enterText(
        find.byKey(const Key('editItemField-milk')),
        'Oat milk',
      );
      await tester.tap(find.byTooltip('Save'));
      await tester.pumpAndSettle();
      expect(scheduler.scheduled.last.body, 'Oat milk, Bread');

      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.last.body, 'Milk, Bread');
    });

    testWidgets('adding a subtask to a timed list arms the reminder', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(id: 'parent', text: 'Clean the flat', isCompleted: true),
        ],
      );
      await mockBox.putList(list);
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

      final notification = scheduler.scheduled.single;
      expect(notification.id, notificationIdForList(list.id));
      expect(notification.body, 'Kitchen');
    });

    testWidgets('reordering items updates the reminder body order', (
      tester,
    ) async {
      final list = timedList(
        items: [
          TodoItem(id: 'milk', text: 'Milk'),
          TodoItem(id: 'bread', text: 'Bread', order: 1),
        ],
      );
      await mockBox.putList(list);
      await service.syncWindow();
      expect(scheduler.scheduled.single.body, 'Milk, Bread');
      await pumpDetail(tester);

      final gesture = await tester.startGesture(
        tester.getCenter(find.byKey(const ValueKey('milk')).first),
      );
      await tester.pump(const Duration(milliseconds: 600));
      await gesture.moveBy(const Offset(0, 8));
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Bread')));
      await tester.pump();
      await gesture.up();
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.last.body, 'Bread, Milk');
    });

    testWidgets('an item edit on an undated list schedules nothing', (
      tester,
    ) async {
      final list = MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(text: 'Milk')],
      );
      await mockBox.putList(list);
      await pumpDetail(tester);

      await openItemEditor(tester, 'Milk');
      final id = StorageService().getList('Shopping')!.items.single.id;
      await tester.enterText(find.byKey(Key('editItemField-$id')), 'Bread');
      await tester.tap(find.byTooltip('Save'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled, isEmpty);
      expect(scheduler.cancelled, [notificationIdForList(list.id)]);
    });
  });
}
