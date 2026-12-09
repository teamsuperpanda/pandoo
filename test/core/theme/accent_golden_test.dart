import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_theme.dart';

Widget _preview(AppAccent accent, Brightness brightness) {
  final theme = brightness == Brightness.light
      ? AppTheme.light(accent: accent)
      : AppTheme.dark(accent: accent);
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: theme,
    home: Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(onPressed: () {}, child: const Text('Primary')),
            const SizedBox(height: 16),
            Switch(value: true, onChanged: (_) {}),
            Checkbox(value: true, onChanged: (_) {}),
          ],
        ),
      ),
    ),
  );
}

void main() {
  for (final accent in AppAccent.values) {
    for (final brightness in Brightness.values) {
      testWidgets('${accent.name} ${brightness.name} accent', (tester) async {
        tester.view.physicalSize = const Size(320, 320);
        tester.view.devicePixelRatio = 1;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(_preview(accent, brightness));
        await tester.pumpAndSettle();

        await expectLater(
          find.byType(Scaffold),
          matchesGoldenFile(
            '../../golden/accent/${accent.name}_${brightness.name}.png',
          ),
        );
      });
    }
  }
}
