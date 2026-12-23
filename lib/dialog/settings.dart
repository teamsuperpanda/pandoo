import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/notification_permission_dialog.dart';
import 'package:pandoo/dialog/settings/import_preview_dialog.dart';
import 'package:pandoo/dialog/settings/passphrase_dialog.dart';
import 'package:pandoo/dialog/settings/settings_backup_section.dart';
import 'package:pandoo/dialog/settings/settings_language_section.dart';
import 'package:pandoo/dialog/settings/settings_other_section.dart';
import 'package:pandoo/dialog/settings/settings_theme_section.dart';
import 'package:pandoo/dialog/settings/settings_widget_section.dart';
import 'package:pandoo/dialog/whats_new_dialog.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/about_screen.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/services/storage_usage.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

class SettingsSheet extends StatefulWidget {
  const SettingsSheet({
    super.key,
    this.backupDirectory,
    this.shareBackup,
    this.exportBackup,
    this.pickBackup,
    this.importBackup,
    this.storageUsage,
  });

  /// Destination for the backup file. Defaults to the documents directory.
  final Directory? backupDirectory;

  /// Hands the written file to the OS. Defaults to the share sheet; tests
  /// inject a spy so no platform channel is touched.
  final Future<void> Function(File file)? shareBackup;

  /// Runs the export. Defaults to [exportBackup]; tests can replace it to skip
  /// the isolate that [exportBackup] uses. The argument is the passphrase when
  /// the user asked for an encrypted backup, and null for a plain one.
  final Future<File> Function(String? passphrase)? exportBackup;

  /// Chooses a backup file. Defaults to [pickBackupFile]; tests inject a fake
  /// so no platform channel is touched.
  final Future<PickedBackup?> Function()? pickBackup;

  /// Applies a chosen backup. Defaults to [importBackup]; tests can replace it
  /// to avoid touching Hive.
  final Future<BackupImportResult> Function(
    PickedBackup picked,
    BackupImportMode mode,
  )?
  importBackup;

  /// Reads the on-disk data size. Defaults to [readStorageUsage]; tests can
  /// inject a fixed figure so no Hive files are read.
  final int Function()? storageUsage;

  @override
  State<SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends State<SettingsSheet> {
  final List<LanguageOption> _languageOptions = languageOptionsFor(
    AppLocalizations.supportedLocales,
  );
  late AppAccent _accent;
  late String _languageTag;
  late bool _fabAnimation;
  late String? _widgetListName;
  bool _exporting = false;
  bool _importing = false;
  bool _encryptExport = false;
  int? _storageBytes;
  String? _backupStatusTitle;
  String? _backupStatusMessage;
  bool _backupStatusIsError = false;

  final GlobalKey<ScaffoldMessengerState> _messengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  void initState() {
    super.initState();
    final service = SettingsService();
    _accent = service.getAccent();
    _languageTag = _tagFor(service.getLocale());
    _fabAnimation = service.getFabAnimation();
    _widgetListName = service.getWidgetListName();
    _storageBytes = (widget.storageUsage ?? readStorageUsage)();
  }

  void _setBackupStatus({
    String? title,
    String? message,
    bool isError = false,
  }) {
    setState(() {
      _backupStatusTitle = title;
      _backupStatusMessage = message;
      _backupStatusIsError = isError;
    });
  }

  void _showSnackBar({
    required String title,
    required String message,
    bool isError = false,
  }) {
    _messengerKey.currentState
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        appSnackBar(context, title: title, message: message, isError: isError),
      );
  }

  /// Maps the stored locale to a tag the picker offers. A locale this build no
  /// longer ships falls back to the system default instead of asserting.
  String _tagFor(Locale? locale) {
    if (locale == null) return 'system';
    final tag = tagFromLocale(locale);
    return _languageOptions.any((option) => option.tag == tag) ? tag : 'system';
  }

  /// Applies the change, writes it, and reverts the control plus shows an
  /// error when the write fails.
  Future<void> _persist({
    required Future<void> Function() write,
    required VoidCallback revert,
  }) async {
    try {
      await write();
    } on Object catch (error) {
      debugPrint('SettingsSheet failed to save: $error');
      if (!mounted) return;
      revert();
      _showSnackBar(
        isError: true,
        title: context.l10n.settingsErrorTitle,
        message: context.l10n.settingsErrorMessage,
      );
    }
  }

  void _onAccentChanged(AppAccent value) {
    final previous = _accent;
    setState(() => _accent = value);
    unawaited(
      _persist(
        write: () => SettingsService().setAccent(value),
        revert: () => setState(() => _accent = previous),
      ),
    );
  }

