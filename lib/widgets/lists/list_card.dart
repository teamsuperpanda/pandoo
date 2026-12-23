import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:pandoo/dialog/delete_list_dialog.dart';
import 'package:pandoo/dialog/list_name_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/hero_title.dart';
import 'package:pandoo/widgets/shared/list_icon_badge.dart';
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
    required this.index,
    required this.pinned,
    this.completedCount = 0,
    this.archivedCount = 0,
    this.heroTag,
    this.icon,
    this.color,
    this.onCustomize,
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

  /// The list's stored icon or emoji and ARGB colour; null keeps the default
  /// look, so a list that was never customised renders as it always did.
  final String? icon;
  final int? color;

  /// Opens the icon and colour picker. Null leaves the menu entry out.
  final VoidCallback? onCustomize;
  final int index;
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

  Widget _buildReorderHandle(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = WidgetsLocalizations.of(context);
    final actions = <CustomSemanticsAction, VoidCallback>{
      CustomSemanticsAction(label: localizations.reorderItemUp): ?onMoveUp,
      CustomSemanticsAction(label: localizations.reorderItemDown): ?onMoveDown,
    };

    final handle = ReorderableDragStartListener(
      index: index,
      child: SizedBox(
        width: 48,
        height: 48,
        child: Center(
          child: Icon(
            Icons.drag_indicator,
            color: theme.colorScheme.onSurface.withAlpha(128),
          ),
        ),
      ),
    );

    // Drag is pointer-only, so without a move action the handle would be a
    // focus stop that does nothing. Hide it instead of announcing a dead stop.
    if (actions.isEmpty) return ExcludeSemantics(child: handle);

    return Semantics(
      container: true,
      label: context.l10n.reorderList,
      customSemanticsActions: actions,
      child: handle,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progressLabel = itemCount == 0
        ? context.l10n.itemsCount(archivedCount)
        : context.l10n.listProgress(completedCount, itemCount);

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
              title: context.l10n.storageErrorTitle,
              message: context.l10n.storageErrorMessage,
            );
          }
          return false;
        }
        unawaited(HapticFeedback.lightImpact());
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
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        color: theme.colorScheme.surface,
        child: Semantics(
          container: true,
          header: true,
          label: '$title. $progressLabel',
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (!pinned) _buildReorderHandle(context),
                  if (pinned)
                    Semantics(
                      label: context.l10n.pinnedList,
                      child: Icon(
                        Icons.push_pin,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  if (icon != null || color != null)
                    ListIconBadge(
                      icon: icon,
                      color: color,
                      heroTag: heroTag == null ? null : '$heroTag-icon',
                      size: 32,
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          button: true,
                          label: context.l10n.renameList,
                          excludeSemantics: true,
                          onTap: () => _startRename(context),
                          child: GestureDetector(
                            onTap: () => _startRename(context),
                            child: HeroTitle(
                              tag: heroTag,
                              text: title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        ExcludeSemantics(
                          child: _buildProgress(theme, progressLabel),
                        ),
                      ],
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: Icon(
                      Icons.more_vert,
                      color: theme.colorScheme.onSurface.withAlpha(128),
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
                              title: context.l10n.storageErrorTitle,
                              message: context.l10n.storageErrorMessage,
                            );
                          }
                          return;
                        }
                        unawaited(HapticFeedback.lightImpact());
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
