import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Theme section: the accent seed colour picker.
class SettingsThemeSection extends StatelessWidget {
  const SettingsThemeSection({
    super.key,
    required this.accent,
    required this.onAccentChanged,
  });

  final AppAccent accent;
  final ValueChanged<AppAccent> onAccentChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(l10n.theme),
        const SizedBox(height: 8),
        Semantics(
          child: DropdownButtonFormField<AppAccent>(
            key: ValueKey('accent-${accent.name}'),
            initialValue: accent,
            isExpanded: true,
            decoration: settingsFieldDecoration,
            items: [
              for (final option in AppAccent.values)
                DropdownMenuItem(
                  value: option,
                  child: _AccentItem(
                    accent: option,
                    label: _labelFor(l10n, option),
                  ),
                ),
            ],
            onChanged: (selected) {
              if (selected != null) onAccentChanged(selected);
            },
          ),
        ),
      ],
    );
  }
}

String _labelFor(AppLocalizations l10n, AppAccent accent) {
  return switch (accent) {
    AppAccent.green => l10n.accentGreen,
    AppAccent.blue => l10n.accentBlue,
    AppAccent.purple => l10n.accentPurple,
    AppAccent.orange => l10n.accentOrange,
  };
}

class _AccentItem extends StatelessWidget {
  const _AccentItem({required this.accent, required this.label});

  final AppAccent accent;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 16,
          height: 16,
          decoration: BoxDecoration(color: accent.seed, shape: BoxShape.circle),
        ),
        const SizedBox(width: 8),
        Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}
