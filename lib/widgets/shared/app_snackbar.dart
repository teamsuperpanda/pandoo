import 'package:flutter/material.dart';

/// Builds the floating snackbar with a bold title and a message.
///
/// [action] is used by the undo flows; keeping it here means every snackbar
/// shares the same layout and timing.
SnackBar appSnackBar(
  BuildContext context, {
  required String title,
  required String message,
  SnackBarAction? action,
  Duration duration = const Duration(seconds: 4),
  bool isError = false,
}) {
  final theme = Theme.of(context);
  return SnackBar(
    duration: duration,
    action: action,
    content: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: isError ? theme.colorScheme.error : null,
          ),
        ),
        const SizedBox(height: 2),
        Text(message),
      ],
    ),
  );
}

/// Shows a floating snackbar with a bold title and a message.
void showAppSnackBar(
  BuildContext context, {
  required String title,
  required String message,
  SnackBarAction? action,
  Duration duration = const Duration(seconds: 4),
  bool isError = false,
}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      appSnackBar(
        context,
        title: title,
        message: message,
        action: action,
        duration: duration,
        isError: isError,
      ),
    );
}

void showErrorSnackBar(
  BuildContext context, {
  required String title,
  required String message,
  SnackBarAction? action,
}) {
  showAppSnackBar(
    context,
    title: title,
    message: message,
    action: action,
    isError: true,
  );
}
