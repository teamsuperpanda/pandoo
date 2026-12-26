import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/l10n.dart';

const _glyphSize = 64.0;

/// Shared muted empty state: a quiet glyph, a muted message and an optional
/// recovery action, matching Fox's empty state.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.icon,
    this.message,
    this.action,
    super.key,
  });

  final String title;
  final IconData icon;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final muted = theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.4);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.gapXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: _glyphSize, color: muted),
            const SizedBox(height: AppSpacing.gapMd),
            Semantics(
              header: true,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
            _EmptyBody(message: message, action: action),
          ],
        ),
      ),
    );
  }
}

class _EmptyBody extends StatelessWidget {
  const _EmptyBody({this.message, this.action});

  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final message = this.message;
    final action = this.action;
    if (message == null && action == null) return const SizedBox.shrink();
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (message != null) ...[
          const SizedBox(height: AppSpacing.gapSm),
          Text(
            message,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyLarge,
          ),
        ],
        if (action != null) ...[
          const SizedBox(height: AppSpacing.gapMd),
          action,
        ],
      ],
    );
  }
}

/// Shown on the home screen when the user has no lists left. The FAB is the
/// only create affordance, matching Fox's empty dashboard.
class HomeEmptyState extends StatelessWidget {
  const HomeEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.checklist_rounded,
      title: context.l10n.emptyHomeTitle,
    );
  }
}

/// Shown on a list screen that has no items yet.
class EmptyListState extends StatelessWidget {
  const EmptyListState({required this.onAddItem, super.key});

  final VoidCallback onAddItem;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.playlist_add,
      title: context.l10n.emptyListTitle,
      action: FilledButton.tonal(
        onPressed: onAddItem,
        child: Text(context.l10n.emptyListCta),
      ),
    );
  }
}

/// Shown on a list whose items are all archived, with a way to the archive.
class AllArchivedState extends StatelessWidget {
  const AllArchivedState({required this.onViewArchive, super.key});

  final VoidCallback onViewArchive;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.archive_outlined,
      title: context.l10n.allArchivedTitle,
      action: FilledButton.tonal(
        onPressed: onViewArchive,
        child: Text(context.l10n.showArchived),
      ),
    );
  }
}

/// Shown when a search matches no items, with the query and a way out.
class NoResultsState extends StatelessWidget {
  const NoResultsState({
    required this.query,
    required this.onClearSearch,
    super.key,
  });

  final String query;
  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      icon: Icons.search_off,
      title: context.l10n.noResultsTitle,
      message: context.l10n.noResultsMessage(query),
      action: FilledButton.tonal(
        onPressed: onClearSearch,
        child: Text(context.l10n.clearSearch),
      ),
    );
  }
}
