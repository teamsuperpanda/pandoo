import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/core/widget_snapshot.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/main.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/fake_notification_scheduler.dart';
import '../helpers/test_helpers.dart';
import '../widgets/helpers/mock_box.dart';

void main() {
  late MockBox mockBox;
  late DeepLinkService deepLinks;

  setUp(() {
    mockBox = MockBox();
    StorageService.setTestInstance(mockBox);
    deepLinks = DeepLinkService();
  });

  tearDown(() async {
    await deepLinks.stop();
  });

  Widget harness() => MaterialApp(
    navigatorKey: deepLinks.navigatorKey,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: const Scaffold(body: Text('home')),
  );

  group('handleUri', () {
    testWidgets('opens an existing list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://list/Shopping'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Shopping'), findsOneWidget);
    });

    testWidgets('opens a list ignoring case, as an intent may name it', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping List', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://list/shopping%20list'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('Shopping List'), findsOneWidget);
    });

    testWidgets('opens the exact-case list when two differ only by case', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Work', 0));
      await mockBox.putList(MockBox.createMockList('work', 1));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://list/work'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
      expect(find.text('work'), findsOneWidget);
      expect(find.text('Work'), findsNothing);
    });

    testWidgets('shows a message for a missing list', (tester) async {
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://list/Missing'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsNothing);
      expect(find.byType(SnackBar), findsOneWidget);
      expect(find.text('No list named "Missing"'), findsOneWidget);
    });

    testWidgets('opens the list that holds an item', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/Shopping/item/${item.id}'),
      );
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('shows a message for a missing item', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://list/Shopping/item/gone'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsNothing);
      expect(find.text('That item is no longer in "Shopping"'), findsOneWidget);
    });

    testWidgets('completes an item opened from a widget', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        buildCompleteItemLink(listName: 'Shopping', itemId: item.id),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isTrue,
      );
      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('does not complete an item that is gone', (tester) async {
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [item]),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        buildCompleteItemLink(listName: 'Shopping', itemId: 'gone'),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')!.items.single.isCompleted,
        isFalse,
      );
      expect(find.text('That item is no longer in "Shopping"'), findsOneWidget);
    });

    testWidgets('adds an item to an existing list', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/Shopping/add?text=Milk'),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping')?.items.map((item) => item.text),
        ['Milk'],
      );
      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('adds to a list ignoring case, as an intent may name it', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping List', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/shopping%20list/add?text=Milk'),
      );
      await tester.pumpAndSettle();

      expect(
        StorageService().getList('Shopping List')!.items.single.text,
        'Milk',
      );
      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('does not add an item to a missing list', (tester) async {
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/Missing/add?text=Milk'),
      );
      await tester.pumpAndSettle();

      expect(mockBox.get('Missing'), isNull);
      expect(find.text('No list named "Missing"'), findsOneWidget);
    });

    testWidgets('shows a storage error when adding an item fails', (
      tester,
    ) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      mockBox.putError = Error();
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/Shopping/add?text=Milk'),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(find.byType(DetailScreen), findsNothing);
    });

    testWidgets('opens Today', (tester) async {
      await mockBox.putList(MockBox.createMockList('Today', 0));
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://today'));
      await tester.pumpAndSettle();

      expect(find.byType(AgendaScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('opens Today when no list is named Today', (tester) async {
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('pandoo://today'));
      await tester.pumpAndSettle();

      expect(find.byType(AgendaScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('opens Today from the widget snapshot link', (tester) async {
      final snapshot = buildWidgetSnapshot(
        lists: const [],
        listName: null,
        title: 'Today',
        now: DateTime(2026, 12, 11, 12),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(snapshot.openUri);
      await tester.pumpAndSettle();

      expect(find.byType(AgendaScreen), findsOneWidget);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('shows a message for a link it cannot parse', (tester) async {
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(Uri.parse('https://example.com/x'));
      await tester.pumpAndSettle();

      expect(find.text('That is not a Pandoo link'), findsOneWidget);
    });

    testWidgets('completing an item updates a timed list reminder', (
      tester,
    ) async {
      final scheduler = FakeNotificationScheduler();
      final previous = NotificationService.overrideInstance;
      NotificationService.overrideInstance = NotificationService.withScheduler(
        scheduler,
      );
      addTearDown(() async {
        NotificationService.overrideInstance = previous;
        await scheduler.dispose();
      });
      final item = TodoItem(text: 'Milk');
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [
            item,
            TodoItem(text: 'Bread'),
          ],
          dueDate: DateTime.now().add(const Duration(hours: 2)),
          hasDueTime: true,
        ),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        buildCompleteItemLink(listName: 'Shopping', itemId: item.id),
      );
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.single.body, 'Bread');
    });

    testWidgets('adding an item updates a timed list reminder', (tester) async {
      final scheduler = FakeNotificationScheduler();
      final previous = NotificationService.overrideInstance;
      NotificationService.overrideInstance = NotificationService.withScheduler(
        scheduler,
      );
      addTearDown(() async {
        NotificationService.overrideInstance = previous;
        await scheduler.dispose();
      });
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Milk')],
          dueDate: DateTime.now().add(const Duration(hours: 2)),
          hasDueTime: true,
        ),
      );
      await tester.pumpWidget(harness());

      await deepLinks.handleUri(
        Uri.parse('pandoo://list/Shopping/add?text=Eggs'),
      );
      await tester.pumpAndSettle();

      expect(scheduler.scheduled.single.body, 'Milk, Eggs');
    });
  });

  group('MyApp link wiring', () {
    Directory? hiveDir;
    late StreamController<Uri> platformLinks;

    setUpAll(() async {
      hiveDir = await initializeHiveForTesting();
      if (!Hive.isAdapterRegistered(2)) {
        Hive.registerAdapter(SettingsAdapter());
      }
      if (!Hive.isAdapterRegistered(100)) {
        Hive.registerAdapter(ThemeModeAdapter());
      }
      if (!Hive.isAdapterRegistered(101)) {
        Hive.registerAdapter(LocaleAdapter());
      }
    });

    setUp(() async {
      platformLinks = StreamController<Uri>.broadcast();
      if (Hive.isBoxOpen('settings_db')) {
        await Hive.box<Settings>('settings_db').close();
      }
      await Hive.deleteBoxFromDisk('settings_db');
      final settingsBox = await Hive.openBox<Settings>('settings_db');
      await settingsBox.put(
        'app_settings',
        Settings(onboardingDismissed: true),
      );
      SettingsService.setTestInstance(settingsBox);
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
    });

    tearDown(() async {
      await platformLinks.close();
    });

    tearDownAll(() async {
      await Hive.close();
      hiveDir?.deleteSync(recursive: true);
    });

    testWidgets('opens a list from a link delivered at cold start', (
      tester,
    ) async {
      await tester.pumpWidget(MyApp(linkStream: platformLinks.stream));
      await tester.pump();

      platformLinks.add(Uri.parse('pandoo://list/Shopping'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('opens a list from a link delivered while running', (
      tester,
    ) async {
      await tester.pumpWidget(MyApp(linkStream: platformLinks.stream));
      await tester.pumpAndSettle();

      platformLinks.add(Uri.parse('pandoo://list/Shopping'));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });
  });
}
