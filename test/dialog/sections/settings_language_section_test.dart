import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_language_section.dart';
import 'package:pandoo/l10n/language_options.dart';

import '../../helpers/widget_wrapper.dart';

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

  Future<void> pumpSection(
    WidgetTester tester, {
    required String value,
    ValueChanged<String>? onChanged,
  }) {
    return tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SingleChildScrollView(
            child: SettingsLanguageSection(
              options: options,
              value: value,
              onChanged: onChanged ?? (_) {},
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('lists the options and reports the chosen tag', (tester) async {
    String? selected;

    await pumpSection(
      tester,
      value: 'system',
      onChanged: (tag) => selected = tag,
    );

    expect(find.text('Language'), findsOneWidget);
    expect(find.byType(RadioListTile<String>), findsNWidgets(options.length));

    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();

    expect(selected, 'de');
  });

  testWidgets('renders a regional tag as its own name', (tester) async {
    await pumpSection(tester, value: 'pt-BR');

    expect(
      tester.widget<Text>(find.byKey(const Key('currentLanguageName'))).data,
      'Português (Brasil)',
    );
  });

  testWidgets('search narrows the list and reports an empty result', (
    tester,
  ) async {
    await pumpSection(tester, value: 'system');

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
    await pumpSection(tester, value: 'system');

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
}
