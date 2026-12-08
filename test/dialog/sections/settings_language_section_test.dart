import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_language_section.dart';
import 'package:pandoo/l10n/language_options.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  const options = [
    LanguageOption(tag: 'system', locale: null, displayName: 'System'),
    LanguageOption(tag: 'en', locale: Locale('en'), displayName: 'English'),
    LanguageOption(tag: 'de', locale: Locale('de'), displayName: 'Deutsch'),
  ];

  testWidgets('lists the options and reports the chosen tag', (tester) async {
    String? selected;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsLanguageSection(
            options: options,
            value: 'system',
            onChanged: (tag) => selected = tag,
          ),
        ),
      ),
    );

    expect(find.text('Language'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Deutsch').last);
    await tester.pumpAndSettle();

    expect(selected, 'de');
  });

  testWidgets('renders a regional tag as its own name', (tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsLanguageSection(
            options: options,
            value: 'en',
            onChanged: (_) {},
          ),
        ),
      ),
    );

    final field = tester.widget<DropdownButtonFormField<String>>(
      find.byType(DropdownButtonFormField<String>),
    );
    expect(field.initialValue, 'en');
    expect(find.text('English'), findsOneWidget);
  });
}
