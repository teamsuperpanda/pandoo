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

void main() {
  group('DetailScreen reminders', () {
    late MockBox mockBox;
    late FakeNotificationScheduler scheduler;
    late NotificationService service;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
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

    /// A couple of minutes ahead, so the reminder is still schedulable when the
    /// time picker is dismissed with its initial value.
    DateTime soonDueDate() {
      final now = DateTime.now().add(const Duration(minutes: 2));
      return DateTime(now.year, now.month, now.day, now.hour, now.minute);
    }

    TodoItem futureTimedItem() {
      final due = DateTime.now().add(const Duration(hours: 2));
      return TodoItem(text: 'Milk', dueDate: due, hasDueTime: true);
    }

    testWidgets('completing an item cancels its reminder', (tester) async {
      final item = futureTimedItem();
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.tap(find.byType(Checkbox));
      await tester.pumpAndSettle();

      expect(scheduler.cancelled, contains(notificationIdForItem(item.id)));
      expect(scheduler.scheduled, isEmpty);
    });

    testWidgets('deleting an item cancels its reminder', (tester) async {
      final item = futureTimedItem();
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(scheduler.cancelled, contains(notificationIdForItem(item.id)));
    });

    testWidgets('giving an item a due time schedules its reminder', (
      tester,
    ) async {
      final due = soonDueDate();
      final item = TodoItem(text: 'Milk', dueDate: due);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.longPress(find.text('Milk'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key('dueTimeButton-${item.id}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(scheduler.scheduled, hasLength(1));
      expect(scheduler.scheduled.single.listName, 'Shopping');
    });

    testWidgets('a denied permission offers the settings deep link', (
      tester,
    ) async {
      scheduler
        ..enabled = false
        ..permissionGranted = false;
      final due = soonDueDate();
      final item = TodoItem(text: 'Milk', dueDate: due);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.longPress(find.text('Milk'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key('dueTimeButton-${item.id}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.text('Turn on due date reminders'), findsOneWidget);
      await tester.tap(find.text('Turn on notifications'));
      await tester.pumpAndSettle();

      expect(scheduler.settingsOpened, isTrue);
    });

    testWidgets('an already granted permission skips the explanation', (
      tester,
    ) async {
      final due = soonDueDate();
      final item = TodoItem(text: 'Milk', dueDate: due);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.longPress(find.text('Milk'));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(Key('dueTimeButton-${item.id}')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(find.text('Turn on due date reminders'), findsNothing);
      expect(scheduler.settingsOpened, isFalse);
    });

    testWidgets('declining the explanation is remembered for later saves', (
      tester,
    ) async {
      scheduler
        ..enabled = false
        ..permissionGranted = false;
      final due = soonDueDate();
      final item = TodoItem(text: 'Milk', dueDate: due);
      final second = TodoItem(text: 'Bread', dueDate: due);
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item, second]),
      );
      await pumpDetail(tester);

      Future<void> giveTime(TodoItem target) async {
        await tester.longPress(find.text(target.text));
        await tester.pumpAndSettle();
        await tester.tap(find.byKey(Key('dueTimeButton-${target.id}')));
        await tester.pumpAndSettle();
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
      }

      await giveTime(item);
      expect(find.text('Turn on due date reminders'), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      await giveTime(second);

      expect(find.text('Turn on due date reminders'), findsNothing);
      expect(scheduler.settingsOpened, isFalse);
    });

    testWidgets('undoing a delete restores the reminder', (tester) async {
      final item = futureTimedItem();
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await pumpDetail(tester);

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Undo'));
      await tester.pumpAndSettle();

      expect(scheduler.cancelled, contains(notificationIdForItem(item.id)));
      expect(scheduler.scheduled.single.id, notificationIdForItem(item.id));
      expect(scheduler.scheduled.single.listName, 'Shopping');
    });

    testWidgets('renaming the list moves its reminders', (tester) async {
      final item = futureTimedItem();
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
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

      expect(scheduler.scheduled.single.listName, 'Groceries');
      expect(scheduler.scheduled.last.payload, 'pandoo://list/Groceries');
    });
  });
}
