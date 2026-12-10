import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';

/// Prompts for the text of a new subtask and returns it trimmed, or null when
/// the user cancels.
class SubtaskDialog extends StatefulWidget {
  const SubtaskDialog({super.key});

  @override
  State<SubtaskDialog> createState() => _SubtaskDialogState();
}

class _SubtaskDialogState extends State<SubtaskDialog> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      Navigator.pop(context, _controller.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Semantics(header: true, child: Text(l10n.addSubtask)),
      content: Form(
        key: _formKey,
        child: TextFormField(
          key: const Key('subtaskField'),
          controller: _controller,
          autofocus: true,
          maxLength: TodoItem.maxTextLength,
          validator: (value) {
            final trimmed = value?.trim() ?? '';
            if (trimmed.isEmpty) return l10n.nameCannotBeEmpty;
            if (trimmed.length > TodoItem.maxTextLength) {
              return l10n.nameTooLong;
            }
            return null;
          },
          onEditingComplete: _submit,
          decoration: InputDecoration(hintText: l10n.addNewItem),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(onPressed: _submit, child: Text(l10n.quickAddSave)),
      ],
      actionsPadding: const EdgeInsets.all(16),
    );
  }
}
