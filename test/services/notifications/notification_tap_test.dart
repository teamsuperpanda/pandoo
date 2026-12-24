import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/notification_scheduler.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../../helpers/fake_notification_scheduler.dart';
import '../../widgets/helpers/mock_box.dart';

void main() {
  group('notificationIdForItem', () {
    test('is stable for the same id and differs between ids', () {
      expect(notificationIdForItem('item_a'), notificationIdForItem('item_a'));
      expect(
        notificationIdForItem('item_a'),
        isNot(notificationIdForItem('item_b')),
      );
      expect(notificationIdForItem('item_a'), isNonNegative);
    });
  });

  group('notification taps', () {
    late MockBox mockBox;
    late FakeNotificationScheduler scheduler;
    late NotificationService service;
    late DeepLinkService links;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      scheduler = FakeNotificationScheduler();
      service = NotificationService.withScheduler(scheduler);
      links = DeepLinkService();
    });

    tearDown(() async {
      await service.dispose();
      await scheduler.dispose();
      await links.stop();
    });

    Widget harness() => MaterialApp(
      navigatorKey: links.navigatorKey,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: const Scaffold(body: Text('home')),
    );

    testWidgets('a tapped notification opens its list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      service.attach(links);
      await tester.pumpWidget(harness());

      scheduler.tap('pandoo://list/Shopping');
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Shopping'), findsOneWidget);
    });

    testWidgets('a tapped notification for a missing list stays put', (
      tester,
    ) async {
      service.attach(links);
      await tester.pumpWidget(harness());

      scheduler.tap('pandoo://list/Missing');
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsNothing);
      expect(find.text('No list named "Missing"'), findsOneWidget);
    });

    testWidgets('the notification that launched a cold start opens its list', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      scheduler.launchPayload = 'pandoo://list/Shopping';
      await tester.pumpWidget(harness());

      await service.deliverLaunchTap(links);
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });
  });
}
