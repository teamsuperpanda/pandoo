import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';
import 'package:pandoo/widgets/onboarding/first_run_view.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

class _MockSettingsBox extends Fake implements Box<Settings> {
  _MockSettingsBox(Settings settings) : _settings = settings;

  Settings _settings;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => _settings;

  @override
  Future<void> put(dynamic key, Settings value) async => _settings = value;

  @override
  bool get isOpen => true;
}

void main() {
  group('First run', () {
    late MockBox listsBox;

    void useSettings(Settings settings) {
      SettingsService.setTestInstance(_MockSettingsBox(settings));
    }

    setUp(() {
      listsBox = MockBox();
      StorageService.setTestInstance(listsBox);
      useSettings(Settings(fabAnimation: false));
    });

    testWidgets('shows when there are no lists and it was not dismissed', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(FirstRunView), findsOneWidget);
      expect(find.text('Welcome to Pandoo'), findsOneWidget);
      expect(find.text('Create your first list'), findsOneWidget);
      expect(find.text('Start with a sample list'), findsOneWidget);
      expect(find.byType(ShowLists), findsNothing);
    });

    testWidgets('is hidden when a list already exists', (tester) async {
      await listsBox.putList(MockBox.createMockList('Existing', 0));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(FirstRunView), findsNothing);
      expect(find.byType(ShowLists), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('is hidden when the setting was dismissed', (tester) async {
      useSettings(Settings(fabAnimation: false, onboardingDismissed: true));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(FirstRunView), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(find.text('No lists yet'), findsOneWidget);
    });

    testWidgets('the home empty CTA opens the new list dialog', (tester) async {
      useSettings(Settings(fabAnimation: false, onboardingDismissed: true));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.widgetWithText(FilledButton, 'Create a list'));
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('the sample action creates a Groceries list and opens it', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Start with a sample list'));
      await tester.pumpAndSettle();
      await tester.pump();
      await tester.pumpAndSettle();

      final list = StorageService().getList('Groceries');
      expect(list, isNotNull);
      expect(
        list!.items.map((item) => item.text),
        orderedEquals(['Milk', 'Eggs', 'Bread']),
      );
      expect(SettingsService().getOnboardingDismissed(), isTrue);
      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('creating a list offers the style picker', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Create your first list'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Mine');
      await tester.tap(find.widgetWithText(FilledButton, 'Add new list...'));
      await tester.pumpAndSettle();

      expect(find.text('Customize list'), findsOneWidget);
      await tester.tap(find.byKey(const Key('listStyleColor-blue')));
      await tester.tap(find.byKey(const Key('listStyleIcon-star')));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();

      final list = StorageService().getList('Mine')!;
      expect(list.icon, 'star');
      expect(list.color, const Color(0xFF2196F3).toARGB32());
    });

    testWidgets('skip dismisses the first-run screen and persists the flag', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.byType(FirstRunView), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('creating a list dismisses the first-run screen', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Create your first list'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Mine');
      await tester.tap(find.widgetWithText(FilledButton, 'Add new list...'));
      await tester.pumpAndSettle();

      expect(StorageService().getList('Mine'), isNotNull);
      expect(find.byType(FirstRunView), findsNothing);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });
  });
}
