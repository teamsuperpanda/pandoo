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
          ),
        ),
      ),
    );

    expect(find.text('Backup'), findsOneWidget);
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
  });

  testWidgets('disables the running action and shows a spinner', (
    tester,
  ) async {
    var exports = 0;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsBackupSection(
            encryptExport: true,
            onEncryptExportChanged: (_) {},
            exporting: true,
            importing: false,
            onExportBackup: () => exports++,
            onImportBackup: () {},
          ),
        ),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    final tile = tester.widget<ListTile>(
      find.ancestor(
        of: find.text('Export backup'),
        matching: find.byType(ListTile),
      ),
    );
    expect(tile.onTap, isNull);

    await tester.tap(find.text('Export backup'));
    expect(exports, 0);
  });
}
