import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/l10n/app_localizations.dart';

Widget wrapWithMaterialApp(Widget widget, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Material(child: widget),
  );
}

/// Resolves the foreground colour set on an [AlertDialog] action [TextButton].
Color? dialogActionForegroundColor(WidgetTester tester, String label) {
  final button = tester.widget<TextButton>(
    find.descendant(
      of: find.byType(AlertDialog),
      matching: find.widgetWithText(TextButton, label),
    ),
  );
  return button.style?.foregroundColor?.resolve(const <WidgetState>{});
}
