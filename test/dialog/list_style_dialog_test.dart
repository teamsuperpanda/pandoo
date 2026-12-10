import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  late ListStyleSelection? selection;

  Future<void> openDialog(
    WidgetTester tester, {
    String? initialIcon,
    int? initialColor,
  }) async {
    selection = null;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Builder(
          builder: (context) => TextButton(
            onPressed: () async {
              selection = await showDialog<ListStyleSelection>(
                context: context,
                builder: (context) => ListStyleDialog(
                  initialIcon: initialIcon,
                  initialColor: initialColor,
                ),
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

  testWidgets('returns the chosen colour and icon', (tester) async {
    await openDialog(tester);

    expect(find.text('Customize list'), findsOneWidget);
    await tester.tap(find.byKey(const Key('listStyleColor-blue')));
    await tester.tap(find.byKey(const Key('listStyleIcon-star')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.icon, 'star');
    expect(selection?.color, const Color(0xFF2196F3).toARGB32());
  });

  testWidgets('returns an emoji as the icon', (tester) async {
    await openDialog(tester);

    await tester.tap(find.byKey(const Key('listStyleIcon-🍎')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.icon, '🍎');
  });

  testWidgets('choosing default clears both', (tester) async {
    await openDialog(
      tester,
      initialIcon: 'star',
      initialColor: const Color(0xFF2196F3).toARGB32(),
    );

    await tester.tap(find.byKey(const Key('listStyleIconDefault')));
    await tester.tap(find.byKey(const Key('listStyleColorDefault')));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(selection?.icon, isNull);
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
    await openDialog(
      tester,
      initialIcon: 'work',
      initialColor: const Color(0xFF9C27B0).toARGB32(),
    );

    final handle = tester.ensureSemantics();
    final node = tester.getSemantics(
      find.byKey(const Key('listStyleIcon-work')),
    );
    expect(node.getSemanticsData().hasFlag(SemanticsFlag.isSelected), isTrue);
    handle.dispose();
  });
}
