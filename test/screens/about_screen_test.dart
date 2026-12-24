import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/screens/about_screen.dart';

const _playStoreUrl =
    'https://play.google.com/store/apps/details?id=com.teamsuperpanda.pandoo';
const _appStoreUrl = 'https://apps.apple.com/us/app/pandoo/id1559676245';

void main() {
  Future<void> pumpAbout(WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: AboutScreen(versionOverride: '2.5.0 (14)'),
      ),
    );
  }

  void mockUrlLauncher(bool Function(String url) launch) {
    const channel = MethodChannel('plugins.flutter.io/url_launcher');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      if (call.method != 'launch') return null;
      return launch((call.arguments as Map)['url'] as String);
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));
  }

  testWidgets('shows version, privacy statement, licenses and source', (
    tester,
  ) async {
    await pumpAbout(tester);

    expect(find.text('Version 2.5.0 (14)'), findsOneWidget);
    expect(find.text('Built by Team Super Panda'), findsOneWidget);
    expect(find.textContaining('never leaves the device'), findsOneWidget);
    expect(find.text('Third-party licenses'), findsOneWidget);
    expect(find.text('MIT License'), findsWidgets);
    expect(find.text(AboutScreen.sourceUrl), findsOneWidget);
    expect(find.text(_playStoreUrl), findsOneWidget);
    expect(find.text(_appStoreUrl), findsOneWidget);
  });

  testWidgets('opens the source, Google Play and App Store links', (
    tester,
  ) async {
    final launched = <String>[];
    mockUrlLauncher((url) {
      launched.add(url);
      return true;
    });
    await pumpAbout(tester);

    for (final url in [AboutScreen.sourceUrl, _playStoreUrl, _appStoreUrl]) {
      await tester.tap(find.text(url));
      await tester.pump();
    }

    expect(launched, [AboutScreen.sourceUrl, _playStoreUrl, _appStoreUrl]);
    expect(find.text('Could not open link'), findsNothing);
  });

  testWidgets('reports a refused launch', (tester) async {
    mockUrlLauncher((_) => false);
    await pumpAbout(tester);

    await tester.tap(find.text(_playStoreUrl));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Could not open link'), findsOneWidget);
  });

  testWidgets('copy button copies the repository link', (tester) async {
    String? copied;
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String?;
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await pumpAbout(tester);

    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(copied, AboutScreen.sourceUrl);
    expect(find.text('Link copied'), findsOneWidget);
  });

  testWidgets('reports a failed copy', (tester) async {
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        throw PlatformException(code: 'clipboard-unavailable');
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await pumpAbout(tester);

    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Link copied'), findsNothing);
    expect(find.text('Could not copy the link'), findsOneWidget);
  });

  testWidgets('opens the license page', (tester) async {
    await pumpAbout(tester);

    await tester.tap(find.text('Third-party licenses'));
    await tester.pumpAndSettle();

    expect(find.byType(LicensePage), findsOneWidget);
  });
}
