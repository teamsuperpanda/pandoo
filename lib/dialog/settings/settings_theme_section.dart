import 'package:flutter/material.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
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
    return SettingsSection(
      title: l10n.theme,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.gapLg,
            vertical: AppSpacing.gapMd,
          ),
          child: Center(
            child: Wrap(
              spacing: AppSpacing.gapXs,
              runSpacing: AppSpacing.gapXs,
              children: [
                for (final option in AppAccent.values)
                  _AccentSwatch(
                    key: ValueKey('accent-${option.name}'),
                    accent: option,
                    label: _labelFor(l10n, option),
                    selected: option == accent,
                    onTap: () => onAccentChanged(option),
                  ),
              ],
            ),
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
    super.key,
  });

  final AppAccent accent;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: selected ? 42 : 36,
              height: selected ? 42 : 36,
              decoration: BoxDecoration(
                color: accent.seed,
                shape: BoxShape.circle,
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: accent.seed.withValues(alpha: 0.4),
                          blurRadius: 8,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
                border: selected
                    ? Border.all(color: theme.colorScheme.onSurface, width: 2.5)
                    : null,
              ),
              child: selected
                  ? Icon(
                      Icons.check,
                      size: 20,
                      color: listBadgeForeground(
                        context,
                        accent.seed.toARGB32(),
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }
}
