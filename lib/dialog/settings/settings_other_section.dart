import 'package:flutter/material.dart';
import 'package:pandoo/core/action_icons.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Everything else: the switch options, What's new and About.
class SettingsOtherSection extends StatelessWidget {
  const SettingsOtherSection({
    super.key,
    required this.fabAnimation,
    required this.onFabAnimationChanged,
    required this.hapticsEnabled,
    required this.onHapticsChanged,
    required this.onOpenNotifications,
    required this.onOpenWhatsNew,
    required this.onOpenAbout,
  });

  final bool fabAnimation;
  final ValueChanged<bool> onFabAnimationChanged;
  final bool hapticsEnabled;
  final ValueChanged<bool> onHapticsChanged;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenWhatsNew;
  final VoidCallback onOpenAbout;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _switchSection(
          context,
          label: l10n.animateAddButton,
          value: fabAnimation,
          onChanged: onFabAnimationChanged,
        ),
        _switchSection(
          context,
          label: l10n.hapticFeedback,
          value: hapticsEnabled,
          onChanged: onHapticsChanged,
        ),
        _aboutSection(context),
      ],
    );
  }

  Widget _switchSection(
    BuildContext context, {
    required String label,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SettingsSection(
      title: label,
      children: [
        Semantics(
          button: true,
          label: label,
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.gapMd,
            ),
            title: Text(label),
            value: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _aboutSection(BuildContext context) {
    final l10n = context.l10n;
    return SettingsSection(
      title: l10n.appTitle,
      children: [
        _SectionLinkTile(
          icon: ActionIcons.notifications,
          label: l10n.notificationPermissionTitle,
          onTap: onOpenNotifications,
        ),
        settingsDivider(context),
        _SectionLinkTile(
          icon: Icons.new_releases_outlined,
          label: l10n.whatsNew,
          onTap: onOpenWhatsNew,
        ),
        settingsDivider(context),
        _SectionLinkTile(
          icon: Icons.info_outline,
          label: l10n.about,
          onTap: onOpenAbout,
        ),
      ],
    );
  }
}

class _SectionLinkTile extends StatelessWidget {
  const _SectionLinkTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.gapMd),
      leading: Icon(icon),
      title: Text(label),
      onTap: onTap,
    );
  }
}
