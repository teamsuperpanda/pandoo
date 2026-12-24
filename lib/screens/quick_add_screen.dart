import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:pandoo/core/action_icons.dart';
import 'package:pandoo/core/quick_add_parser.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

/// Previews a line of text as an item before it is saved.
///
/// The line is read by [parseQuickAdd] with no network call. The preview shows
/// the title with the date phrase removed and the due date it found; a line
/// with no recognised date keeps its raw text as the title and no due date.
class QuickAddScreen extends StatefulWidget {
  const QuickAddScreen({this.initialText = '', this.now, super.key});

  final String initialText;

  /// Test clock; defaults to the current local time.
  final DateTime? now;

  @override
  State<QuickAddScreen> createState() => _QuickAddScreenState();
}

class _QuickAddScreenState extends State<QuickAddScreen> {
  static final _dateFormats = <String, DateFormat>{};

  late final TextEditingController _controller;
  late final DateTime _now;
  late List<ListModel> _lists;
  String? _selectedList;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _now = widget.now ?? DateTime.now();
    _controller = TextEditingController(text: _clamped(widget.initialText));
    _lists = StorageService().getAllLists();
    // The first list, so a shared line has a home.
    _selectedList = _lists.isEmpty ? null : _lists.first.name;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// A shared line can be longer than an item may be, so it is cut before the
  /// field sees it and the save is refused for length.
  String _clamped(String text) => text.length > TodoItem.maxTextLength
      ? text.substring(0, TodoItem.maxTextLength)
      : text;

  QuickAddResult get _result => parseQuickAdd(_controller.text, now: _now);

  Future<void> _save() async {
    final list = _selectedList;
    if (list == null || _saving) return;
    final result = _result;
    if (result.title.trim().isEmpty) return;
    setState(() => _saving = true);
    final saved = await StorageService().addItemToList(
      list,
      result.title,
      dueDate: result.dueDate,
      hasDueTime: result.hasDueTime,
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (saved is! StorageSuccess) {
      final l10n = context.l10n;
      showErrorSnackBar(
        context,
        title: l10n.storageErrorTitle,
        message: l10n.storageErrorMessage,
      );
      return;
    }
    Navigator.of(context).pop(true);
  }

  String _formatDue(BuildContext context, QuickAddResult result) {
    final due = result.dueDate;
    if (due == null) return context.l10n.quickAddNoDate;
    final local = due.toLocal();
    final locale = Localizations.localeOf(context).toString();
    final date = _dateFormats
        .putIfAbsent(locale, () => DateFormat.yMMMd(locale))
        .format(local);
    if (!result.hasDueTime) return date;
    final time = MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(TimeOfDay.fromDateTime(local));
    return '$date $time';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = _result;
    final titleLength = result.title.trim().length;
    final canSave =
        _selectedList != null &&
        titleLength > 0 &&
        titleLength <= TodoItem.maxTextLength;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.quickAddTitle)),
      body: SafeArea(
        child: ContentWidth(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              TextField(
                key: const Key('quickAddField'),
                controller: _controller,
                autofocus: true,
                minLines: 1,
                maxLines: 4,
                maxLength: TodoItem.maxTextLength,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(
                  hintText: l10n.quickAddHint,
                  border: const OutlineInputBorder(),
                ),
                onChanged: (_) => setState(() {}),
                onSubmitted: (_) {
                  if (canSave) unawaited(_save());
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(ActionIcons.date),
                  title: Text(
                    result.title.trim().isEmpty ? '-' : result.title,
                    key: const Key('quickAddPreviewTitle'),
                  ),
                  subtitle: Text(
                    _formatDue(context, result),
                    key: const Key('quickAddPreviewDue'),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              if (_lists.isEmpty)
                Text(l10n.emptyHomeBody)
              else
                DropdownButtonFormField<String>(
                  key: const Key('quickAddListPicker'),
                  initialValue: _selectedList,
                  decoration: InputDecoration(
                    labelText: l10n.quickAddList,
                    border: const OutlineInputBorder(),
                  ),
                  items: [
                    for (final list in _lists)
                      DropdownMenuItem(
                        value: list.name,
                        child: Text(list.name),
                      ),
                  ],
                  onChanged: (name) => setState(() => _selectedList = name),
                ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            key: const Key('quickAddSave'),
            onPressed: canSave ? _save : null,
            child: Text(l10n.quickAddSave),
          ),
        ),
      ),
    );
  }
}
