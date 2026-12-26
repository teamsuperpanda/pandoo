import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';
import 'package:pandoo/widgets/onboarding/onboarding_welcome.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

class _MockSettingsBox extends Fake implements Box<Settings> {
  _MockSettingsBox(Settings settings) : _settings = settings;

  Settings _settings;
  Error? putError;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => _settings;

  @override
  Future<void> put(dynamic key, Settings value) async {
    final error = putError;
    if (error != null) throw error;
    _settings = value;
  }

  @override
  bool get isOpen => true;
}

void main() {
  group('First run', () {
    late MockBox listsBox;
    late _MockSettingsBox settingsBox;
    final haptics = <String>[];

    const light = 'HapticFeedbackType.lightImpact';

    void useSettings(Settings settings) {
      settingsBox = _MockSettingsBox(settings);
      SettingsService.setTestInstance(settingsBox);
    }

    Future<void> settle(WidgetTester tester) async {
      await tester.pump();
      await tester.pumpAndSettle();
    }

    Future<void> openLastCard(WidgetTester tester) async {
      await tester.tap(find.text('Next'));
      await settle(tester);
      await tester.tap(find.text('Next'));
      await settle(tester);
    }

    setUp(() {
      listsBox = MockBox();
      StorageService.setTestInstance(listsBox);
      useSettings(Settings(fabAnimation: false));
      haptics.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'HapticFeedback.vibrate') {
              haptics.add(call.arguments as String);
            }
            return null;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    testWidgets('shows as a dialog when there are no lists and it was not '
        'dismissed', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingWelcome), findsOneWidget);
      expect(find.text('Welcome to Pandoo'), findsOneWidget);
      expect(find.text('Next'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(find.byType(ShowLists), findsNothing);
    });

    testWidgets('programmatic pop persists the flag', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingWelcome), findsOneWidget);
      Navigator.of(
        tester.element(find.byType(HomeScreen)),
      ).popUntil((route) => route.isFirst);
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('swipes through the three cards to the last action', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Welcome to Pandoo'), findsOneWidget);
      expect(find.text('Swipe to see more'), findsNothing);
      await tester.drag(find.byType(PageView), const Offset(-500, 0));
      await tester.pumpAndSettle();
      expect(find.text('Your lists stay on this device'), findsOneWidget);
      expect(find.text('Swipe to see more'), findsOneWidget);
      await tester.drag(find.byType(PageView), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(find.text('Find things fast'), findsOneWidget);
      expect(find.text('Swipe to see more'), findsNothing);
      expect(find.text('Get started'), findsOneWidget);
      expect(find.text('Start with a sample list'), findsOneWidget);
      expect(find.text('Next'), findsNothing);
    });

    testWidgets('is hidden when a list already exists', (tester) async {
      await listsBox.putList(MockBox.createMockList('Existing', 0));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(ShowLists), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('is hidden when the setting was dismissed', (tester) async {
      useSettings(Settings(fabAnimation: false, onboardingDismissed: true));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(find.text('No lists yet...'), findsOneWidget);
    });

    testWidgets('the home FAB opens the new list dialog', (tester) async {
      useSettings(Settings(fabAnimation: false, onboardingDismissed: true));

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Create a list'), findsNothing);
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.byType(TextFormField), findsOneWidget);
    });

    testWidgets('the sample action creates a Groceries list and undo removes '
        'it', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Start with a sample list'));
      await settle(tester);

      final list = StorageService().getList('Groceries');
      expect(list, isNotNull);
      expect(
        list!.items.map((item) => item.text),
        orderedEquals(['Milk', 'Eggs', 'Bread']),
      );
      expect(SettingsService().getOnboardingDismissed(), isTrue);
      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.text('Sample list added'), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);

      await tester.tap(find.text('Undo'));
      await settle(tester);

      expect(StorageService().getList('Groceries'), isNull);
      expect(find.byType(HomeEmptyState), findsOneWidget);
    });

    testWidgets('the sample action and undo fire a light haptic', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Start with a sample list'));
      await settle(tester);
      expect(haptics, [light]);

      await tester.tap(find.text('Undo'));
      await settle(tester);
      expect(haptics, [light, light]);
    });

    testWidgets('a failed flag write after the sample still offers undo and '
        'reports the flag failure', (tester) async {
      settingsBox.putError = StateError('disk full');

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Start with a sample list'));
      await settle(tester);

      expect(StorageService().getList('Groceries'), isNotNull);
      expect(find.text('Sample list added'), findsOneWidget);
      expect(find.text('Undo'), findsOneWidget);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsNothing,
      );

      await tester.tap(find.text('Undo'));
      await settle(tester);

      expect(StorageService().getList('Groceries'), isNull);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
    });

    testWidgets('creating a list does not open the style picker', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Skip'));
      await settle(tester);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'Mine');
      await tester.tap(find.widgetWithText(TextButton, 'Add new list...'));
      await settle(tester);

      expect(find.text('Customize list'), findsNothing);
      expect(find.byType(ListStyleDialog), findsNothing);
      final list = StorageService().getList('Mine');
      expect(list, isNotNull);
      expect(list!.icon, isNull);
      expect(list.color, isNull);
    });

    testWidgets('skip dismisses the welcome and persists the flag', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('starting dismisses the welcome and persists the flag', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Get started'));
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
      expect(StorageService().getAllLists(), isEmpty);
    });

    testWidgets('the system back gesture records the flag and closes', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingWelcome), findsOneWidget);

      await tester.binding.handlePopRoute();
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeScreen), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('tapping outside the dialog does not dismiss it', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tapAt(const Offset(5, 5));
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsOneWidget);
      expect(SettingsService().getOnboardingDismissed(), isFalse);
    });

    testWidgets('a failed flag write still closes and reports the failure', (
      tester,
    ) async {
      settingsBox.putError = StateError('disk full');

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(SettingsService().getOnboardingDismissed(), isFalse);
    });

    testWidgets('a failed sample write still closes and reports the failure', (
      tester,
    ) async {
      listsBox.putError = StateError('write failed');

      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Start with a sample list'));
      await settle(tester);

      expect(find.byType(OnboardingWelcome), findsNothing);
      expect(find.byType(HomeEmptyState), findsOneWidget);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
      expect(StorageService().getList('Groceries'), isNull);
      expect(SettingsService().getOnboardingDismissed(), isTrue);
    });

    testWidgets('a failed sample removal is caught and reports the failure', (
      tester,
    ) async {
      await tester.pumpWidget(wrapWithMaterialApp(const HomeScreen()));
      await tester.pumpAndSettle();
      await openLastCard(tester);

      await tester.tap(find.text('Start with a sample list'));
      await settle(tester);
      listsBox.deleteError = StateError('delete failed');

      await tester.tap(find.text('Undo'));
      await settle(tester);

      expect(tester.takeException(), isNull);
      expect(StorageService().getList('Groceries'), isNotNull);
      expect(find.text('Sample list added'), findsNothing);
      expect(
        find.text('The change could not be saved. Try again.'),
        findsOneWidget,
      );
    });
  });
}
