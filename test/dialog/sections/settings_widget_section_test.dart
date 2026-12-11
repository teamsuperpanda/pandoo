import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_widget_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  testWidgets('offers Today and every list', (tester) async {
    final chosen = <String?>[];
    await tester.pumpWidget(
      wrapWithMaterialApp(
        SettingsWidgetSection(
          listNames: const ['Shopping', 'Work'],
          value: null,
          onChanged: chosen.add,
        ),
      ),
    );

    expect(find.text('Home-screen widget'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Work').last);
    await tester.pumpAndSettle();

    expect(chosen, ['Work']);
  });

  testWidgets('choosing Today clears the chosen list', (tester) async {
    final chosen = <String?>[];
    await tester.pumpWidget(
      wrapWithMaterialApp(
        SettingsWidgetSection(
          listNames: const ['Shopping'],
          value: 'Shopping',
          onChanged: chosen.add,
        ),
      ),
    );

    expect(find.text('Shopping'), findsOneWidget);

    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Today').last);
    await tester.pumpAndSettle();

    expect(chosen, [null]);
  });
}
