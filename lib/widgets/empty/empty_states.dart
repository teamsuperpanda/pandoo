import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/l10n.dart';

const _pandaAsset = 'assets/images/icon/icon.png';

/// Shown on the home screen when the user has no lists left.
class HomeEmptyState extends StatelessWidget {
  const HomeEmptyState({required this.onCreateList, super.key});

  final VoidCallback onCreateList;

  @override
  Widget build(BuildContext context) {
    return _EmptyState(
      leading: Image.asset(_pandaAsset, height: AppSpacing.gapXxl * 2),
      title: context.l10n.emptyHomeTitle,
      message: context.l10n.emptyHomeBody,
      action: FilledButton(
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
    final theme = Theme.of(context);
    return _EmptyState(
      leading: Icon(
        Icons.playlist_add,
        size: AppSpacing.gapXxl * 2,
        color: theme.colorScheme.primary,
      ),
      title: context.l10n.emptyListTitle,
      action: FilledButton(
        onPressed: onAddItem,
        child: Text(context.l10n.emptyListCta),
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
    final theme = Theme.of(context);
    return _EmptyState(
      leading: Icon(
        Icons.search_off,
        size: AppSpacing.gapXxl * 2,
        color: theme.colorScheme.primary,
      ),
      title: context.l10n.noResultsTitle,
      message: context.l10n.noResultsMessage(query),
      action: TextButton(
        onPressed: onClearSearch,
        child: Text(context.l10n.clearSearch),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.title,
    required this.action,
    this.leading,
    this.message,
  });

  final Widget? leading;
  final String title;
  final String? message;
  final Widget action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.gapLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (leading != null) ...[
              leading!,
              const SizedBox(height: AppSpacing.gapLg),
            ],
            Semantics(
              header: true,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
            ),
            if (message != null) ...[
              const SizedBox(height: AppSpacing.gapSm),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
            ],
            const SizedBox(height: AppSpacing.gapXl),
            action,
          ],
        ),
      ),
    );
  }
}
