import 'package:flutter/material.dart';
import 'package:pandoo/dialog/settings/settings_section.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';

/// Language picker: the current choice, a search field and a filterable list.
///
/// The list is searchable because the app ships over sixty locales, which is
/// unusable as a single dropdown.
class SettingsLanguageSection extends StatefulWidget {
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
  State<SettingsLanguageSection> createState() =>
      _SettingsLanguageSectionState();
}

class _SettingsLanguageSectionState extends State<SettingsLanguageSection> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) => setState(() => _query = value);

  /// Matches the endonym, the English name and the tag, ignoring case and
  /// accents so `Espanol` finds `Español` and `German` finds `Deutsch`.
  bool _matches(LanguageOption option, String query) {
    for (final candidate in [
      option.displayName,
      option.englishName ?? '',
      option.tag,
    ]) {
      if (foldLanguageName(candidate).contains(query)) return true;
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localizations = MaterialLocalizations.of(context);
    final query = foldLanguageName(_query.trim());
    final options = [
      for (final option in widget.options)
        if (query.isEmpty || _matches(option, query)) option,
    ];
    var current = widget.value;
    for (final option in widget.options) {
      if (option.tag == widget.value) current = option.displayName;
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SettingsSectionHeader(l10n.language),
        Text(current, key: const Key('currentLanguageName')),
        const SizedBox(height: 8),
        TextField(
          key: const Key('languageSearch'),
          controller: _controller,
          onChanged: _onQueryChanged,
          decoration: InputDecoration(
            isDense: true,
            prefixIcon: const Icon(Icons.search),
            hintText: localizations.searchFieldLabel,
            border: const OutlineInputBorder(),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: localizations.clearButtonTooltip,
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _controller.clear();
                      _onQueryChanged('');
                    },
                  ),
          ),
        ),
        if (options.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Text(l10n.noResultsTitle),
          )
        else
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 240),
            child: RadioGroup<String>(
              groupValue: widget.value,
              onChanged: (tag) {
                if (tag != null) widget.onChanged(tag);
              },
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return RadioListTile<String>(
                    contentPadding: EdgeInsets.zero,
                    value: option.tag,
                    title: Text(option.displayName),
                  );
                },
              ),
            ),
          ),
      ],
    );
  }
}
