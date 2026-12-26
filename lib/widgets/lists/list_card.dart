import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:pandoo/core/action_icons.dart';
import 'package:pandoo/core/list_style.dart';
import 'package:pandoo/dialog/delete_list_dialog.dart';
import 'package:pandoo/dialog/list_name_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/haptics.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/due_date_text.dart';
import 'package:pandoo/widgets/shared/hero_title.dart';
import 'package:pandoo/widgets/shared/popup_menu_label.dart';

/// Space the progress bar keeps beside the completed count on a card.
const double _minBarWidth = 56;

class ListCard extends StatelessWidget {
  const ListCard({
    required this.title,
    required this.itemCount,
    required this.onTap,
    required this.onDelete,
    required this.onRename,
    required this.pinned,
    this.completedCount = 0,
    this.archivedCount = 0,
    this.heroTag,
    this.color,
    this.dueDate,
    this.hasDueTime = false,
    this.onCustomize,
    this.onDueDate,
    this.onMoveUp,
    this.onMoveDown,
    super.key,
  });

  final String title;
  final int itemCount;
  final int completedCount;

  /// Archived items, shown in place of progress when no active items remain.
  final int archivedCount;

  /// Must stay unique on the home screen, which list names are not. Use the
  /// list id. Null leaves the title without a hero.
  final Object? heroTag;

  final VoidCallback onTap;
  final VoidCallback onDelete;
  final void Function(String) onRename;

  /// The list's stored ARGB colour, or null for the default card.
  final int? color;

  /// The list's due date and whether it carries a time of day.
  final DateTime? dueDate;
  final bool hasDueTime;

  /// Opens the colour picker. Null leaves the menu entry out.
  final VoidCallback? onCustomize;

  /// Opens the list's due-date sheet. Null leaves the menu entry out.
  final VoidCallback? onDueDate;
  final bool pinned;

  /// Reorders this list one slot up or down in the unpinned block. Null when
  /// the list cannot move that way, so the handle never announces a dead action.
  final VoidCallback? onMoveUp;
  final VoidCallback? onMoveDown;

