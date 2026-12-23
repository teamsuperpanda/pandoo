import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Which list the home-screen widget mirrors: Today or one list.
class SettingsWidgetSection extends StatelessWidget {
  const SettingsWidgetSection({
    super.key,
    required this.listNames,
    required this.value,
    required this.onChanged,
  });

  final List<String> listNames;

  /// The chosen list, or null for Today.
  final String? value;

  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsSection(
      title: l10n.widgetSectionTitle,
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.gapMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [_picker(l10n), _hint(context, l10n)],
          ),
        ),
      ],
    );
  }

  Widget _picker(AppLocalizations l10n) {
    // An empty value means Today; a dropdown cannot select a null entry.
    const today = '';
    return DropdownButtonFormField<String>(
      initialValue: value ?? today,
      isExpanded: true,
      decoration: settingsFieldDecoration.copyWith(
        labelText: l10n.widgetSourceLabel,
      ),
      items: [
        DropdownMenuItem(value: today, child: Text(l10n.todayTab)),
        for (final name in listNames)
          DropdownMenuItem(value: name, child: Text(name)),
      ],
      onChanged: (selected) =>
          onChanged(selected == null || selected == today ? null : selected),
    );
  }

  Widget _hint(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.gapXs),
      child: Text(
        l10n.widgetSourceHint,
        style: Theme.of(context).textTheme.bodySmall,
      ),
    );
  }
}
