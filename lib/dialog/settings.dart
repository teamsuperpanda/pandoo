import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/about_screen.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

class SettingsDialog extends StatefulWidget {
  const SettingsDialog({
    super.key,
    this.backupDirectory,
    this.shareBackup,
    this.exportBackup,
    this.pickBackup,
    this.importBackup,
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

  @override
  State<SettingsDialog> createState() => _SettingsDialogState();
}

class _SettingsDialogState extends State<SettingsDialog> {
  late ThemeMode _themeMode;
  late String _languageCode;
  late bool _fabAnimation;
  bool _exporting = false;
  bool _importing = false;
  bool _encryptExport = false;

  @override
  void initState() {
    super.initState();
    final service = SettingsService();
    _themeMode = service.getThemeMode();
    final locale = service.getLocale();
    _languageCode = locale == null ? 'system' : tagFromLocale(locale);
    _fabAnimation = service.getFabAnimation();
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
      debugPrint('SettingsDialog failed to save: $error');
      if (!mounted) return;
      revert();
      showErrorSnackBar(
        context,
        title: context.l10n.settingsErrorTitle,
        message: context.l10n.settingsErrorMessage,
      );
    }
  }

  void _onThemeChanged(ThemeMode? value) {
    if (value == null) return;
    final previous = _themeMode;
    setState(() => _themeMode = value);
    unawaited(
      _persist(
        write: () => SettingsService().setThemeMode(value),
        revert: () => setState(() => _themeMode = previous),
      ),
    );
  }

  void _onLanguageChanged(String? languageCode) {
    if (languageCode == null) return;
    final previous = _languageCode;
    final locale = languageCode == 'system'
        ? null
        : localeFromTag(languageCode);
    setState(() => _languageCode = languageCode);
    unawaited(
      _persist(
        write: () => SettingsService().setLocale(locale),
        revert: () => setState(() => _languageCode = previous),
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

  Future<File> _runExport(String? passphrase) {
    final settings = SettingsService();
    return exportBackup(
      lists: StorageService().getAllLists(),
      settings: Settings(
        locale: settings.getLocale(),
        theme: settings.getThemeMode(),
        fabAnimation: settings.getFabAnimation(),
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
        builder: (context) => const _PassphraseDialog(encrypting: true),
      );
      if (passphrase == null || !mounted) return;
    }
    setState(() => _exporting = true);
    try {
      final file = await (widget.exportBackup ?? _runExport)(passphrase);
      await (widget.shareBackup ?? shareBackupFile)(file);
      if (!mounted) return;
      showAppSnackBar(
        context,
        title: l10n.backupSavedTitle,
        message: l10n.backupSavedMessage(file.path),
      );
    } on Object catch (error) {
      debugPrint('SettingsDialog failed to export backup: $error');
      if (!mounted) return;
      showErrorSnackBar(
        context,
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
        theme: settings.getThemeMode(),
        fabAnimation: settings.getFabAnimation(),
      ),
      mode: mode,
      backupDirectory: widget.backupDirectory,
    );
  }

  Future<void> _importBackup() async {
    if (_importing) return;
    final l10n = context.l10n;
    setState(() => _importing = true);
    try {
      final picked = await (widget.pickBackup ?? pickBackupFile)();
      if (picked == null) return;
      if (!mounted) return;
      var contents = picked.contents;
      if (isEncryptedBackup(contents)) {
        final passphrase = await showDialog<String>(
          context: context,
          builder: (context) => const _PassphraseDialog(encrypting: false),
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
        builder: (context) => _ImportPreviewDialog(preview: preview),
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
          debugPrint(
            'SettingsDialog failed to share pre-import backup: $error',
          );
        }
        if (!mounted) return;
      }
      showAppSnackBar(
        context,
        title: l10n.importCompleteTitle,
        message: message,
      );
    } on LibraryRestoreException catch (error) {
      debugPrint('SettingsDialog import rollback failed: $error');
      if (!mounted) return;
      showErrorSnackBar(
        context,
        title: l10n.importFailedTitle,
        message: l10n.importRestoreFailedMessage,
      );
    } on BackupImportException catch (error) {
      if (!mounted) return;
      showErrorSnackBar(
        context,
        title: l10n.importFailedTitle,
        message: error.message,
      );
    } on Object catch (error) {
      debugPrint('SettingsDialog failed to import backup: $error');
      if (!mounted) return;
      showErrorSnackBar(
        context,
        title: l10n.importFailedTitle,
        message: l10n.importFailedMessage,
      );
    } finally {
      if (mounted) setState(() => _importing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return AlertDialog(
      title: Semantics(header: true, child: Text(context.l10n.settings)),
      contentPadding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Theme Section
            Semantics(
              header: true,
              child: Text(
                context.l10n.theme,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              child: DropdownButtonFormField<ThemeMode>(
                key: ValueKey('theme-$_themeMode'),
                initialValue: _themeMode,
                isExpanded: true,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                items: [
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text(context.l10n.system),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text(context.l10n.light),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.dark,
                    child: Text(context.l10n.dark),
                  ),
                ],
                onChanged: _onThemeChanged,
              ),
            ),
            const SizedBox(height: 24),

            // Language Section
            Semantics(
              header: true,
              child: Text(
                context.l10n.language,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Semantics(
              child: DropdownButtonFormField<String>(
                key: ValueKey('language-$_languageCode'),
                initialValue: _languageCode,
                isExpanded: true,
                decoration: const InputDecoration(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                items: languageOptions.entries.map((entry) {
                  return DropdownMenuItem<String>(
                    value: entry.key,
                    child: Text(
                      entry.key == 'system' ? context.l10n.system : entry.value,
                    ),
                  );
                }).toList(),
                onChanged: _onLanguageChanged,
              ),
            ),
            const SizedBox(height: 24),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(context.l10n.encryptExport),
              subtitle: Text(context.l10n.encryptExportWarning),
              value: _encryptExport,
              onChanged: (value) => setState(() => _encryptExport = value),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: _exporting
                  ? const SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.save_alt),
              title: Text(context.l10n.exportBackup),
              onTap: _exporting ? null : _exportBackup,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: _importing
                  ? const SizedBox.square(
                      dimension: 24,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.file_open),
              title: Text(context.l10n.importBackup),
              onTap: _importing ? null : _importBackup,
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.info_outline),
              title: Text(context.l10n.about),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute<AboutScreen>(
                    builder: (context) => const AboutScreen(),
                    settings: const RouteSettings(name: '/about'),
                  ),
                );
              },
            ),
            const SizedBox(height: 24),

            // Add Button Section
            Semantics(
              header: true,
              child: Text(
                context.l10n.animateAddButton,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Semantics(
              button: true,
              label: context.l10n.animateAddButton,
              child: SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.l10n.animateAddButton),
                value: _fabAnimation,
                onChanged: _onFabAnimationChanged,
              ),
            ),
          ],
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      actions: [
        Semantics(
          button: true,
          label: context.l10n.close,
          child: TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.close),
          ),
        ),
      ],
    );
  }
}

class _PassphraseDialog extends StatefulWidget {
  const _PassphraseDialog({required this.encrypting});

