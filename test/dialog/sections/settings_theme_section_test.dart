import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_theme_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  testWidgets('shows the current theme and reports a new choice', (
    tester,
  ) async {
    ThemeMode? selected;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsThemeSection(
            value: ThemeMode.system,
            onChanged: (value) => selected = value,
          ),
        ),
      ),
    );

    expect(find.text('Theme'), findsOneWidget);
    expect(find.text('System'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<ThemeMode>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dark').last);
    await tester.pumpAndSettle();

    expect(selected, ThemeMode.dark);
  });

  testWidgets('renders the stored theme', (tester) async {
    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsThemeSection(value: ThemeMode.light, onChanged: (_) {}),
        ),
      ),
    );

    final field = tester.widget<DropdownButtonFormField<ThemeMode>>(
      find.byType(DropdownButtonFormField<ThemeMode>),
    );
    expect(field.initialValue, ThemeMode.light);
    expect(find.text('Light'), findsOneWidget);
  });
}