  void _onLanguageChanged(String tag) {
    final previous = _languageTag;
    final locale = tag == 'system' ? null : localeFromTag(tag);
    setState(() => _languageTag = tag);
    unawaited(
      _persist(
        write: () => SettingsService().setLocale(locale),
        revert: () => setState(() => _languageTag = previous),
      ),
    );
  }

  void _onFabAnimationChanged(bool value) {
    final previous = _fabAnimation;
    setState(() => _fabAnimation = value);
    unawaited(
      _persist(
        write: () => SettingsService().setFabAnimation(value),
        revert: () => setState(() => _fabAnimation = previous),
      ),
    );
  }

  void _onWidgetListChanged(String? name) {
    final previous = _widgetListName;
    setState(() => _widgetListName = name);
    unawaited(
      _persist(
        write: () => SettingsService().setWidgetListName(name),
        revert: () => setState(() => _widgetListName = previous),
      ),
    );
  }

  Future<File> _runExport(String? passphrase) {
    final settings = SettingsService();
    return exportBackup(
      lists: StorageService().getAllLists(),
      settings: Settings(
        locale: settings.getLocale(),
        fabAnimation: settings.getFabAnimation(),
        accent: settings.getAccent().name,
      ),
      directory: widget.backupDirectory,
      hiveSchemaVersion: StorageService().schemaVersion ?? 0,
      passphrase: passphrase,
    );
  }

