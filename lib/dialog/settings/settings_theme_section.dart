import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Theme picker: system, light or dark, plus the accent seed color.
class SettingsThemeSection extends StatelessWidget {
  const SettingsThemeSection({
    super.key,
    required this.value,
    required this.onChanged,
    required this.accent,
    required this.onAccentChanged,
  });

  final ThemeMode value;
  final ValueChanged<ThemeMode> onChanged;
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
        Row(
          children: [
            Expanded(
              child: Semantics(
                child: DropdownButtonFormField<ThemeMode>(
                  key: ValueKey('theme-$value'),
                  initialValue: value,
                  isExpanded: true,
                  decoration: settingsFieldDecoration,
                  items: [
                    DropdownMenuItem(
                      value: ThemeMode.system,
                      child: Text(l10n.system, overflow: TextOverflow.ellipsis),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.light,
                      child: Text(l10n.light, overflow: TextOverflow.ellipsis),
                    ),
                    DropdownMenuItem(
                      value: ThemeMode.dark,
                      child: Text(l10n.dark, overflow: TextOverflow.ellipsis),
                    ),
                  ],
                  onChanged: (selected) {
                    if (selected != null) onChanged(selected);
                  },
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Semantics(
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
            ),
          ],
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
