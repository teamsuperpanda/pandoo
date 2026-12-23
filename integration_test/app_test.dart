import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:pandoo/core/layout/app_layout.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';
import 'package:pandoo/main.dart' as app;
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/onboarding/first_run_view.dart';
import 'package:pandoo/widgets/shared/add_input_bar.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // The home screen keeps its add button wiggling forever, so pumpAndSettle
  // would never return: every wait below is a bounded pump loop instead.
  const step = Duration(milliseconds: 100);

  Future<void> pumpUntilVisible(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 20),
    String? reason,
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(deadline)) {
      if (finder.evaluate().isNotEmpty) {
        // One more frame so the widget is laid out and hit-testable.
        await tester.pump(step);
        return;
      }
      await tester.pump(step);
    }
    final texts = tester
        .widgetList<Text>(find.byType(Text))
        .map((text) => text.data ?? text.textSpan?.toPlainText() ?? '')
        .where((text) => text.isNotEmpty)
        .join(' | ');
    fail(
      'Timed out after $timeout waiting for ${reason ?? finder.toString()}. '
      'Visible text: $texts',
    );
  }

  Future<void> pumpUntilGone(
    WidgetTester tester,
    Finder finder, {
    Duration timeout = const Duration(seconds: 20),
    String? reason,
  }) async {
    final deadline = DateTime.now().add(timeout);
    while (DateTime.now().isBefore(deadline)) {
      if (finder.evaluate().isEmpty) {
        await tester.pump(step);
        return;
      }
      await tester.pump(step);
    }
    fail(
      'Timed out after $timeout waiting for ${reason ?? finder.toString()} '
      'to go away.',
    );
  }

  Future<void> pumpFrames(WidgetTester tester, {int count = 10}) async {
    for (var i = 0; i < count; i++) {
      await tester.pump(step);
    }
  }

  Finder cardNamed(String name) =>
      find.ancestor(of: find.text(name), matching: find.byType(Card));

  // The title starts a rename, so opening a list taps the progress bar, which
  // still sits inside the card's open action.
  Finder openTarget(String name) => find.descendant(
    of: cardNamed(name),
    matching: find.byType(LinearProgressIndicator),
  );

  Finder progressIn(String name, String progress) =>
      find.descendant(of: cardNamed(name), matching: find.text(progress));

  // One test, end to end: the app owns a real Hive directory on the device, so
  // the scenario deletes its list at the end instead of leaking it into a
  // later run.
  testWidgets('create, complete, reopen and persist a list', (tester) async {
    final width = tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(
      width,
      lessThan(twoPaneBreakpoint),
      reason: 'this flow pushes the detail screen and needs a phone layout',
    );

    final listName = 'Smoke ${DateTime.now().millisecondsSinceEpoch}';
    const firstItem = 'Disposable cup';
    const secondItem = 'Reusable bag';

    app.main();
    await tester.pump();
    await pumpUntilVisible(
      tester,
      find.byIcon(Icons.add),
      reason: 'the home screen',
    );

    // A first run opens on onboarding; a repeat run on the same device does
    // not, so it is dismissed only when it is actually there. The skip button
    // is the last of the two text buttons, so no label is matched here.
    if (find.byType(FirstRunView).evaluate().isNotEmpty) {
      await tester.tap(
        find
            .descendant(
              of: find.byType(FirstRunView),
              matching: find.byType(TextButton),
            )
            .last,
      );
      await pumpUntilGone(
        tester,
        find.byType(FirstRunView),
        reason: 'the onboarding screen',
      );
    }

    // Create a list, then keep the default look in the style dialog.
    await tester.tap(find.byIcon(Icons.add));
    await pumpUntilVisible(
      tester,
      find.byType(TextFormField),
      reason: 'the list name dialog',
    );
    await tester.enterText(find.byType(TextFormField), listName);
    await tester.pump();
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(FilledButton),
      ),
    );
    await pumpUntilVisible(
      tester,
      find.byType(ListStyleDialog),
      reason: 'the list style dialog',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(ListStyleDialog),
        matching: find.byType(TextButton),
      ),
    );
    await pumpUntilVisible(
      tester,
      find.text(listName),
      reason: 'the new list card',
    );
    await pumpFrames(tester, count: 5);

    expect(progressIn(listName, 'No items'), findsOneWidget);

    // Add and complete the first item.
    await tester.tap(openTarget(listName));
    await pumpUntilVisible(
      tester,
      find.byKey(const Key('addItemField')),
      reason: 'the detail screen',
    );
    await pumpFrames(tester, count: 5);
    await tester.enterText(find.byKey(const Key('addItemField')), firstItem);
    await tester.pump();
    await tester.tap(
      find.descendant(
        of: find.byType(AddInputBar),
        matching: find.byIcon(Icons.add),
      ),
    );
    await pumpUntilVisible(
      tester,
      find.text(firstItem),
      reason: 'the first item',
    );
    await tester.tap(find.byType(Checkbox));
    await pumpFrames(tester, count: 6);

    // Back on the home screen the card counts the completed item.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await pumpUntilVisible(
      tester,
      progressIn(listName, '1 of 1 completed'),
      reason: 'the updated progress count',
    );
    await pumpFrames(tester, count: 5);

    // Reopen the list, add a second item, go back and reopen it again.
    await tester.tap(openTarget(listName));
    await pumpUntilVisible(
      tester,
      find.text(firstItem),
      reason: 'the reopened list',
    );
    await pumpFrames(tester, count: 5);
    await tester.enterText(find.byKey(const Key('addItemField')), secondItem);
    await tester.pump();
    await tester.tap(
      find.descendant(
        of: find.byType(AddInputBar),
        matching: find.byIcon(Icons.add),
      ),
    );
    await pumpUntilVisible(
      tester,
      find.text(secondItem),
      reason: 'the second item',
    );
    await pumpFrames(tester, count: 4);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await pumpUntilVisible(
      tester,
      progressIn(listName, '1 of 2 completed'),
      reason: 'the progress count with both items',
    );
    await pumpFrames(tester, count: 5);
    await tester.tap(openTarget(listName));
    await pumpUntilVisible(
      tester,
      find.text(firstItem),
      reason: 'the first item after reopening',
    );
    expect(find.text(secondItem), findsOneWidget);

    // Persistence: tear the tree down, close the boxes and run the app's own
    // startup path again, so the assertions read what reached the disk.
    await tester.pumpWidget(const SizedBox.shrink());
    await StorageService().close();
    app.main();
    await tester.pump();
    await pumpUntilVisible(
      tester,
      progressIn(listName, '1 of 2 completed'),
      reason: 'the list after the restart',
    );
    await pumpFrames(tester, count: 5);
    await tester.tap(openTarget(listName));
    await pumpUntilVisible(
      tester,
      find.text(firstItem),
      reason: 'the first item after the restart',
    );
    expect(find.text(secondItem), findsOneWidget);

    // Clean up: delete the list through its card menu.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await pumpUntilVisible(
      tester,
      progressIn(listName, '1 of 2 completed'),
      reason: 'the home screen before the delete',
    );
    await pumpFrames(tester, count: 5);
    await tester.tap(
      find.descendant(
        of: cardNamed(listName),
        matching: find.byIcon(Icons.more_vert),
      ),
    );
    await pumpUntilVisible(
      tester,
      find.byType(PopupMenuItem<String>),
      reason: 'the card menu',
    );
    // The card menu is customise, pin and delete, in that order.
    await tester.tap(find.byType(PopupMenuItem<String>).last);
    await pumpUntilVisible(
      tester,
      find.byType(AlertDialog),
      reason: 'the delete confirmation',
    );
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(FilledButton),
      ),
    );
    await pumpUntilGone(
      tester,
      find.text(listName),
      reason: 'the deleted list card',
    );
    expect(find.text(listName), findsNothing);
  });
}