  Future<void> _exportBackup() async {
    if (_exporting) return;
    final l10n = context.l10n;
    String? passphrase;
    if (_encryptExport) {
      passphrase = await showDialog<String>(
        context: context,
        builder: (context) => const PassphraseDialog(encrypting: true),
      );
      if (passphrase == null || !mounted) return;
    }
    setState(() {
      _exporting = true;
      _backupStatusTitle = null;
      _backupStatusMessage = null;
    });
    try {
      final file = await (widget.exportBackup ?? _runExport)(passphrase);
      await (widget.shareBackup ?? shareBackupFile)(file);
      if (!mounted) return;
      _setBackupStatus(
        title: l10n.backupSavedTitle,
        message: l10n.backupSavedMessage(file.path),
      );
    } on Object catch (error) {
      debugPrint('SettingsSheet failed to export backup: $error');
      if (!mounted) return;
      _setBackupStatus(
        isError: true,
        title: l10n.settingsErrorTitle,
        message: l10n.backupFailedMessage,
      );
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<BackupImportResult> _runImport(
    PickedBackup picked,
    BackupImportMode mode,
  ) {
    final settings = SettingsService();
    return importBackup(
      picked: picked,
      storage: StorageService(),
      settings: Settings(
        locale: settings.getLocale(),
        fabAnimation: settings.getFabAnimation(),
        accent: settings.getAccent().name,
      ),
      mode: mode,
      backupDirectory: widget.backupDirectory,
    );
  }

  Future<void> _importBackup() async {
    if (_importing) return;
    final l10n = context.l10n;
    setState(() {
      _importing = true;
      _backupStatusTitle = null;
      _backupStatusMessage = null;
    });
    try {
      final picked = await (widget.pickBackup ?? pickBackupFile)();
      if (picked == null) return;
      if (!mounted) return;
      var contents = picked.contents;
      if (isEncryptedBackup(contents)) {
        final passphrase = await showDialog<String>(
          context: context,
          builder: (context) => const PassphraseDialog(encrypting: false),
        );
        if (passphrase == null || !mounted) return;
        contents = await decryptBackup(picked.name, contents, passphrase);
        if (!mounted) return;
      }
      final preview = previewBackup(
        parseBackupFile(picked.name, contents),
        StorageService().getAllLists(),
      );
      if (!mounted) return;
      final mode = await showDialog<BackupImportMode>(
        context: context,
        builder: (context) => ImportPreviewDialog(preview: preview),
      );
      if (mode == null || !mounted) return;
      final result = await (widget.importBackup ?? _runImport)(
        PickedBackup(name: picked.name, contents: contents),
        mode,
      );
      if (!mounted) return;
      var message = l10n.importCompleteMessage(
        result.preview.newLists + result.preview.replacedLists,
        result.preview.newItems + result.preview.replacedItems,
      );
      final backup = result.preImportBackup;
      if (backup != null) {
        message = '$message\n${l10n.backupSavedMessage(backup.path)}';
        try {
          await (widget.shareBackup ?? shareBackupFile)(backup);
        } on Object catch (error) {
          // The import already succeeded; the path is in the message either
          // way, so a failed share is not an import failure.
          debugPrint('SettingsSheet failed to share pre-import backup: $error');
        }
        if (!mounted) return;
      }
      setState(() {
        _backupStatusTitle = l10n.importCompleteTitle;
        _backupStatusMessage = message;
        _backupStatusIsError = false;
        _storageBytes = (widget.storageUsage ?? readStorageUsage)();
      });
      // Imported items may carry a due time, so give them their reminders now.
      unawaited(NotificationService().syncWindow());
    } on LibraryRestoreException catch (error) {
      debugPrint('SettingsSheet import rollback failed: $error');
      if (!mounted) return;
      _setBackupStatus(
        isError: true,
        title: l10n.importFailedTitle,
        message: l10n.importRestoreFailedMessage,
      );
    } on BackupImportException catch (error) {
      if (!mounted) return;
      _setBackupStatus(
        isError: true,
        title: l10n.importFailedTitle,
        message: error.message,
      );
    } on Object catch (error) {
      debugPrint('SettingsSheet failed to import backup: $error');
      if (!mounted) return;
      _setBackupStatus(
        isError: true,
        title: l10n.importFailedTitle,
        message: l10n.importFailedMessage,
      );
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  /// The prompt every timed save would ask, offered on request after a decline.
  /// This tap is also the only path that may ask for the exact-alarm grant.
  Future<void> _openNotifications() =>
      promptForNotificationPermission(context, offerExact: true);

  void _openWhatsNew() {
    unawaited(
      showDialog<void>(
        context: context,
        builder: (context) => const WhatsNewDialog(),
      ),
    );
  }

  void _openAbout() {
    Navigator.push(
      context,
      MaterialPageRoute<AboutScreen>(
        builder: (context) => const AboutScreen(),
        settings: const RouteSettings(name: '/about'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // The scaffold sets resizeToAvoidBottomInset to false, so it will not
    // shrink its body for the keyboard: the body pads itself by this inset.
    final keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    // Sizing above the scaffold keeps the route at 92 percent of the viewport,
    // so the modal barrier above the sheet stays tappable.
    return FractionallySizedBox(
      heightFactor: 0.92,
      alignment: Alignment.bottomCenter,
      // The sheet is a route of its own, so it hosts its own messenger: a
      // snackbar from the page beneath would paint behind the sheet.
      child: ScaffoldMessenger(
        key: _messengerKey,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          resizeToAvoidBottomInset: false,
          body: AnimatedPadding(
            duration: const Duration(milliseconds: 150),
            curve: Curves.easeOut,
            padding: EdgeInsets.only(bottom: keyboardInset),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 12, 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Semantics(
                            header: true,
                            child: Text(
                              l10n.settings,
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(l10n.close),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SettingsThemeSection(
                            accent: _accent,
                            onAccentChanged: _onAccentChanged,
                          ),
                          const SizedBox(height: 24),
                          SettingsLanguageSection(
                            options: [
                              LanguageOption(
                                tag: 'system',
                                locale: null,
                                displayName: l10n.system,
                              ),
                              ..._languageOptions,
                            ],
                            value: _languageTag,
                            onChanged: _onLanguageChanged,
                          ),
                          const SizedBox(height: 24),
                          SettingsWidgetSection(
                            listNames: [
                              for (final list in StorageService().getAllLists())
                                list.name,
                            ],
                            value: _widgetListName,
                            onChanged: _onWidgetListChanged,
                          ),
                          const SizedBox(height: 24),
                          SettingsBackupSection(
                            encryptExport: _encryptExport,
                            onEncryptExportChanged: (value) =>
                                setState(() => _encryptExport = value),
                            exporting: _exporting,
                            importing: _importing,
                            onExportBackup: () => unawaited(_exportBackup()),
                            onImportBackup: () => unawaited(_importBackup()),
                            storageBytes: _storageBytes,
                            statusTitle: _backupStatusTitle,
                            statusMessage: _backupStatusMessage,
                            statusIsError: _backupStatusIsError,
                          ),
                          const SizedBox(height: 24),
                          SettingsOtherSection(
                            fabAnimation: _fabAnimation,
                            onFabAnimationChanged: _onFabAnimationChanged,
                            onOpenNotifications: () =>
                                unawaited(_openNotifications()),
                            onOpenWhatsNew: _openWhatsNew,
                            onOpenAbout: _openAbout,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
