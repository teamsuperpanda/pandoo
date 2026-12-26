// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:pandoo/dialog/due_date_sheet.dart';
import 'package:pandoo/dialog/notification_permission_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/services/notifications/notification_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

/// Opens the due-date sheet for [list], saves the pick and re-arms the
/// reminder window. A timed save asks for notification permission once.
Future<bool> editListDueDate(BuildContext context, ListModel list) async {
  final selection = await showDueDateSheet(
    context: context,
    dueDate: list.dueDate,
    hasDueTime: list.hasDueTime,
  );
  if (selection == null || !context.mounted) return false;
  final result = await StorageService().setListDueDate(
    list.name,
    selection.date,
    hasTime: selection.hasTime,
  );
  if (result is! StorageSuccess) {
    if (context.mounted) {
      showErrorSnackBar(context, message: context.l10n.storageErrorMessage);
    }
    return false;
  }
  await NotificationService().syncWindow();
  if (!context.mounted) return true;
  if (selection.hasTime &&
      selection.date != null &&
      !NotificationService().permissionDeclined) {
    await promptForNotificationPermission(context);
  }
  return true;
}
