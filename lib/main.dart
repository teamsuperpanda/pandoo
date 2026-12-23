import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:pandoo/core/deep_link.dart';
import 'package:pandoo/core/startup.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/locale_resolution.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/screens/startup_error_screen.dart';
import 'package:pandoo/services/deep_link_service.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/notifications/notification_window_keeper.dart';
import 'package:pandoo/services/quick_add_intent_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/services/today_snapshot_service.dart';
import 'package:pandoo/services/widget/widget_service.dart';

/// One instance for every start path, so a retry never adds a second listener.
final _widgetService = WidgetService();

void main() async {
  final widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  String? startupError;
  try {
    startupError = await runStartup(
      storageInit: StorageService().init,
      settingsInit: SettingsService().init,
    );
  } finally {
    FlutterNativeSplash.remove();
  }

  if (startupError == null) {
    await _startApp();
  } else {
    runApp(StartupErrorApp(diagnostics: startupError));
  }
}

Future<void> _startApp() async {
  await NotificationService().init();
  // The next occurrence of a lapsed repeat is created here, at launch, so the
  // sweep below arms its reminder in the same pass.
  final rollResult = await StorageService().rollOverdueRecurringItems();
  if (rollResult case StorageFailure(:final error)) {
    debugPrint('Recurring rollover failed: $error');
  }
  unawaited(NotificationService().syncWindow());
  _widgetService.start();
  ThemeController().adoptLegacyTheme(SettingsService().getLegacyTheme());
  runApp(const MyApp());
}

Future<String?> _retryStartup() async {
  final error = await runStartup(
    storageInit: StorageService().init,
    settingsInit: SettingsService().init,
  );
  if (error == null) {
    await _startApp();
  }
  return error;
}

Future<void> _resetLocalData() async {
  try {
    await StorageService().deleteQuarantineCopies();
  } on Object catch (_) {}
  try {
    await StorageService().close();
  } on Object catch (_) {}
  try {
    await Hive.deleteBoxFromDisk(StorageService.listsBoxName);
  } on Object catch (_) {}
  try {
    await Hive.deleteBoxFromDisk(SettingsService.boxName);
  } on Object catch (_) {}
  await runStartup(
    storageInit: StorageService().init,
    settingsInit: SettingsService().init,
  );
  _widgetService.start();
  runApp(const MyApp());
}

class StartupErrorApp extends StatelessWidget {
  const StartupErrorApp({required this.diagnostics, super.key});

  final String diagnostics;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pandoo',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: StartupErrorScreen(
        diagnostics: diagnostics,
        onRetry: _retryStartup,
        onReset: _resetLocalData,
      ),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({this.linkStream, this.sharedTextStream, super.key});

  /// Overrides the platform `pandoo://` stream in tests.
  final Stream<Uri>? linkStream;

  /// Overrides the shared-text stream in tests.
  final Stream<String>? sharedTextStream;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late final StreamSubscription<Uri> _linkSubscription;
  late final StreamSubscription<Uri> _shareSubscription;

  @override
  void initState() {
    super.initState();
    final links = DeepLinkService();
    final notifications = NotificationService()..attach(links);
    final intents = widget.sharedTextStream == null
        ? QuickAddIntentService()
        : null;
    final sharedLinks = widget.sharedTextStream == null
        ? intents!.sharedTexts.map(buildQuickAddLink)
        : widget.sharedTextStream!.map(buildQuickAddLink);
    _linkSubscription = links.links.listen(
      (uri) => unawaited(links.handleUri(uri)),
    );
    // A shared or selected line opens the quick-add preview instead of saving.
    _shareSubscription = sharedLinks.listen(
      (uri) => unawaited(links.handleUri(uri)),
    );
    // Start after the first frame so a cold-start link finds a navigator.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      links.start(linkStream: widget.linkStream);
      unawaited(intents?.start() ?? Future<void>.value());
      TodaySnapshotService().start();
      unawaited(notifications.deliverLaunchTap(links));
    });
  }

  @override
  void dispose() {
    unawaited(_linkSubscription.cancel());
    unawaited(_shareSubscription.cancel());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final links = DeepLinkService();
    return NotificationWindowKeeper(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          SettingsService().notifier,
          ThemeController(),
        ]),
        builder: (context, _) {
          final settings = SettingsService().notifier.value;
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Pandoo',
            navigatorKey: links.navigatorKey,
            theme: AppTheme.light(accent: AppAccent.fromName(settings.accent)),
            darkTheme: AppTheme.dark(
              accent: AppAccent.fromName(settings.accent),
            ),
            themeMode: ThemeController().themeMode,
            locale: settings.locale,
            localeListResolutionCallback: resolveAppLocale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const HomeScreen(),
          );
        },
      ),
    );
  }
}
