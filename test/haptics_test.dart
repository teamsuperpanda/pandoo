import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/lists/list_card.dart';

import 'helpers/widget_wrapper.dart';
import 'widgets/helpers/mock_box.dart';

const light = 'HapticFeedbackType.lightImpact';
const medium = 'HapticFeedbackType.mediumImpact';

void main() {
  group('Haptics', () {
    late MockBox mockBox;
    final haptics = <String>[];

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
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
      await mockBox.put('Shopping', MockBox.createMockList('Shopping', 0));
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
      await mockBox.put(
        'Shopping',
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

    testWidgets('deleting an item fires a medium impact', (tester) async {
      await mockBox.put(
        'Shopping',
        MockBox.createMockList('Shopping', 0, items: [TodoItem(text: 'Milk')]),
      );
      await tester.pumpWidget(
        wrapWithMaterialApp(const DetailScreen(listTitle: 'Shopping')),
      );
      await tester.pumpAndSettle();

      await tester.drag(find.text('Milk'), const Offset(-500, 0));
      await tester.pumpAndSettle();

      expect(haptics, [medium]);
    });

    testWidgets('cleaning completed items fires a medium impact', (
      tester,
    ) async {
      await mockBox.put(
        'Shopping',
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

      expect(haptics, [medium]);
    });

    testWidgets('pinning a list fires a light impact', (tester) async {
      await mockBox.put('Shopping', MockBox.createMockList('Shopping', 0));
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
      await mockBox.put(
        'Shopping',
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

      await tester.drag(find.byType(ListView), const Offset(0, -600));
      await tester.pumpAndSettle();

      expect(haptics, isEmpty);
    });
  });
}