  Future<bool> _confirmDelete(BuildContext context) async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => DeleteListDialog(listTitle: title),
        ) ??
        false;
  }

  Future<String?> _showRenameDialog(BuildContext context) {
    return showDialog<String>(
      context: context,
      builder: (context) => ListNameDialog(
        title: context.l10n.renameList,
        buttonLabel: context.l10n.rename,
        initialValue: title,
      ),
    );
  }

  void _startRename(BuildContext context) {
    unawaited(
      _showRenameDialog(context).then((newName) {
        if (newName != null && newName != title) {
          onRename(newName);
        }
      }),
    );
  }

  /// The progress label and bar. The count scales with the text size, so it is
  /// capped to leave the bar a minimum width and shrunk rather than overflowing
  /// the card at 200 percent.
  Widget _buildProgress(ThemeData theme, String progressLabel) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final badgeMaxWidth = constraints.maxWidth - _minBarWidth;
        return Row(
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: badgeMaxWidth < 0 ? 0 : badgeMaxWidth,
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: AlignmentDirectional.centerStart,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    progressLabel,
                    style: TextStyle(
                      color: theme.colorScheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: LinearProgressIndicator(
                value: itemCount == 0 ? 0.0 : completedCount / itemCount,
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
                color: theme.colorScheme.primary,
                backgroundColor: theme.colorScheme.outlineVariant,
              ),
            ),
          ],
        );
      },
    );
  }

  String _semanticsLabel(BuildContext context, String progressLabel) {
    final base = '$title. $progressLabel';
    final due = dueDate;
    if (due == null) return base;
    final label = formatDueDate(context, due, hasTime: hasDueTime);
    return '$base, ${context.l10n.dueDate} $label';
  }

  Map<CustomSemanticsAction, VoidCallback>? _reorderActions(
    BuildContext context,
  ) {
    final localizations = WidgetsLocalizations.of(context);
    final actions = <CustomSemanticsAction, VoidCallback>{
      CustomSemanticsAction(label: localizations.reorderItemUp): ?onMoveUp,
      CustomSemanticsAction(label: localizations.reorderItemDown): ?onMoveDown,
    };
    return actions.isEmpty ? null : actions;
  }

  Widget? _buildDueLabel(BuildContext context, ThemeData theme) {
    final due = dueDate;
    if (due == null) return null;
    return DueDateDayBuilder(
      dueDate: due,
      hasTime: hasDueTime,
      builder: (context, now) => _buildDueLabelFor(context, theme, due, now),
    );
  }

  Widget _buildDueLabelFor(
    BuildContext context,
    ThemeData theme,
    DateTime due,
    DateTime now,
  ) {
    final label = formatDueDate(context, due, hasTime: hasDueTime);
    final color = dueDateColor(
      theme.colorScheme,
      due,
      hasTime: hasDueTime,
      now: now,
    );
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: ExcludeSemantics(
        child: Row(
          children: [
            Icon(ActionIcons.date, size: 14, color: color),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                key: Key('listDueDate-$title'),
                style: theme.textTheme.bodySmall?.copyWith(color: color),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// The theme the card's own content reads: a chosen colour becomes a solid
  /// fill, so text, icons, the progress pill and the due label switch to the
  /// black or white foreground that stays readable on it.
  ThemeData _cardTheme(BuildContext context, ThemeData theme, Color cardColor) {
    if (color == null) return theme;
    final foreground = listBadgeForeground(context, color);
    return theme.copyWith(
      colorScheme: theme.colorScheme.copyWith(
        primary: foreground,
        onPrimary: cardColor,
        onSurface: foreground,
        onSurfaceVariant: foreground.withValues(alpha: 0.72),
        error: foreground,
        outlineVariant: foreground.withValues(alpha: 0.25),
      ),
      textTheme: theme.textTheme.apply(
        bodyColor: foreground,
        displayColor: foreground,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cardColor = listCardColor(context, color);
    final cardTheme = _cardTheme(context, theme, cardColor);
    final progressLabel = itemCount == 0
        ? context.l10n.itemsCount(archivedCount)
        : context.l10n.listProgress(completedCount, itemCount);
    final semanticsLabel = _semanticsLabel(context, progressLabel);
    final reorderActions = _reorderActions(context);
    final dueLabel = _buildDueLabel(context, cardTheme);

    return Dismissible(
      key: ValueKey(title),

      confirmDismiss: (direction) async {
        if (direction == DismissDirection.endToStart) {
          return await _confirmDelete(context);
        }
        final result = await StorageService().togglePin(title);
        if (result is StorageFailure) {
          if (context.mounted) {
            showErrorSnackBar(
              context,
              message: context.l10n.storageErrorMessage,
            );
          }
          return false;
        }
        lightHaptic();
        return false;
      },
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: AlignmentDirectional.centerStart,
        padding: const EdgeInsetsDirectional.only(start: 24),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary.withAlpha(26),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(
          pinned ? Icons.push_pin_outlined : Icons.push_pin,
          color: theme.colorScheme.primary,
        ),
      ),
      secondaryBackground: Container(
        alignment: AlignmentDirectional.centerEnd,
        padding: const EdgeInsetsDirectional.only(end: 24),
        decoration: BoxDecoration(
          color: theme.colorScheme.error.withAlpha(26),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.delete, color: theme.colorScheme.error),
      ),
      child: Card(
        color: cardColor,
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Semantics(
          container: true,
          header: true,
          label: semanticsLabel,
          customSemanticsActions: reorderActions,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (pinned)
                    Semantics(
                      label: context.l10n.pinnedList,
                      child: Icon(
                        Icons.push_pin,
                        color: cardTheme.colorScheme.primary,
                      ),
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExcludeSemantics(
                          child: HeroTitle(
                            tag: heroTag,
                            text: title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: color == null
                                  ? null
                                  : cardTheme.colorScheme.onSurface,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        ExcludeSemantics(
                          child: _buildProgress(cardTheme, progressLabel),
                        ),
                        ?dueLabel,
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: Icon(
                      Icons.more_vert,
                      color: color == null
                          ? theme.colorScheme.onSurface.withAlpha(128)
                          : cardTheme.colorScheme.onSurface.withValues(
                              alpha: 0.78,
                            ),
                    ),
                    tooltip: context.l10n.moreOptions,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    itemBuilder: (context) => [
                      if (onCustomize != null)
                        PopupMenuItem(
                          value: 'customize',
                          child: PopupMenuLabel(
                            icon: Icons.palette_outlined,
                            label: context.l10n.customizeList,
                          ),
                        ),
                      if (onDueDate != null)
                        PopupMenuItem(
                          value: 'due',
                          child: PopupMenuLabel(
                            icon: ActionIcons.date,
                            label: context.l10n.dueDate,
                          ),
                        ),
                      PopupMenuItem(
                        value: 'pin',
                        child: PopupMenuLabel(
                          icon: pinned
                              ? Icons.push_pin_outlined
                              : Icons.push_pin,
                          label: pinned ? context.l10n.unpin : context.l10n.pin,
                        ),
                      ),
                      PopupMenuItem(
                        value: 'rename',
                        child: PopupMenuLabel(
                          icon: Icons.edit_outlined,
                          label: context.l10n.rename,
                        ),
                      ),
                      PopupMenuItem(
                        value: 'delete',
                        child: PopupMenuLabel(
                          icon: Icons.delete_outline,
                          label: context.l10n.delete,
                          color: theme.colorScheme.error,
                        ),
                      ),
                    ],
                    onSelected: (value) async {
                      if (value == 'customize') {
                        onCustomize?.call();
                      } else if (value == 'due') {
                        onDueDate?.call();
                      } else if (value == 'rename') {
                        _startRename(context);
                      } else if (value == 'delete') {
                        if (await _confirmDelete(context)) {
                          onDelete();
                        }
                      } else if (value == 'pin') {
                        final result = await StorageService().togglePin(title);
                        if (result is StorageFailure) {
                          if (context.mounted) {
                            showErrorSnackBar(
                              context,
                              message: context.l10n.storageErrorMessage,
                            );
                          }
                          return;
                        }
                        lightHaptic();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
