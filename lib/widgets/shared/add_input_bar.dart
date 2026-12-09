import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';

class AddInputBar extends StatefulWidget {
  const AddInputBar({
    required this.hintText,
    required this.onSubmit,
    this.maxLength = 500,
    this.focusNode,
    super.key,
  });

  final String hintText;

  /// Returns true when the text was accepted, so the field clears only then.
  final Future<bool> Function(String text) onSubmit;

  final int maxLength;
  final FocusNode? focusNode;

  @override
  State<AddInputBar> createState() => _AddInputBarState();
}

class _AddInputBarState extends State<AddInputBar> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit({bool clearFocus = false}) async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final submitted = await widget.onSubmit(text);
    if (!mounted || !submitted) return;
    _controller.clear();
    if (clearFocus) {
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.gapMd),
      decoration: BoxDecoration(
        color: theme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(13),
            offset: const Offset(0, -4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              key: const Key('addItemField'),
              controller: _controller,
              focusNode: widget.focusNode,
              maxLength: widget.maxLength,
              buildCounter:
                  (
                    context, {
                    required currentLength,
                    required isFocused,
                    required maxLength,
                  }) => null,
              decoration: InputDecoration(hintText: widget.hintText),
              onSubmitted: (_) => _handleSubmit(clearFocus: true),
            ),
          ),
          const SizedBox(width: AppSpacing.gapSm),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: IconButton(
              icon: const Icon(Icons.add),
              tooltip: widget.hintText,
              onPressed: _handleSubmit,
            ),
          ),
        ],
      ),
    );
  }
}
