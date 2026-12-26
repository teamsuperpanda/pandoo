import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  late ListStyleSelection? selection;

  Future<void> openDialog(WidgetTester tester, {int? initialColor}) async {
    selection = null;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              selection = await showDialog<ListStyleSelection>(
                context: context,
                builder: (context) =>
                    ListStyleDialog(initialColor: initialColor),
              );
            },
            child: const Text('open'),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('returns the chosen colour', (tester) async {
    await openDialog(tester);

    expect(find.text('Customize list'), findsOneWidget);
    expect(find.text('Icon'), findsNothing);
    await tester.tap(find.byKey(const Key('listStyleColor-blue')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.color, const Color(0xFF2196F3).toARGB32());
  });

  testWidgets('offers default and nine list colours', (tester) async {
    await openDialog(tester);

    expect(find.byKey(const Key('listStyleColorDefault')), findsOneWidget);
    for (final key in const [
      'green',
      'blue',
      'purple',
      'orange',
      'red',
      'teal',
      'amber',
      'pink',
      'indigo',
    ]) {
      expect(
        find.byKey(Key('listStyleColor-$key')),
        findsOneWidget,
        reason: key,
      );
    }
  });

  testWidgets('returns a new list-only colour', (tester) async {
    await openDialog(tester);

    await tester.tap(find.byKey(const Key('listStyleColor-amber')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.color, const Color(0xFFFFB300).toARGB32());
  });

  testWidgets('choosing default clears the colour', (tester) async {
    await openDialog(tester, initialColor: const Color(0xFF2196F3).toARGB32());

    await tester.tap(find.byKey(const Key('listStyleColorDefault')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.color, isNull);
  });

  testWidgets('cancel returns nothing', (tester) async {
    await openDialog(tester);

    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();

    expect(selection, isNull);
    expect(find.text('Customize list'), findsNothing);
  });

  testWidgets('starts on the list current selection', (tester) async {
    await openDialog(tester, initialColor: const Color(0xFF9C27B0).toARGB32());

    final handle = tester.ensureSemantics();
    final node = tester.getSemantics(
      find.byKey(const Key('listStyleColor-purple')),
    );
    expect(node.getSemanticsData().hasFlag(SemanticsFlag.isSelected), isTrue);
    handle.dispose();
  });
}
