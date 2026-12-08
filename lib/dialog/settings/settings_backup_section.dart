import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Backup controls: encryption toggle plus the export and import actions.
class SettingsBackupSection extends StatelessWidget {
  const SettingsBackupSection({
    super.key,
    required this.encryptExport,
    required this.onEncryptExportChanged,
    required this.exporting,
    required this.importing,
    required this.onExportBackup,
    required this.onImportBackup,
  });

  final bool encryptExport;
  final ValueChanged<bool> onEncryptExportChanged;

  /// While true the export runs: the tile is disabled and shows a spinner.
  final bool exporting;

  /// While true the import runs: the tile is disabled and shows a spinner.
  final bool importing;

  final VoidCallback onExportBackup;
  final VoidCallback onImportBackup;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.encryptExport),
          subtitle: Text(l10n.encryptExportWarning),
          value: encryptExport,
          onChanged: onEncryptExportChanged,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: exporting
              ? const _TileSpinner()
              : const Icon(Icons.save_alt),
          title: Text(l10n.exportBackup),
          onTap: exporting ? null : onExportBackup,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: importing
              ? const _TileSpinner()
              : const Icon(Icons.file_open),
          title: Text(l10n.importBackup),
          onTap: importing ? null : onImportBackup,
        ),
      ],
    );
  }
}

class _TileSpinner extends StatelessWidget {
  const _TileSpinner();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 24,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}
