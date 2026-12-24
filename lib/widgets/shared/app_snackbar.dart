import 'package:flutter/material.dart';

const Duration _snackBarDuration = Duration(seconds: 5);

/// Builds the floating snackbar with one message, or a custom [content] row.
///
/// Errors use a solid error background with onError text; [action] is used by
/// the undo flows, so every snackbar shares the same layout and timing.
SnackBar appSnackBar(
  BuildContext context, {
  String? message,
  Widget? content,
  SnackBarAction? action,
  Duration duration = _snackBarDuration,
  bool isError = false,
}) {
  assert(
    (message == null) != (content == null),
    'Provide either a message or custom content',
  );
  final colorScheme = Theme.of(context).colorScheme;
  final onError = isError ? colorScheme.onError : null;
  return SnackBar(
    duration: duration,
    backgroundColor: isError ? colorScheme.error : null,
    content:
        content ??
        Text(
          message ?? '',
          style: onError == null ? null : TextStyle(color: onError),
        ),
    action: action == null
        ? null
        : SnackBarAction(
            label: action.label,
            onPressed: action.onPressed,
            textColor: onError ?? action.textColor,
            disabledTextColor: action.disabledTextColor,
            backgroundColor: action.backgroundColor,
            disabledBackgroundColor: action.disabledBackgroundColor,
          ),
  );
}

/// Shows a floating snackbar with one message, or a custom [content] row.
void showAppSnackBar(
  BuildContext context, {
  String? message,
  Widget? content,
  SnackBarAction? action,
  Duration duration = _snackBarDuration,
  bool isError = false,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      appSnackBar(
        context,
        message: message,
        content: content,
        action: action,
        duration: duration,
        isError: isError,
      ),
    );
}

void showErrorSnackBar(
  BuildContext context, {
  required String message,
  SnackBarAction? action,
}) {
  showAppSnackBar(context, message: message, action: action, isError: true);
}
