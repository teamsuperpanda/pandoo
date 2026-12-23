import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/layout/app_layout.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';
import 'package:pandoo/widgets/shared/add_input_bar.dart';

import '../helpers/test_helpers.dart';
import '../helpers/widget_wrapper.dart';

void main() {
  Directory? hiveDir;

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
    final box = await Hive.openBox<Settings>('settings_db');
    await box.put(
      'app_settings',
      Settings(fabAnimation: false, onboardingDismissed: true),
    );
    SettingsService.setTestInstance(box);
    final lists = Hive.box<ListModel>(StorageService.listsBoxName);
    await lists.clear();
    await StorageService().addList(
      'Groceries',
      items: ['Milk', 'Eggs', 'Bread', 'Bananas', 'Coffee'],
    );
    await StorageService().addList('Reading', items: ['Clean Code']);
  });

  tearDownAll(() async {
    await Hive.close();
    hiveDir?.deleteSync(recursive: true);
  });

  void setViewport(WidgetTester tester, Size size) {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
  }

  Future<void> openGroceries(WidgetTester tester) async {
    await tester.tap(find.text('0 of 5 completed'));
    await tester.pumpAndSettle();
  }

  group('tablet layout', () {
    testWidgets('keeps the lists and the opened list side by side', (
      tester,
    ) async {
      setViewport(tester, const Size(1024, 1366));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(ShowLists), findsOneWidget);
      expect(find.byType(DetailScreen), findsNothing);

      await openGroceries(tester);

      expect(find.byType(ShowLists), findsOneWidget);
      expect(find.byType(DetailScreen), findsOneWidget);
      // The pane replaces the push, so there is no route to pop back to.
      expect(find.byIcon(Icons.arrow_back), findsNothing);
    });

    testWidgets('the list pane stays a usable width', (tester) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      final pane = tester.getRect(find.byType(ShowLists));
      expect(pane.width, lessThanOrEqualTo(listPaneWidth));
      expect(pane.width, greaterThan(listPaneWidth / 2));
    });

    testWidgets('caps the detail content width in the second pane', (
      tester,
    ) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      final field = tester.getRect(find.byKey(const Key('searchField')));
      expect(field.width, lessThanOrEqualTo(maxContentWidth));
    });

    testWidgets('lifts the add bar above the on-screen keyboard', (
      tester,
    ) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      tester.view.viewInsets = const FakeViewPadding(bottom: 320);
      addTearDown(tester.view.resetViewInsets);
      await tester.pumpAndSettle();

      final bar = tester.getRect(find.byType(AddInputBar));
      expect(bar.bottom, lessThanOrEqualTo(1024 - 320));
      expect(tester.takeException(), isNull);
    });
    testWidgets('keeps the pane open when the open list is renamed', (
      tester,
    ) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      // Renaming from the card reaches the pane as a new title on the list
      // that keeps its id.
      await tester.runAsync(
        () => StorageService().renameList('Groceries', 'Shopping'),
      );
      await tester.pumpAndSettle();

      expect(find.byType(ShowLists), findsOneWidget);
      expect(find.byType(DetailScreen), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(DetailScreen),
          matching: find.text('Shopping'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('system back closes the pane and stays on the list', (
      tester,
    ) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      // The binding's system back path calls maybePop on the root route.
      await tester.state<NavigatorState>(find.byType(Navigator)).maybePop();
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsNothing);
      expect(find.byType(ShowLists), findsOneWidget);
    });

    testWidgets('a deleted list clears the pane for good', (tester) async {
      setViewport(tester, const Size(1366, 1024));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      await tester.runAsync(() => StorageService().deleteList('Groceries'));
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsNothing);

      // A new list that happens to reuse the name must not reopen the pane.
      await tester.runAsync(() => StorageService().addList('Groceries'));
      await tester.pumpAndSettle();
      expect(find.byType(DetailScreen), findsNothing);
    });
  });

  group('phone layout', () {
    testWidgets('still pushes the detail screen over the lists', (
      tester,
    ) async {
      setViewport(tester, const Size(400, 800));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openGroceries(tester);

      expect(find.byType(DetailScreen), findsOneWidget);
      // The pushed screen keeps its back button.
      expect(find.byIcon(Icons.arrow_back), findsOneWidget);
    });
  });

  testWidgets('caps the content width of a pushed detail on a wide screen', (
    tester,
  ) async {
    setViewport(tester, const Size(1200, 800));

    await tester.pumpWidget(
      wrapWithMaterialApp(const DetailScreen(listTitle: 'Groceries')),
    );
    await tester.pumpAndSettle();

    final field = tester.getRect(find.byKey(const Key('searchField')));
    expect(field.width, lessThanOrEqualTo(maxContentWidth));
    expect(field.center.dx, closeTo(600, 1));
  });
}
