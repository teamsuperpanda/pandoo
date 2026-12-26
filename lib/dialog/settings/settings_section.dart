import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';

/// Rounded card group, optionally titled, used by every settings section.
class SettingsSection extends StatelessWidget {
  const SettingsSection({required this.children, this.title, super.key});

  final String? title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.gapLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title case final title?)
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: AppSpacing.gapSm,
                bottom: AppSpacing.gapSm,
              ),
              child: _header(context, title),
            ),
          _card(context),
        ],
      ),
    );
  }

  Widget _header(BuildContext context, String title) {
    final theme = Theme.of(context);
    return Semantics(
      header: true,
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _card(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      color: colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
      child: Column(children: children),
    );
  }
}

/// Divider between rows inside a [SettingsSection].
Widget settingsDivider(BuildContext context) {
  return ExcludeSemantics(
    child: Divider(
      height: 1,
      thickness: 1,
      indent: AppSpacing.gapMd,
      endIndent: AppSpacing.gapMd,
      color: Theme.of(
        context,
      ).colorScheme.outlineVariant.withValues(alpha: 0.5),
    ),
  );
}

/// Shared decoration for the dropdown fields inside a settings card.
const settingsFieldDecoration = InputDecoration(
  contentPadding: EdgeInsets.symmetric(
    horizontal: AppSpacing.gapMd,
    vertical: AppSpacing.gapSm,
  ),
);
