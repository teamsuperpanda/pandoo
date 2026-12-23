import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/storage_usage.dart';

/// Backup controls: storage usage, encryption toggle plus export and import.
class SettingsBackupSection extends StatelessWidget {
  const SettingsBackupSection({
    super.key,
    required this.encryptExport,
    required this.onEncryptExportChanged,
    required this.exporting,
    required this.importing,
    required this.onExportBackup,
    required this.onImportBackup,
    this.storageBytes,
    this.statusTitle,
    this.statusMessage,
    this.statusIsError = false,
  });

  final bool encryptExport;
  final ValueChanged<bool> onEncryptExportChanged;

  /// While true the export runs: the tile is disabled and shows a spinner.
  final bool exporting;

  /// While true the import runs: the tile is disabled and shows a spinner.
  final bool importing;

  final VoidCallback onExportBackup;
  final VoidCallback onImportBackup;

  /// Total bytes of the stored boxes, or null while the read is unavailable.
  final int? storageBytes;

  /// Outcome of the last export or import, shown inside the section.
  final String? statusTitle;
  final String? statusMessage;
  final bool statusIsError;

  @override
  Widget build(BuildContext context) {
    final busy = exporting || importing;
    return SettingsSection(
      title: context.l10n.backup,
      children: [
        _StorageTile(bytes: storageBytes),
        settingsDivider(context),
        _EncryptTile(
          value: encryptExport,
          busy: busy,
          onChanged: onEncryptExportChanged,
        ),
        settingsDivider(context),
        _ActionTile(
          icon: Icons.archive_outlined,
          label: context.l10n.exportBackup,
          busy: exporting,
          onTap: onExportBackup,
        ),
        settingsDivider(context),
        _ActionTile(
          icon: Icons.unarchive_outlined,
          label: context.l10n.importBackup,
          busy: importing,
          onTap: onImportBackup,
        ),
        _BusyProgress(busy: busy),
        _BackupStatus(
          title: statusTitle,
          message: statusMessage,
          isError: statusIsError,
        ),
      ],
    );
  }
}

class _BusyProgress extends StatelessWidget {
  const _BusyProgress({required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    if (!busy) return const SizedBox.shrink();
    return const Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.gapMd,
        vertical: AppSpacing.gapSm,
      ),
      child: LinearProgressIndicator(),
    );
  }
}

class _StorageTile extends StatelessWidget {
  const _StorageTile({required this.bytes});

  final int? bytes;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bytes = this.bytes;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.gapMd),
      leading: Icon(
        Icons.storage_outlined,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: Text(l10n.storageUsed),
      subtitle: bytes == null ? null : Text(formatStorageBytes(bytes)),
    );
  }
}

class _EncryptTile extends StatelessWidget {
  const _EncryptTile({
    required this.value,
    required this.busy,
    required this.onChanged,
  });

  final bool value;
  final bool busy;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.gapMd),
      secondary: Icon(
        Icons.lock_outline,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: Text(l10n.encryptExport),
      subtitle: Text(l10n.encryptExportWarning),
      value: value,
      onChanged: busy ? null : onChanged,
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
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
      leading: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(label),
      trailing: busy ? const _TileSpinner() : const Icon(Icons.chevron_right),
      onTap: busy ? null : onTap,
    );
  }
}

class _BackupStatus extends StatelessWidget {
  const _BackupStatus({
    required this.title,
    required this.message,
    required this.isError,
  });

  final String? title;
  final String? message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    if (title == null && message == null) return const SizedBox.shrink();
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.gapMd,
        AppSpacing.gapSm,
        AppSpacing.gapMd,
        AppSpacing.gapMd,
      ),
      child: Semantics(
        liveRegion: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              isError ? Icons.error_outline : Icons.check_circle_outline,
              size: 18,
              color: isError ? colorScheme.error : colorScheme.primary,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatusText(
                title: title,
                message: message,
                isError: isError,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusText extends StatelessWidget {
  const _StatusText({
    required this.title,
    required this.message,
    required this.isError,
  });

  final String? title;
  final String? message;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final messageStyle = theme.textTheme.bodySmall?.copyWith(
      color: isError
          ? theme.colorScheme.error
          : theme.colorScheme.onSurfaceVariant,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title case final title?)
          Text(title, style: theme.textTheme.bodyMedium),
        if (message case final message?) Text(message, style: messageStyle),
      ],
    );
  }
}

class _TileSpinner extends StatelessWidget {
  const _TileSpinner();

  @override
  Widget build(BuildContext context) {
    return const SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(strokeWidth: 2),
    );
  }
}
