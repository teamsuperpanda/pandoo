import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/quick_add_screen.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

void main() {
  final now = DateTime(2026, 12, 10, 9, 30);
  late MockBox mockBox;

  setUp(() async {
    mockBox = MockBox();
    StorageService.setTestInstance(mockBox);
    await mockBox.putList(MockBox.createMockList('Alpha', 0));
    await mockBox.putList(MockBox.createMockList('Beta', 1));
  });

  Future<void> pumpQuickAdd(
    WidgetTester tester, {
    String initialText = '',
  }) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(QuickAddScreen(initialText: initialText, now: now)),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('previews the parsed title and due date', (tester) async {
    await pumpQuickAdd(tester, initialText: 'Call mum tomorrow 5pm');

    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewTitle'))).data,
      'Call mum',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewDue'))).data,
      allOf(contains('Dec 11'), contains('5:00')),
    );
    expect(find.byIcon(Icons.calendar_today_outlined), findsOneWidget);
    expect(find.byIcon(Icons.event_outlined), findsNothing);
  });

  testWidgets('keeps the raw text and no date when nothing parses', (
    tester,
  ) async {
    await pumpQuickAdd(tester, initialText: 'buy 2 apples');

    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewTitle'))).data,
      'buy 2 apples',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewDue'))).data,
      'No date',
    );

    await tester.tap(find.byKey(const Key('quickAddSave')));
    await tester.pumpAndSettle();

    final saved = StorageService().getList('Alpha')!.items.single;
    expect(saved.text, 'buy 2 apples');
    expect(saved.dueDate, isNull);
    expect(saved.hasDueTime, isFalse);
  });

  testWidgets('saves into the first list and the parsed due date', (
    tester,
  ) async {
    await pumpQuickAdd(tester, initialText: 'Call mum tomorrow 5pm');

    await tester.tap(find.byKey(const Key('quickAddSave')));
    await tester.pumpAndSettle();

    final saved = StorageService().getList('Alpha')!.items.single;
    expect(saved.text, 'Call mum');
    expect(saved.dueDate, DateTime(2026, 12, 11, 17));
    expect(saved.hasDueTime, isTrue);
  });

  testWidgets('saves into the list the user picks', (tester) async {
    await pumpQuickAdd(tester, initialText: 'Call mum');

    await tester.tap(find.byKey(const Key('quickAddListPicker')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beta').last);
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const Key('quickAddSave')));
    await tester.pumpAndSettle();

    expect(StorageService().getList('Alpha')!.items, isEmpty);
    expect(StorageService().getList('Beta')!.items.single.text, 'Call mum');
  });

  testWidgets('a shared line longer than an item is cut before it is shown', (
    tester,
  ) async {
    final long = 'a' * (TodoItem.maxTextLength + 40);
    await pumpQuickAdd(tester, initialText: long);

    expect(
      tester
          .widget<TextField>(find.byKey(const Key('quickAddField')))
          .controller!
          .text,
      hasLength(TodoItem.maxTextLength),
    );

    await tester.tap(find.byKey(const Key('quickAddSave')));
    await tester.pumpAndSettle();

    expect(
      StorageService().getList('Alpha')!.items.single.text,
      hasLength(TodoItem.maxTextLength),
    );
    expect(
      find.text('The change could not be saved. Try again.'),
      findsNothing,
    );
  });

  testWidgets('cannot save more than the item limit', (tester) async {
    await pumpQuickAdd(tester);

    await tester.enterText(
      find.byKey(const Key('quickAddField')),
      'b' * (TodoItem.maxTextLength + 1),
    );
    await tester.pumpAndSettle();

    expect(
      tester
          .widget<TextField>(find.byKey(const Key('quickAddField')))
          .controller!
          .text,
      hasLength(TodoItem.maxTextLength),
    );
  });

  testWidgets('shows an error and stays open when the save fails', (
    tester,
  ) async {
    await pumpQuickAdd(tester, initialText: 'Milk');
    mockBox.putError = Error();

    await tester.tap(find.byKey(const Key('quickAddSave')));
    await tester.pumpAndSettle();

    expect(
      find.text('The change could not be saved. Try again.'),
      findsOneWidget,
    );
    expect(find.byType(QuickAddScreen), findsOneWidget);
  });

  testWidgets('cannot save without a list', (tester) async {
    StorageService.setTestInstance(MockBox());
    await pumpQuickAdd(tester, initialText: 'Milk');

    expect(
      tester
          .widget<FilledButton>(find.byKey(const Key('quickAddSave')))
          .onPressed,
      isNull,
    );
  });

  testWidgets('a typed line updates the preview', (tester) async {
    await pumpQuickAdd(tester);

    await tester.enterText(
      find.byKey(const Key('quickAddField')),
      'Bins in 2 days',
    );
    await tester.pumpAndSettle();

    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewTitle'))).data,
      'Bins',
    );
    expect(
      tester.widget<Text>(find.byKey(const Key('quickAddPreviewDue'))).data,
      contains('Dec 12'),
    );
    expect(
      StorageService().getList('Alpha')!.items,
      isEmpty,
      reason: 'the preview must not save on its own',
    );
  });

  testWidgets('the list picker starts on the first list', (tester) async {
    await pumpQuickAdd(tester);

    final picker = tester.widget<DropdownButtonFormField<String>>(
      find.byKey(const Key('quickAddListPicker')),
    );
    expect(picker.initialValue, 'Alpha');
  });
}
