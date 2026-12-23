import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/l10n.dart';

const _pandaAsset = 'assets/images/icon/icon.png';
const _glyphSize = 64.0;

/// Shared muted empty state: a quiet glyph, a muted title and an optional
/// recovery action. [leading] replaces the glyph with an asset.
class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    this.icon,
    this.leading,
    this.message,
    this.action,
    super.key,
  });

  final String title;
  final IconData? icon;
  final Widget? leading;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.gapLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _EmptyGlyph(icon: icon, leading: leading),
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

class _EmptyGlyph extends StatelessWidget {
  const _EmptyGlyph({this.icon, this.leading});

  final IconData? icon;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    final leading = this.leading;
    if (icon == null && leading == null) return const SizedBox.shrink();
    final muted = Theme.of(
      context,
    ).colorScheme.onSurfaceVariant.withValues(alpha: 0.4);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        leading ?? Icon(icon, size: _glyphSize, color: muted),
        const SizedBox(height: AppSpacing.gapMd),
      ],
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
          const SizedBox(height: AppSpacing.gapXl),
          action,
        ],
      ],
    );
  }
}

/// Shown on the home screen when the user has no lists left.
class HomeEmptyState extends StatelessWidget {
  const HomeEmptyState({required this.onCreateList, super.key});

  final VoidCallback onCreateList;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      leading: Image.asset(_pandaAsset, height: _glyphSize),
      title: context.l10n.emptyHomeTitle,
      message: context.l10n.emptyHomeBody,
      action: FilledButton.tonal(
        onPressed: onCreateList,
        child: Text(context.l10n.emptyHomeCta),
      ),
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
