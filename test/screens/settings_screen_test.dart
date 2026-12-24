import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:mockito/mockito.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/dialog/settings/language_picker_dialog.dart';
import 'package:pandoo/dialog/settings/passphrase_dialog.dart';
import 'package:pandoo/dialog/settings/settings_language_section.dart';
import 'package:pandoo/dialog/whats_new_dialog.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/locale_adapter.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/models/theme_mode_adapter.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../helpers/test_helpers.dart';
import '../helpers/widget_wrapper.dart';

/// The passphrase dialog's own fields, scoped so other text fields cannot
/// make the finder ambiguous.
Finder _passphraseFields() => find.descendant(
  of: find.byType(PassphraseDialog),
  matching: find.byType(TextField),
);

/// Scrolls the page to a tile before tapping it: the page is taller than the
/// 600px test viewport, so a bare tap would land outside the render tree.
Future<void> _tapSetting(WidgetTester tester, String label) async {
  await tester.ensureVisible(find.text(label));
  await tester.pumpAndSettle();
  await tester.tap(find.text(label));
}

void main() {
  group('SettingsScreen', () {
    Directory? hiveDir;

    setUpAll(() async {
      hiveDir = await initializeHiveForTesting();
      if (!Hive.isAdapterRegistered(2)) {
        Hive.registerAdapter(SettingsAdapter());
      }
      if (!Hive.isAdapterRegistered(100)) {
        Hive.registerAdapter(ThemeModeAdapter());
      }
      if (!Hive.isAdapterRegistered(101)) {
        Hive.registerAdapter(LocaleAdapter());
      }
    });

    setUp(() async {
      if (Hive.isBoxOpen('settings_db')) {
        await Hive.box<Settings>('settings_db').close();
      }
      await Hive.deleteBoxFromDisk('settings_db');
      final box = await Hive.openBox<Settings>('settings_db');
      SettingsService.setTestInstance(box);
    });

    tearDownAll(() async {
      await Hive.close();
      hiveDir?.deleteSync(recursive: true);
    });

    testWidgets('renders theme and language sections', (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);
      expect(find.text('Theme color'), findsOneWidget);
      expect(find.text('Language'), findsOneWidget);
      expect(find.text('System'), findsOneWidget);
      expect(find.byType(DropdownButtonFormField<ThemeMode>), findsNothing);
      expect(find.text('Animation'), findsAtLeast(1));
      expect(find.text('Close'), findsNothing);
      expect(find.text('Backup'), findsOneWidget);
      expect(find.text('About'), findsOneWidget);
      expect(find.text('Export backup'), findsOneWidget);
      expect(find.text('Import backup'), findsOneWidget);
    });

    testWidgets('shows the storage usage row in the backup section', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(body: SettingsScreen(storageUsage: () => 2048)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Backup'), findsOneWidget);
      expect(find.text('Storage used'), findsOneWidget);
      expect(find.text('2.0 KB'), findsOneWidget);
    });

    testWidgets("opens What's new from the page", (tester) async {
      await tester.pumpWidget(wrapWithMaterialApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      await _tapSetting(tester, "What's new");
      await tester.pumpAndSettle();

      expect(find.byType(WhatsNewDialog), findsOneWidget);
      expect(find.text('Version 3.0.0'), findsOneWidget);

      await tester.tap(find.text('Close').last);
      await tester.pumpAndSettle();
      expect(find.byType(WhatsNewDialog), findsNothing);
    });

    testWidgets('tapping Export backup shares the file and shows success', (
      tester,
    ) async {
      final file = File('${hiveDir!.path}/pandoo-backup-test.json');
      final exported = Completer<File>();
      File? shared;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              exportBackup: (passphrase) => exported.future,
              shareBackup: (file) async {
                shared = file;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Export backup');
      await tester.pump();
      // While the export runs the tile is disabled and shows a spinner.
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(
        tester
            .widget<ListTile>(
              find.ancestor(
                of: find.text('Export backup'),
                matching: find.byType(ListTile),
              ),
            )
            .onTap,
        isNull,
      );

      exported.complete(file);
      await tester.pump();
      await tester.pump();

      expect(shared?.path, file.path);
      expect(find.text('Saved to ${file.path}'), findsOneWidget);
      expect(find.textContaining('Saved to'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      // Let the snackbar timer elapse so no timer survives the test.
      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('tapping Export backup shows an error when it fails', (
      tester,
    ) async {
      var shared = false;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              exportBackup: (passphrase) async => throw StateError('boom'),
              shareBackup: (file) async {
                shared = true;
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Export backup');
      await tester.pump();
      await tester.pump();

      expect(shared, isFalse);
      expect(
        find.text('The backup could not be written. Try again.'),
        findsOneWidget,
      );
      expect(find.byType(CircularProgressIndicator), findsNothing);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('shows the export snackbar on the settings page', (
      tester,
    ) async {
      final file = File('${hiveDir!.path}/pandoo-backup-open-sheet.json');

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => SettingsScreen(
                    exportBackup: (passphrase) async => file,
                    shareBackup: (file) async {},
                  ),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await _tapSetting(tester, 'Export backup');
      await tester.pump();
      await tester.pump();

      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(SettingsScreen),
          matching: find.text('Backup saved'),
        ),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('resizes the page above the keyboard inset', (tester) async {
      tester.view.physicalSize = const Size(800, 600);
      tester.view.devicePixelRatio = 1;
      tester.view.viewInsets = const FakeViewPadding(bottom: 300);
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetViewInsets();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(wrapWithMaterialApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      const inset = 300.0;
      final viewportHeight =
          tester.view.physicalSize.height / tester.view.devicePixelRatio;
      expect(
        tester.getRect(find.byType(SingleChildScrollView)).bottom,
        lessThanOrEqualTo(viewportHeight - inset),
      );
      expect(
        tester.getRect(find.byKey(const Key('currentLanguageName'))).top,
        lessThan(viewportHeight - inset),
      );
    });

    testWidgets('opens as a full-screen page with a back button', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (context) => const SettingsScreen(),
                ),
              ),
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      final viewport = tester.view.physicalSize / tester.view.devicePixelRatio;
      expect(find.byType(SettingsScreen), findsOneWidget);
      expect(find.byType(BottomSheet), findsNothing);
      expect(
        tester.getRect(find.byType(SettingsScreen)).height,
        viewport.height,
      );

      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(find.byType(SettingsScreen), findsNothing);
    });

    testWidgets('shows the current language without opening a dropdown', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: SettingsScreen())),
      );
      await tester.pumpAndSettle();

      expect(
        find.descendant(
          of: find.byType(SettingsLanguageSection),
          matching: find.byType(DropdownButtonFormField<String>),
        ),
        findsNothing,
        reason: 'the language picker is a list, not a dropdown',
      );
      expect(
        tester.widget<Text>(find.byKey(const Key('currentLanguageName'))).data,
        'System',
      );
    });

    testWidgets('language row opens the searchable picker and applies it', (
      tester,
    ) async {
      SettingsService.setTestInstance(_MemorySettingsBox(Settings()));
      await tester.pumpWidget(wrapWithMaterialApp(const SettingsScreen()));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('currentLanguageName')));
      await tester.pumpAndSettle();

      expect(find.byType(LanguagePickerDialog), findsOneWidget);

      await tester.enterText(find.byKey(const Key('languageSearch')), 'deu');
      await tester.pump();

      expect(find.text('Deutsch'), findsOneWidget);
      expect(find.byType(RadioListTile<String>), findsOneWidget);

      await tester.tap(find.text('Deutsch'));
      await tester.pumpAndSettle();

      expect(find.byType(LanguagePickerDialog), findsNothing);
      expect(
        tester.widget<Text>(find.byKey(const Key('currentLanguageName'))).data,
        'Deutsch',
      );
      expect(SettingsService().getLocale(), const Locale('de'));
    });

    testWidgets('fits a small landscape screen without overflowing', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(480, 320);
      tester.view.devicePixelRatio = 1;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: SettingsScreen())),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Settings'), findsOneWidget);
      const viewport = Rect.fromLTWH(0, 0, 480, 320);
      final swatchRect = tester.getRect(
        find.byKey(const ValueKey('accent-green'), skipOffstage: false),
      );
      expect(viewport.contains(swatchRect.topLeft), isTrue);
      expect(viewport.contains(swatchRect.bottomRight), isTrue);
    });

    testWidgets('toggling haptic feedback saves the setting', (tester) async {
      SettingsService.setTestInstance(_MemorySettingsBox(Settings()));
      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: SettingsScreen())),
      );
      await tester.pumpAndSettle();

      final toggle = find.widgetWithText(SwitchListTile, 'Haptic feedback');
      await tester.ensureVisible(toggle);
      await tester.pumpAndSettle();
      expect(tester.widget<SwitchListTile>(toggle).value, isTrue);

      await tester.tap(toggle);
      await tester.pump();
      await tester.pump();

      expect(SettingsService().getHapticsEnabled(), isFalse);
      expect(tester.widget<SwitchListTile>(toggle).value, isFalse);
    });

    // Note: widget tests for swatch/switch persistence are not feasible in
    // testWidgets because Hive's I/O is incompatible with the fakeAsync zone.
    // Those persistence paths are covered in test/services/settings_service_test.dart.
    testWidgets('reverts an accent change when the write fails', (
      tester,
    ) async {
      final box = _FailOnceSettingsBox(Settings());
      SettingsService.setTestInstance(box);

      await tester.pumpWidget(
        wrapWithMaterialApp(const Scaffold(body: SettingsScreen())),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const ValueKey('accent-blue')));
      await tester.pump();
      await tester.pump();

      expect(find.text('The change was reverted. Try again.'), findsOneWidget);
      expect(SettingsService().getAccent(), AppAccent.green);
    });

    testWidgets('importing previews counts and applies the chosen mode', (
      tester,
    ) async {
      final document = buildBackupDocument(
        lists: [
          ListModel(
            name: 'Groceries',
            order: 0,
            items: [
              TodoItem(id: 'a', text: 'A'),
              TodoItem(id: 'b', text: 'B'),
            ],
          ),
        ],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 0,
      );
      BackupImportMode? applied;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              pickBackup: () async => PickedBackup(
                name: 'pandoo-backup.json',
                contents: jsonEncode(document),
              ),
              importBackup: (picked, mode) async {
                applied = mode;
                return BackupImportResult(
                  preview: previewBackup(
                    parseBackup(picked.contents),
                    const [],
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(find.textContaining('1 lists are new'), findsOneWidget);
      expect(find.text('Replace all'), findsOneWidget);

      await tester.tap(find.text('Merge'));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(applied, BackupImportMode.merge);
      expect(find.text('Imported 1 lists and 2 items.'), findsOneWidget);
      expect(find.textContaining('1 lists and 2 items'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('a malformed backup shows an actionable file-name error', (
      tester,
    ) async {
      var imported = false;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              pickBackup: () async =>
                  const PickedBackup(name: 'broken.json', contents: '{'),
              importBackup: (picked, mode) async {
                imported = true;
                return BackupImportResult(
                  preview: previewBackup(
                    parseBackup(picked.contents),
                    const [],
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump();

      expect(imported, isFalse);
      expect(find.textContaining('broken.json'), findsOneWidget);
      expect(find.text('Import failed'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('a replace import shares and names the pre-import backup', (
      tester,
    ) async {
      final document = buildBackupDocument(
        lists: [ListModel(name: 'Groceries', order: 0)],
        settings: Settings(),
        exportedAt: DateTime.utc(2026, 12, 6),
        hiveSchemaVersion: 0,
      );
      final backup = File('${hiveDir!.path}/pandoo-backup-pre.json');
      File? shared;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              shareBackup: (file) async {
                shared = file;
              },
              pickBackup: () async => PickedBackup(
                name: 'pandoo-backup.json',
                contents: jsonEncode(document),
              ),
              importBackup: (picked, mode) async => BackupImportResult(
                preview: previewBackup(parseBackup(picked.contents), const []),
                preImportBackup: backup,
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      final dialog = find.byType(AlertDialog);
      final errorColor = Theme.of(tester.element(dialog)).colorScheme.error;
      expect(
        find.descendant(of: dialog, matching: find.byType(FilledButton)),
        findsNothing,
      );
      expect(dialogActionForegroundColor(tester, 'Replace all'), errorColor);
      expect(dialogActionForegroundColor(tester, 'Merge'), isNull);
      expect(dialogActionForegroundColor(tester, 'Cancel'), isNull);

      await tester.tap(find.text('Replace all'));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(shared?.path, backup.path);
      expect(
        find.textContaining('Imported 1 lists and 0 items'),
        findsOneWidget,
      );
      expect(find.textContaining(backup.path), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('a failed import uses the import failure message', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              pickBackup: () async => PickedBackup(
                name: 'pandoo-backup.json',
                contents: jsonEncode(
                  buildBackupDocument(
                    lists: [ListModel(name: 'Groceries', order: 0)],
                    settings: Settings(),
                    exportedAt: DateTime.utc(2026, 12, 6),
                    hiveSchemaVersion: 0,
                  ),
                ),
              ),
              importBackup: (picked, mode) async => throw StateError('disk'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Merge'));
      await tester.pump();
      await tester.pump();

      expect(
        find.text(
          'The backup could not be imported. Your lists were not changed. '
          'Try again.',
        ),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('a failed rollback asks the user to recover', (tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              pickBackup: () async => PickedBackup(
                name: 'pandoo-backup.json',
                contents: jsonEncode(
                  buildBackupDocument(
                    lists: [ListModel(name: 'Groceries', order: 0)],
                    settings: Settings(),
                    exportedAt: DateTime.utc(2026, 12, 6),
                    hiveSchemaVersion: 0,
                  ),
                ),
              ),
              importBackup: (picked, mode) async =>
                  throw const LibraryRestoreException('restore failed'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      await tester.tap(find.text('Merge'));
      await tester.pump();
      await tester.pump();

      expect(
        find.text(
          'The import failed and your previous lists could not be restored. '
          'Import the backup Pandoo saved before this import.',
        ),
        findsOneWidget,
      );

      await tester.pump(const Duration(seconds: 5));
    });
    testWidgets('encrypt export asks for a passphrase and warns about loss', (
      tester,
    ) async {
      String? used;
      final file = File('${hiveDir!.path}/pandoo-backup-encrypted.json');

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              exportBackup: (passphrase) async {
                used = passphrase;
                return file;
              },
              shareBackup: (file) async {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Encrypt export'), findsOneWidget);
      await _tapSetting(tester, 'Encrypt export');
      await tester.pumpAndSettle();
      expect(find.textContaining('no way to recover'), findsOneWidget);

      await _tapSetting(tester, 'Export backup');
      await tester.pumpAndSettle();

      expect(_passphraseFields(), findsNWidgets(2));
      expect(find.textContaining('no way to recover'), findsNWidgets(2));

      await tester.enterText(_passphraseFields().at(0), 'secret phrase');
      await tester.enterText(_passphraseFields().at(1), 'secret phrase');
      await tester.tap(find.widgetWithText(TextButton, 'Export backup'));
      await tester.pumpAndSettle();

      expect(used, 'secret phrase');
      expect(find.textContaining('Saved to'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('encrypt export refuses a mismatched confirmation', (
      tester,
    ) async {
      var exported = false;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              exportBackup: (passphrase) async {
                exported = true;
                return File('${hiveDir!.path}/pandoo-backup-encrypted.json');
              },
              shareBackup: (file) async {},
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Encrypt export');
      await tester.pumpAndSettle();
      await _tapSetting(tester, 'Export backup');
      await tester.pumpAndSettle();

      await tester.enterText(_passphraseFields().at(0), 'secret phrase');
      await tester.enterText(_passphraseFields().at(1), 'secret phras');
      await tester.tap(find.widgetWithText(TextButton, 'Export backup'));
      await tester.pump();

      expect(exported, isFalse);
      expect(find.text('Passphrases do not match.'), findsOneWidget);
      expect(_passphraseFields(), findsNWidgets(2));
      expect(
        tester.widget<TextField>(_passphraseFields().at(0)).controller?.text,
        'secret phrase',
      );

      await tester.enterText(_passphraseFields().at(1), 'secret phrase');
      await tester.tap(find.widgetWithText(TextButton, 'Export backup'));
      await tester.pumpAndSettle();

      expect(exported, isTrue);
      expect(find.textContaining('Saved to'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });

    testWidgets('an unreadable encrypted backup fails cleanly', (tester) async {
      // A wrapper from a future format: detected as encrypted, rejected before
      // any decryption or storage write.
      const encrypted = '{"format":"pandoo-encrypted-backup","version":2}';
      var imported = false;

      await tester.pumpWidget(
        wrapWithMaterialApp(
          Scaffold(
            body: SettingsScreen(
              pickBackup: () async => const PickedBackup(
                name: 'pandoo-backup.json',
                contents: encrypted,
              ),
              importBackup: (picked, mode) async {
                imported = true;
                return BackupImportResult(
                  preview: previewBackup(
                    parseBackup(picked.contents),
                    const [],
                  ),
                );
              },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      await _tapSetting(tester, 'Import backup');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.textContaining('no way to recover'), findsNWidgets(2));

      await tester.enterText(_passphraseFields(), 'any passphrase');
      await tester.tap(find.widgetWithText(TextButton, 'Import backup'));
      await tester.pump();
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(imported, isFalse);
      expect(find.text('Import failed'), findsOneWidget);
      expect(find.textContaining('not supported'), findsOneWidget);

      await tester.pump(const Duration(seconds: 5));
    });
  });
}

class _MemorySettingsBox extends Mock implements Box<Settings> {
  _MemorySettingsBox(this.stored);

  Settings stored;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => stored;

  @override
  Future<void> put(dynamic key, Settings value) async => stored = value;
}

class _FailOnceSettingsBox extends Mock implements Box<Settings> {
  _FailOnceSettingsBox(this.stored);

  Settings stored;
  bool _failNextPut = true;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => stored;

  @override
  Future<void> put(dynamic key, Settings value) async {
    if (_failNextPut) {
      _failNextPut = false;
      throw StateError('Simulated settings write failure');
    }
    stored = value;
  }
}
