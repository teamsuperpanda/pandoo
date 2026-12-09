import 'package:flutter/material.dart';
import 'package:pandoo/l10n/app_localizations.dart';

Widget wrapWithMaterialApp(Widget widget, {ThemeData? theme}) {
  return MaterialApp(
    theme: theme,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Material(child: widget),
  );
}
