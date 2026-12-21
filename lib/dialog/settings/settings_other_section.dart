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
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.notifications_outlined),
          title: Text(l10n.notificationPermissionTitle),
          onTap: onOpenNotifications,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.new_releases_outlined),
          title: Text(l10n.whatsNew),
          onTap: onOpenWhatsNew,
        ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.info_outline),
          title: Text(l10n.about),
          onTap: onOpenAbout,
        ),
      ],
    );
  }
}
