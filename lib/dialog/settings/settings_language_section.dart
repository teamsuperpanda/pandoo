import 'package:flutter/material.dart';
import 'package:pandoo/dialog/settings/language_picker_dialog.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';

/// Language row: shows the current choice and opens the searchable picker.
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

  Future<void> _pick(BuildContext context) async {
    final selected = await showDialog<String>(
      context: context,
      builder: (context) =>
          LanguagePickerDialog(options: options, value: value),
    );
    if (selected != null) onChanged(selected);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    var current = value;
    for (final option in options) {
      if (option.tag == value) current = option.displayName;
    }
    return SettingsSection(
      title: l10n.language,
      children: [
        ListTile(
          leading: Icon(
            Icons.language,
            color: Theme.of(context).colorScheme.primary,
          ),
          title: Text(
            current,
            key: const Key('currentLanguageName'),
            overflow: TextOverflow.ellipsis,
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _pick(context),
        ),
      ],
    );
  }
}
