import 'package:flutter/material.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';

/// Language picker built from the options the caller passed in.
class SettingsLanguageSection extends StatelessWidget {
  const SettingsLanguageSection({
    super.key,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final List<LanguageOption> options;

  /// Currently selected tag, matching one of [options].
  final String value;

  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(context.l10n.language),
        const SizedBox(height: 8),
        Semantics(
          child: DropdownButtonFormField<String>(
            key: ValueKey('language-$value'),
            initialValue: value,
            isExpanded: true,
            decoration: settingsFieldDecoration,
            items: [
              for (final option in options)
                DropdownMenuItem<String>(
                  value: option.tag,
                  child: Text(option.displayName),
                ),
            ],
            onChanged: (tag) {
              if (tag != null) onChanged(tag);
            },
          ),
        ),
      ],
    );
  }
}
