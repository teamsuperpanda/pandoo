import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const _notoDirs = [
  '/usr/share/fonts/truetype/noto',
  '/usr/share/fonts/opentype/noto',
  '/usr/share/fonts/google-noto',
  '/usr/share/fonts/google-noto-vf',
  '/usr/share/fonts/google-noto-sans-cjk-fonts',
];

Future<void> _loadFont(String family, List<String> paths) async {
  final loader = FontLoader(family);
  for (final path in paths) {
    final bytes = await File(path).readAsBytes();
    loader.addFont(Future<ByteData>.syncValue(bytes.buffer.asByteData()));
  }
  await loader.load();
}

Future<void> _loadFirstMatch(String family, List<String> candidates) async {
  for (final dir in _notoDirs) {
    for (final name in candidates) {
      final file = File('$dir/$name');
      if (file.existsSync()) {
        await _loadFont(family, [file.path]);
        return;
      }
    }
  }
}

Future<void> testExecutable(Future<void> Function() testRunner) async {
  final flutterRoot = Platform.environment['FLUTTER_ROOT'];
  final fontDir = flutterRoot == null
      ? null
      : '$flutterRoot/bin/cache/artifacts/material_fonts';
  // Device and integration runs have no FLUTTER_ROOT or font cache, and they
  // compare no goldens, so they only need the tests themselves.
  if (fontDir == null ||
      !File('$fontDir/MaterialIcons-Regular.otf').existsSync()) {
    await testRunner();
    return;
  }

  await _loadFont('MaterialIcons', ['$fontDir/MaterialIcons-Regular.otf']);

  const inter = [
    'Inter-Regular.ttf',
    'Inter-Medium.ttf',
    'Inter-SemiBold.ttf',
    'Inter-Bold.ttf',
  ];
  await _loadFont('Inter', [for (final name in inter) 'assets/fonts/$name']);

  // The theme's TextTheme starts empty, so ThemeData fills it from Typography
  // and every themed style asks for Roboto, not the Inter set in app_theme.
  const roboto = [
    'Roboto-Regular.ttf',
    'Roboto-Medium.ttf',
    'Roboto-Bold.ttf',
    'Roboto-Italic.ttf',
  ];
  await _loadFont('Roboto', [for (final name in roboto) '$fontDir/$name']);

  await _loadFirstMatch('NotoSansArabic', [
    'NotoSansArabic-Regular.ttf',
    'NotoNaskhArabic-Regular.ttf',
    'NotoNaskhArabic[wght].ttf',
  ]);

  await _loadFirstMatch('NotoSansDevanagari', [
    'NotoSansDevanagari-Regular.ttf',
    'NotoSansDevanagari[wght].ttf',
  ]);

  await _loadFirstMatch('NotoSansCJK', [
    'NotoSansCJK-Regular.ttc',
    'NotoSansSC-Regular.otf',
    'NotoSansSC-Regular.ttf',
  ]);

  await testRunner();
}
