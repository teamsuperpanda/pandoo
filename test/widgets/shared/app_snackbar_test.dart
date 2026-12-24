import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

Widget _trigger(void Function(BuildContext context) show) {
  return MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () => show(context),
          child: const Text('show'),
        ),
      ),
    ),
  );
}

void main() {
  testWidgets('shows an error snackbar on error colours with one message', (
    tester,
  ) async {
    await tester.pumpWidget(
      _trigger(
        (context) => showErrorSnackBar(
          context,
          message: 'The change could not be saved. Try again.',
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pump();

    final colors = Theme.of(tester.element(find.byType(Scaffold))).colorScheme;
    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.backgroundColor, colors.error);
    expect(snackBar.duration, const Duration(seconds: 5));
    expect(
      find.text('The change could not be saved. Try again.'),
      findsOneWidget,
    );
    final message = tester.widget<Text>(
      find.descendant(of: find.byType(SnackBar), matching: find.byType(Text)),
    );
    expect(message.style?.color, colors.onError);
    expect(tester.takeException(), isNull);
  });

  testWidgets('an error action uses onError and runs', (tester) async {
    var retried = false;
    await tester.pumpWidget(
      _trigger(
        (context) => showErrorSnackBar(
          context,
          message: 'Could not save',
          action: SnackBarAction(
            label: 'Retry',
            onPressed: () => retried = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pump();

    final colors = Theme.of(tester.element(find.byType(Scaffold))).colorScheme;
    final action = tester.widget<SnackBar>(find.byType(SnackBar)).action!;
    expect(action.textColor, colors.onError);
    action.onPressed();
    await tester.pump();
    expect(retried, isTrue);
  });

  testWidgets('renders an action when provided', (tester) async {
    var undone = false;
    await tester.pumpWidget(
      _trigger(
        (context) => showAppSnackBar(
          context,
          message: 'One item deleted',
          action: SnackBarAction(label: 'Undo', onPressed: () => undone = true),
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();

    final snackBar = tester.widget<SnackBar>(find.byType(SnackBar));
    expect(snackBar.backgroundColor, isNull);
    expect(snackBar.duration, const Duration(seconds: 5));
    expect(find.text('One item deleted'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pump();

    expect(undone, isTrue);
  });

  testWidgets('renders custom content with the shared duration', (
    tester,
  ) async {
    await tester.pumpWidget(
      _trigger(
        (context) => showAppSnackBar(
          context,
          content: const Row(
            children: [
              Expanded(child: Text('Completed items archived')),
              TextButton(onPressed: null, child: Text('Show archived')),
            ],
          ),
        ),
      ),
    );

    await tester.tap(find.text('show'));
    await tester.pumpAndSettle();

    expect(find.text('Completed items archived'), findsOneWidget);
    expect(find.text('Show archived'), findsOneWidget);
    expect(
      tester.widget<SnackBar>(find.byType(SnackBar)).duration,
      const Duration(seconds: 5),
    );
  });
}
