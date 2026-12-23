import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/haptics.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';

import 'helpers/widget_wrapper.dart';
import 'widgets/helpers/mock_box.dart';

const light = 'HapticFeedbackType.lightImpact';

class _MemorySettingsBox extends Fake implements Box<Settings> {
  _MemorySettingsBox(this.stored);

  Settings stored;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => stored;

  @override
  Future<void> put(dynamic key, Settings value) async => stored = value;
}

void main() {
  group('Haptics', () {
    late MockBox mockBox;
    final haptics = <String>[];

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
      SettingsService.setTestInstance(_MemorySettingsBox(Settings()));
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

    testWidgets('adding an item fires a light impact', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, 'Milk');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(haptics, [light]);
    });

    testWidgets('toggling an item fires a light impact', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byType(ListTile));
      await tester.pumpAndSettle();

      expect(haptics, [light]);
    });

    testWidgets('deleting an item fires a light impact', (tester) async {
      await mockBox.putList(
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(haptics, [light]);
    });

    testWidgets('cleaning completed items fires a light impact', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [TodoItem(text: 'Done', isCompleted: true)],
        ),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.cleaning_services_rounded));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Clean'));
      await tester.pumpAndSettle();

      expect(haptics, [light]);
    });

    testWidgets('pinning a list fires a light impact', (tester) async {
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: ListCard(
              title: 'Shopping',
              itemCount: 0,
              index: 0,
              pinned: false,
              onTap: () {},
              onDelete: () {},
              onRename: (_) {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      final dismissible = tester.widget<Dismissible>(find.byType(Dismissible));
      await dismissible.confirmDismiss!(DismissDirection.startToEnd);
      await tester.pumpAndSettle();

      expect(haptics, [light]);
    });

    testWidgets('scrolling and rebuilding fire no haptic', (tester) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Shopping',
          0,
          items: [for (var i = 0; i < 30; i++) TodoItem(text: 'Item $i')],
        ),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.byType(AnimatedList), const Offset(0, -600));
      await tester.pumpAndSettle();

      expect(haptics, isEmpty);
    });

    testWidgets('disabled haptics fires no impact', (tester) async {
      SettingsService.setTestInstance(
        _MemorySettingsBox(Settings(hapticsEnabled: false)),
      );
      await mockBox.putList(MockBox.createMockList('Shopping', 0));
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextField).last, 'Milk');
      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(haptics, isEmpty);
    });
  });

  group('lightHaptic', () {
    final haptics = <String>[];

    setUp(() {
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

    testWidgets('respects an explicit enabled flag', (tester) async {
      lightHaptic(enabled: false);
      expect(haptics, isEmpty);

      lightHaptic(enabled: true);
      await tester.pump();
      expect(haptics, [light]);
    });

    testWidgets('follows the saved setting', (tester) async {
      SettingsService.setTestInstance(
        _MemorySettingsBox(Settings(hapticsEnabled: false)),
      );
      lightHaptic();
      expect(haptics, isEmpty);

      SettingsService.setTestInstance(_MemorySettingsBox(Settings()));
      lightHaptic();
      await tester.pump();
      expect(haptics, [light]);
    });
  });
}
