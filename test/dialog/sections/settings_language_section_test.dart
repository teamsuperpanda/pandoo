import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/language_picker_dialog.dart';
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
          body: SettingsLanguageSection(
            options: options,
            value: value,
            onChanged: onChanged ?? (_) {},
          ),
        ),
      ),
    );
  }

  testWidgets('shows the current language and opens the picker dialog', (
    tester,
  ) async {
    String? selected;

    await pumpSection(
      tester,
      value: 'system',
      onChanged: (tag) => selected = tag,
    );

    expect(find.text('Language'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('currentLanguageName'))).data,
      'System',
    );
    expect(find.byType(DropdownButtonFormField<String>), findsNothing);

    await tester.tap(find.byKey(const Key('currentLanguageName')));
    await tester.pumpAndSettle();

    expect(find.byType(LanguagePickerDialog), findsOneWidget);

    await tester.tap(find.text('Deutsch'));
    await tester.pumpAndSettle();

    expect(selected, 'de');
    expect(find.byType(LanguagePickerDialog), findsNothing);
  });

  testWidgets('renders a regional tag as its own name', (tester) async {
    await pumpSection(tester, value: 'pt-BR');

    expect(
      tester.widget<Text>(find.byKey(const Key('currentLanguageName'))).data,
      'Português (Brasil)',
    );
  });

  testWidgets('dismissing the picker leaves the language unchanged', (
    tester,
  ) async {
    var changed = false;

    await pumpSection(
      tester,
      value: 'system',
      onChanged: (_) => changed = true,
    );

    await tester.tap(find.byKey(const Key('currentLanguageName')));
    await tester.pumpAndSettle();

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(find.byType(LanguagePickerDialog), findsNothing);
    expect(changed, isFalse);
  });
}
