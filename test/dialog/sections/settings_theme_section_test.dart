import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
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
    'shows the theme color header and accent swatches without a mode',
    (tester) async {
      await tester.pumpWidget(buildSection());

      expect(find.text('Theme color'), findsOneWidget);
      for (final accent in AppAccent.values) {
        expect(find.byKey(ValueKey('accent-${accent.name}')), findsOneWidget);
      }
      expect(find.byType(DropdownButtonFormField<AppAccent>), findsNothing);
      expect(find.byType(DropdownButtonFormField<ThemeMode>), findsNothing);
      expect(find.text('System'), findsNothing);
      expect(find.text('Light'), findsNothing);
      expect(find.text('Dark'), findsNothing);
    },
  );

  testWidgets('marks only the stored accent as selected', (tester) async {
    await tester.pumpWidget(buildSection(accent: AppAccent.blue));

    expect(
      find.descendant(
        of: find.byKey(const ValueKey('accent-blue')),
        matching: find.byIcon(Icons.check),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('accent-green')),
        matching: find.byIcon(Icons.check),
      ),
      findsNothing,
    );
  });

  testWidgets('reports a new accent choice', (tester) async {
    AppAccent? selected;

    await tester.pumpWidget(buildSection(onAccentChanged: (a) => selected = a));

    await tester.tap(find.byKey(const ValueKey('accent-blue')));
    await tester.pump();

    expect(selected, AppAccent.blue);
  });

  testWidgets('exposes labelled swatches with 48 dp touch targets', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(buildSection(accent: AppAccent.purple));

    for (final label in ['Green', 'Blue', 'Purple', 'Orange']) {
      expect(find.bySemanticsLabel(label), findsOneWidget);
    }
    for (final accent in AppAccent.values) {
      final size = tester.getSize(
        find.byKey(ValueKey('accent-${accent.name}')),
      );
      expect(size.width, greaterThanOrEqualTo(48));
      expect(size.height, greaterThanOrEqualTo(48));
    }
    final selected = tester.getSemantics(find.bySemanticsLabel('Purple'));
    expect(
      selected.getSemanticsData().hasFlag(SemanticsFlag.isSelected),
      isTrue,
    );
    handle.dispose();
  });
}
