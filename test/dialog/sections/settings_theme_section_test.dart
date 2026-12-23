import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/settings/settings_theme_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  Widget buildSection({
    AppAccent accent = AppAccent.green,
    ValueChanged<AppAccent>? onAccentChanged,
  }) {
    return wrapWithMaterialApp(
      Scaffold(
        body: SettingsThemeSection(
          accent: accent,
          onAccentChanged: onAccentChanged ?? (_) {},
        ),
      ),
    );
  }

  testWidgets(
    'shows the theme color header and accent picker without a theme mode',
    (tester) async {
      await tester.pumpWidget(buildSection());

      expect(find.text('Theme color'), findsOneWidget);
      expect(find.byKey(const ValueKey('accent-green')), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<ThemeMode>), findsNothing);
      expect(find.text('System'), findsNothing);
      expect(find.text('Light'), findsNothing);
      expect(find.text('Dark'), findsNothing);
    },
  );

  testWidgets('renders the stored accent', (tester) async {
    await tester.pumpWidget(buildSection(accent: AppAccent.blue));

    final field = tester.widget<DropdownButtonFormField<AppAccent>>(
      find.byType(DropdownButtonFormField<AppAccent>),
    );
    expect(field.initialValue, AppAccent.blue);
    expect(find.text('Blue'), findsOneWidget);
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
