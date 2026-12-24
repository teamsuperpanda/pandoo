import 'package:flutter/material.dart';

const Duration _snackBarDuration = Duration(seconds: 5);

/// Builds the floating snackbar with one message.
///
/// Errors use a solid error background with onError text; [action] is used by
/// the undo flows, so every snackbar shares the same layout and timing.
SnackBar appSnackBar(
  BuildContext context, {
  required String message,
  SnackBarAction? action,
  Duration duration = _snackBarDuration,
  bool isError = false,
}) {
  final colorScheme = Theme.of(context).colorScheme;
  final onError = isError ? colorScheme.onError : null;
  return SnackBar(
    duration: duration,
    backgroundColor: isError ? colorScheme.error : null,
    content: Text(
      message,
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

/// Shows a floating snackbar with one message.
void showAppSnackBar(
  BuildContext context, {
  required String message,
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
