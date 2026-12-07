import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/l10n.dart';

class FirstRunView extends StatelessWidget {
  const FirstRunView({
    required this.onCreateList,
    required this.onStartSample,
    required this.onSkip,
    super.key,
  });

  final VoidCallback onCreateList;
  final VoidCallback onStartSample;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const buttonSize = Size.fromHeight(AppSpacing.gapXxl);

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.gapLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Icon(
              Icons.checklist,
              size: AppSpacing.gapXxl,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(height: AppSpacing.gapLg),
            Semantics(
              header: true,
              child: Text(
                context.l10n.firstRunHeadline,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall,
              ),
            ),
            const SizedBox(height: AppSpacing.gapSm),
            Text(
              context.l10n.firstRunBody,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.gapXl),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: buttonSize),
              onPressed: onCreateList,
              child: Text(context.l10n.firstRunCreateList),
            ),
            const SizedBox(height: AppSpacing.gapXs),
            TextButton(
              style: TextButton.styleFrom(minimumSize: buttonSize),
              onPressed: onStartSample,
              child: Text(context.l10n.firstRunSample),
            ),
            const SizedBox(height: AppSpacing.gapXs),
            TextButton(
              style: TextButton.styleFrom(minimumSize: buttonSize),
              onPressed: onSkip,
              child: Text(context.l10n.firstRunSkip),
            ),
          ],
        ),
      ),
    );
  }
}
