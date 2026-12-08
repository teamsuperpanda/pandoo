import 'package:flutter/material.dart';
import 'package:pandoo/l10n/l10n.dart';

/// Asks for the backup passphrase, with a confirmation field when encrypting.
class PassphraseDialog extends StatefulWidget {
  const PassphraseDialog({super.key, required this.encrypting});

  final bool encrypting;

  @override
  State<PassphraseDialog> createState() => _PassphraseDialogState();
}

class _PassphraseDialogState extends State<PassphraseDialog> {
  final _controller = TextEditingController();
  final _confirmController = TextEditingController();
  bool _mismatch = false;

  @override
  void dispose() {
    _controller.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  void _submit() {
    final passphrase = _controller.text;
    if (passphrase.trim().isEmpty) return;
    if (widget.encrypting && passphrase != _confirmController.text) {
      setState(() => _mismatch = true);
      return;
    }
    Navigator.pop(context, passphrase);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.encrypting ? l10n.encryptExport : l10n.importBackup),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: _controller,
            autofocus: true,
            obscureText: true,
            decoration: InputDecoration(labelText: l10n.passphrase),
            onSubmitted: widget.encrypting ? null : (_) => _submit(),
          ),
          if (widget.encrypting) ...[
            const SizedBox(height: 8),
            TextField(
              controller: _confirmController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: l10n.confirmPassphrase,
                errorText: _mismatch ? l10n.passphraseMismatch : null,
              ),
              onSubmitted: (_) => _submit(),
            ),
          ],
          const SizedBox(height: 12),
          Text(l10n.encryptExportWarning),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(
            widget.encrypting ? l10n.exportBackup : l10n.importBackup,
          ),
        ),
      ],
    );
  }
}
