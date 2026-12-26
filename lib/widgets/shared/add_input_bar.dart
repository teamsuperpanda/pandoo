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
  final FocusNode _ownFocusNode = FocusNode();

  FocusNode get _focusNode => widget.focusNode ?? _ownFocusNode;

  @override
  void dispose() {
    _controller.dispose();
    _ownFocusNode.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    final submitted = await widget.onSubmit(text);
    if (!mounted || !submitted) return;
    _controller.clear();
    // Keep the keyboard up so the next item can be typed straight away.
    _focusNode.requestFocus();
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
              focusNode: _focusNode,
              maxLength: widget.maxLength,
              buildCounter:
                  (
                    context, {
                    required currentLength,
                    required isFocused,
                    required maxLength,
                  }) => null,
              decoration: InputDecoration(hintText: widget.hintText),
              // Keep the field focused on the keyboard's done action so the
              // next item can be typed straight away.
              onEditingComplete: () => _focusNode.requestFocus(),
              onSubmitted: (_) => _handleSubmit(),
            ),
          ),
          const SizedBox(width: AppSpacing.gapSm),
          Container(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: IconButton(
              icon: Icon(Icons.add, color: theme.colorScheme.onPrimary),
              tooltip: widget.hintText,
              onPressed: _handleSubmit,
            ),
          ),
        ],
      ),
    );
  }
}
