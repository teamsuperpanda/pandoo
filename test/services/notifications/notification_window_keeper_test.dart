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
    late ListModel list;

    setUp(() async {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      await StorageService().markLegacyItemRemindersSwept();
      scheduler = FakeNotificationScheduler();
      service = NotificationService.withScheduler(scheduler);
      list = MockBox.createMockList(
        'Shopping',
        0,
        items: [TodoItem(id: 'milk', text: 'Milk')],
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
      await mockBox.putList(list);
      await tester.pumpWidget(harness());
      expect(scheduler.scheduled, isEmpty);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
      await tester.pump();
      expect(scheduler.scheduled, isEmpty);

      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pump();

      expect(scheduler.scheduled.single.id, notificationIdForList(list.id));
    });
  });
}