  final bool encrypting;

  @override
  State<_PassphraseDialog> createState() => _PassphraseDialogState();
}

class _PassphraseDialogState extends State<_PassphraseDialog> {
  final _controller = TextEditingController();
  final _confirmController = TextEditingController();
  bool _mismatch = false;

  @override
  void dispose() {
    _controller.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final passphrase = _controller.text;
    if (passphrase.trim().isEmpty) return;
    if (widget.encrypting && passphrase != _confirmController.text) {
      setState(() => _mismatch = true);
      return;
    }
    Navigator.pop(context, passphrase);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.encrypting ? l10n.encryptExport : l10n.importBackup),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: true,
            decoration: InputDecoration(labelText: l10n.passphrase),
            onSubmitted: widget.encrypting ? null : (_) => _submit(),
          ),
          if (widget.encrypting) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _confirmController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.confirmPassphrase,
                errorText: _mismatch ? l10n.passphraseMismatch : null,
              ),
              onSubmitted: (_) => _submit(),
            ),
          ],
          const SizedBox(height: 12),
          Text(l10n.encryptExportWarning),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(
            widget.encrypting ? l10n.exportBackup : l10n.importBackup,
          ),
        ),
      ],
    );
  }
}

class _ImportPreviewDialog extends StatelessWidget {
  const _ImportPreviewDialog({required this.preview});

  final BackupImportPreview preview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.importPreviewTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.importPreviewMessage(
                preview.newLists + preview.replacedLists,
                preview.newItems + preview.replacedItems,
                preview.newLists,
                preview.replacedLists,
                preview.newItems,
                preview.replacedItems,
              ),
            ),
            const SizedBox(height: 12),
            Text(l10n.importReplaceHint),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, BackupImportMode.merge),
          child: Text(l10n.importMerge),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, BackupImportMode.replace),
          child: Text(l10n.importReplace),
        ),
      ],
    );
  }
}
