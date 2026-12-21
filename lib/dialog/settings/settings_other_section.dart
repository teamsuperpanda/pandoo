import 'package:flutter/material.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Everything else: the add button animation, What's new and About.
class SettingsOtherSection extends StatelessWidget {
  const SettingsOtherSection({
    super.key,
    required this.fabAnimation,
    required this.onFabAnimationChanged,
    required this.onOpenNotifications,
    required this.onOpenWhatsNew,
    required this.onOpenAbout,
  });

  final bool fabAnimation;
  final ValueChanged<bool> onFabAnimationChanged;
  final VoidCallback onOpenNotifications;
  final VoidCallback onOpenWhatsNew;
  final VoidCallback onOpenAbout;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(l10n.animateAddButton),
        Semantics(
          button: true,
          label: l10n.animateAddButton,
          child: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.animateAddButton),
            value: fabAnimation,
            onChanged: onFabAnimationChanged,
          ),
        ),
        _SectionLinkTile(
          icon: Icons.notifications_outlined,
          label: l10n.notificationPermissionTitle,
          onTap: onOpenNotifications,
        ),
        _SectionLinkTile(
          icon: Icons.new_releases_outlined,
          label: l10n.whatsNew,
          onTap: onOpenWhatsNew,
        ),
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
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      onTap: onTap,
    );
  }
}
