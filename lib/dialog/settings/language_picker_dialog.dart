import 'package:flutter/material.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/l10n/language_options.dart';

/// Searchable picker for the app language. Pops the chosen tag, or null when
/// dismissed.
class LanguagePickerDialog extends StatefulWidget {
  const LanguagePickerDialog({
    super.key,
    required this.options,
    required this.value,
  });

  final List<LanguageOption> options;

  /// Currently selected tag, matching one of [options].
  final String value;

  @override
  State<LanguagePickerDialog> createState() => _LanguagePickerDialogState();
}

class _LanguagePickerDialogState extends State<LanguagePickerDialog> {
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
    return AlertDialog(
      title: _searchField(l10n, localizations),
      content: _results(l10n, options),
    );
  }

  Widget _searchField(
    AppLocalizations l10n,
    MaterialLocalizations localizations,
  ) {
    return Semantics(
      label: l10n.language,
      child: TextField(
        key: const Key('languageSearch'),
        controller: _controller,
        onChanged: _onQueryChanged,
        autofocus: true,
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
    );
  }

  Widget _results(AppLocalizations l10n, List<LanguageOption> options) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * 0.9,
      height: MediaQuery.sizeOf(context).height * 0.5,
      child: options.isEmpty
          ? Center(child: Text(l10n.noResultsTitle))
          : RadioGroup<String>(
              groupValue: widget.value,
              onChanged: (tag) {
                if (tag != null) Navigator.pop(context, tag);
              },
              child: ListView.builder(
                itemCount: options.length,
                itemBuilder: (context, index) {
                  final option = options[index];
                  return RadioListTile<String>(
                    key: Key('languageOption-${option.tag}'),
                    contentPadding: EdgeInsets.zero,
                    value: option.tag,
                    title: Text(option.displayName),
                  );
                },
              ),
            ),
    );
  }
}
