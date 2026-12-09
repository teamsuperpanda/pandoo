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
        Row(
          children: [
            SettingsSectionHeader(l10n.theme),
            const Spacer(),
            for (final option in AppAccent.values)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: _AccentSwatch(
                  accent: option,
                  label: _labelFor(l10n, option),
                  selected: option == accent,
                  onTap: () => onAccentChanged(option),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Semantics(
          child: DropdownButtonFormField<ThemeMode>(
            key: ValueKey('theme-$value'),
            initialValue: value,
            isExpanded: true,
            decoration: settingsFieldDecoration,
            items: [
              DropdownMenuItem(
                value: ThemeMode.system,
                child: Text(l10n.system),
              ),
              DropdownMenuItem(value: ThemeMode.light, child: Text(l10n.light)),
              DropdownMenuItem(value: ThemeMode.dark, child: Text(l10n.dark)),
            ],
            onChanged: (selected) {
              if (selected != null) onChanged(selected);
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

class _AccentSwatch extends StatelessWidget {
  const _AccentSwatch({
    required this.accent,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final AppAccent accent;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final onSeed =
        ThemeData.estimateBrightnessForColor(accent.seed) == Brightness.dark
        ? Colors.white
        : Colors.black;
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Tooltip(
        message: label,
        excludeFromSemantics: true,
        child: InkWell(
          key: ValueKey('accent-${accent.name}'),
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: accent.seed,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected
                    ? Theme.of(context).colorScheme.onSurface
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: selected ? Icon(Icons.check, color: onSeed, size: 18) : null,
          ),
        ),
      ),
    );
  }
}
