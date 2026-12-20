import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/notifications/notification_window_keeper.dart';
import 'package:pandoo/services/storage_service.dart';

import '../../helpers/fake_notification_scheduler.dart';
import '../../helpers/widget_wrapper.dart';
import '../../widgets/helpers/mock_box.dart';

void main() {
  group('NotificationWindowKeeper', () {
    late MockBox mockBox;
    late FakeNotificationScheduler scheduler;
    late NotificationService service;
    late TodoItem item;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      scheduler = FakeNotificationScheduler();
      service = NotificationService.withScheduler(scheduler);
      item = TodoItem(
        id: 'soon',
        text: 'Milk',
        dueDate: DateTime.now().add(const Duration(hours: 2)),
        hasDueTime: true,
      );
    });

    tearDown(() async {
      await service.dispose();
      await scheduler.dispose();
    });

    Widget harness() => wrapWithMaterialApp(
      NotificationWindowKeeper(service: service, child: const SizedBox()),
    );

    testWidgets('returning to the foreground re-arms the window', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await tester.pumpWidget(harness());
      expect(scheduler.scheduled, isEmpty);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(scheduler.scheduled, isEmpty);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      expect(scheduler.scheduled.single.id, notificationIdForItem(item.id));
    });

    testWidgets('a failed rollover is logged and the window still re-arms', (
      tester,
    ) async {
      final lapsed = TodoItem(
        id: 'lapsed',
        text: 'Pay rent',
        dueDate: DateTime(2020, 1, 1, 7),
        hasDueTime: true,
        recurrenceIndex: RecurrenceFrequency.daily.index,
      );
      await mockBox.putList(
        MockBox.createMockList('Chores', 0, items: [lapsed, item]),
      );
      mockBox.putError = StateError('disk full');
      final logs = <String>[];
      debugPrint = (message, {wrapWidth}) => logs.add(message ?? '');
      try {
        await tester.pumpWidget(harness());

        tester.binding.handleAppLifecycleStateChanged(
          AppLifecycleState.resumed,
        );
        await tester.pump();

        expect(
          logs.any((line) => line.contains('Recurring rollover failed')),
          isTrue,
        );
        expect(scheduler.scheduled.single.id, notificationIdForItem(item.id));
      } finally {
        debugPrint = debugPrintSynchronously;
      }
    });
  });
}
