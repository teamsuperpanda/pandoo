import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/language_picker_dialog.dart';
import 'package:pandoo/l10n/language_options.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  const options = [
    LanguageOption(tag: 'system', locale: null, displayName: 'System'),
    LanguageOption(tag: 'en', locale: Locale('en'), displayName: 'English'),
    LanguageOption(
      tag: 'de',
      locale: Locale('de'),
      displayName: 'Deutsch',
      englishName: 'German',
    ),
    LanguageOption(
      tag: 'pt-BR',
      locale: Locale.fromSubtags(languageCode: 'pt', countryCode: 'BR'),
      displayName: 'Português (Brasil)',
      englishName: 'Portuguese (Brazil)',
    ),
  ];

  String? result;

  Future<void> openPicker(
    WidgetTester tester, {
    String value = 'system',
  }) async {
    result = null;
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () async {
                result = await showDialog<String>(
                  context: context,
                  builder: (_) =>
                      LanguagePickerDialog(options: options, value: value),
                );
              },
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('lists every option and returns the chosen tag', (tester) async {
    await openPicker(tester);

    expect(find.byType(LanguagePickerDialog), findsOneWidget);
    expect(find.byType(RadioListTile<String>), findsNWidgets(options.length));

    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();

    expect(result, 'de');
    expect(find.byType(LanguagePickerDialog), findsNothing);
  });

  testWidgets('search narrows the list and shows an empty result', (
    tester,
  ) async {
    await openPicker(tester);

    await tester.enterText(find.byKey(const Key('languageSearch')), 'deu');
    await tester.pump();

    expect(find.byType(RadioListTile<String>), findsOneWidget);
    expect(find.text('Deutsch'), findsOneWidget);

    await tester.enterText(find.byKey(const Key('languageSearch')), 'zzz');
    await tester.pump();

    expect(find.byType(RadioListTile<String>), findsNothing);
    expect(find.text('No results'), findsOneWidget);
  });

  testWidgets('matches the English name and ignores accents', (tester) async {
    await openPicker(tester);

    await tester.enterText(find.byKey(const Key('languageSearch')), 'German');
    await tester.pump();

    expect(find.text('Deutsch'), findsOneWidget);
    expect(find.byType(RadioListTile<String>), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('languageSearch')),
      'portugues',
    );
    await tester.pump();

    expect(find.text('Português (Brasil)'), findsOneWidget);
    expect(find.byType(RadioListTile<String>), findsOneWidget);
  });

  testWidgets('dismissing returns null', (tester) async {
    await openPicker(tester);

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(result, isNull);
    expect(find.byType(LanguagePickerDialog), findsNothing);
  });
}
