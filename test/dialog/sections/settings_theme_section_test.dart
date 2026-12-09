import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/settings/settings_theme_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  Widget buildSection({
    ThemeMode value = ThemeMode.system,
    AppAccent accent = AppAccent.green,
    ValueChanged<AppAccent>? onAccentChanged,
  }) {
    return wrapWithMaterialApp(
      Scaffold(
        body: SettingsThemeSection(
          value: value,
          onChanged: (_) {},
          accent: accent,
          onAccentChanged: onAccentChanged ?? (_) {},
        ),
      ),
    );
  }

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
            accent: AppAccent.green,
            onAccentChanged: (_) {},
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
    await tester.pumpWidget(buildSection(value: ThemeMode.light));

    final field = tester.widget<DropdownButtonFormField<ThemeMode>>(
      find.byType(DropdownButtonFormField<ThemeMode>),
    );
    expect(field.initialValue, ThemeMode.light);
    expect(find.text('Light'), findsOneWidget);
  });

  testWidgets('shows the accent and reports a new choice', (tester) async {
    AppAccent? selected;

    await tester.pumpWidget(buildSection(onAccentChanged: (a) => selected = a));

    expect(find.byKey(const ValueKey('accent-green')), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey('accent-green')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Blue').last);
    await tester.pumpAndSettle();

    expect(selected, AppAccent.blue);
  });
}
