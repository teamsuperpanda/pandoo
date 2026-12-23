import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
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
    return SettingsSection(
      title: l10n.backup,
      children: [
        SwitchListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gapMd,
          ),
          title: Text(l10n.encryptExport),
          subtitle: Text(l10n.encryptExportWarning),
          value: encryptExport,
          onChanged: onEncryptExportChanged,
        ),
        settingsDivider(context),
        _BackupActionTile(
          icon: Icons.save_alt,
          label: l10n.exportBackup,
          busy: exporting,
          onTap: onExportBackup,
        ),
        settingsDivider(context),
        _BackupActionTile(
          icon: Icons.file_open,
          label: l10n.importBackup,
          busy: importing,
          onTap: onImportBackup,
        ),
      ],
    );
  }
}

class _BackupActionTile extends StatelessWidget {
  const _BackupActionTile({
    required this.icon,
    required this.label,
    required this.busy,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.gapMd),
      leading: busy
          ? const SizedBox.square(
              dimension: 24,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : Icon(icon),
      title: Text(label),
      onTap: busy ? null : onTap,
    );
  }
}
