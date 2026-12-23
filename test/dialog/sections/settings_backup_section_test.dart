import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_backup_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  testWidgets('toggles encryption and starts export and import', (
    tester,
  ) async {
    bool? encrypted;
    var exports = 0;
    var imports = 0;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsBackupSection(
            encryptExport: false,
            onEncryptExportChanged: (value) => encrypted = value,
            exporting: false,
            importing: false,
            onExportBackup: () => exports++,
            onImportBackup: () => imports++,
            storageBytes: 1536,
          ),
        ),
      ),
    );

    expect(find.text('Backup'), findsOneWidget);
    expect(find.text('Storage used'), findsOneWidget);
    expect(find.text('1.5 KB'), findsOneWidget);
    expect(find.byIcon(Icons.storage_outlined), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsOneWidget);
    expect(find.byIcon(Icons.archive_outlined), findsOneWidget);
    expect(find.byIcon(Icons.unarchive_outlined), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsNWidgets(2));
    expect(find.text('Encrypt export'), findsOneWidget);
    expect(find.text('Export backup'), findsOneWidget);
    expect(find.text('Import backup'), findsOneWidget);

    await tester.tap(find.text('Encrypt export'));
    await tester.pump();
    expect(encrypted, isTrue);

    await tester.tap(find.text('Export backup'));
    await tester.tap(find.text('Import backup'));
    expect(exports, 1);
    expect(imports, 1);
    expect(find.byType(CircularProgressIndicator), findsNothing);
    expect(find.byType(LinearProgressIndicator), findsNothing);
  });

  testWidgets('disables the running action and shows trailing progress', (
    tester,
  ) async {
    var exports = 0;
    bool? encrypted;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsBackupSection(
            encryptExport: true,
            onEncryptExportChanged: (value) => encrypted = value,
            exporting: true,
            importing: false,
            onExportBackup: () => exports++,
            onImportBackup: () {},
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.byType(LinearProgressIndicator), findsOneWidget);
    expect(find.byIcon(Icons.archive_outlined), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);
    final tile = tester.widget<ListTile>(
      find.ancestor(
        of: find.text('Export backup'),
        matching: find.byType(ListTile),
      ),
    );
    expect(tile.onTap, isNull);
    final toggle = tester.widget<SwitchListTile>(
      find.ancestor(
        of: find.text('Encrypt export'),
        matching: find.byType(SwitchListTile),
      ),
    );
    expect(toggle.onChanged, isNull);

    await tester.tap(find.text('Export backup'));
    await tester.tap(find.text('Encrypt export'));
    expect(exports, 0);
    expect(encrypted, isNull);
  });

  testWidgets('shows inline success and error status', (tester) async {
    Widget build({required bool isError}) => wrapWithMaterialApp(
      Scaffold(
        body: SettingsBackupSection(
          encryptExport: false,
          onEncryptExportChanged: (_) {},
          exporting: false,
          importing: false,
          onExportBackup: () {},
          onImportBackup: () {},
          statusTitle: isError ? 'Import failed' : 'Backup saved',
          statusMessage: isError
              ? 'The backup could not be imported.'
              : 'Saved to backup.json',
          statusIsError: isError,
        ),
      ),
    );

    await tester.pumpWidget(build(isError: false));
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    expect(find.text('Backup saved'), findsOneWidget);
    expect(find.text('Saved to backup.json'), findsOneWidget);

    await tester.pumpWidget(build(isError: true));
    expect(find.byIcon(Icons.error_outline), findsOneWidget);
    expect(find.text('Import failed'), findsOneWidget);
    expect(find.text('The backup could not be imported.'), findsOneWidget);
  });
}
