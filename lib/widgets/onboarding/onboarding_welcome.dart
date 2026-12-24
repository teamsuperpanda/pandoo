// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_spacing.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/services/haptics.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';

/// Three swipeable cards introducing Pandoo, with Skip and an optional sample
/// list. Dismissing it records the flag so it never shows again.
class OnboardingWelcome extends StatefulWidget {
  const OnboardingWelcome({super.key});

  @override
  State<OnboardingWelcome> createState() => _OnboardingWelcomeState();
}

class _OnboardingWelcomeState extends State<OnboardingWelcome> {
  static const _cardCount = 3;

  final _pageController = PageController();
  int _page = 0;
  bool _closing = false;
  bool _savingSample = false;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  (IconData, String, String) _card(
    AppLocalizations l10n,
    int index,
  ) => switch (index) {
    0 => (Icons.checklist, l10n.onboardingTitle1, l10n.onboardingBody1),
    1 => (Icons.phonelink_lock, l10n.onboardingTitle2, l10n.onboardingBody2),
    _ => (Icons.push_pin_outlined, l10n.onboardingTitle3, l10n.onboardingBody3),
  };

  Future<void> _finish() async {
    if (_closing) return;
    _closing = true;
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final errorBar = _errorBar(context, l10n);
    final saved = await _saveOnboardingFlag();
    if (!mounted) return;
    Navigator.of(context).pop();
    if (!saved) _showBar(messenger, errorBar);
  }

  /// Never rethrows: a failed settings write is logged, and the caller still
  /// closes the dialog.
  Future<bool> _saveOnboardingFlag() async {
    try {
      await SettingsService().setOnboardingDismissed(true);
      return true;
    } on Object catch (error) {
      debugPrint(
        'OnboardingWelcome: failed to save the onboarding flag: $error',
      );
      return false;
    }
  }

  /// Owns the close like [_finish], so Skip, Start or the back gesture while
  /// the sample write is in flight cannot pop a second time.
  Future<void> _addSampleList() async {
    if (_closing || _savingSample) return;
    setState(() {
      _closing = true;
      _savingSample = true;
    });
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.maybeOf(context);
    final errorBar = _errorBar(context, l10n);
    final sampleBar = _sampleBar(context, l10n);
    final added = await _writeSampleList(l10n);
    if (!mounted) return;
    if (added) lightHaptic();
    // The flag is persisted before the dialog closes, so a failed write cannot
    // re-open the welcome on top of the sample it just added.
    final saved = await _saveOnboardingFlag();
    if (!mounted) return;
    Navigator.of(context).pop();
    if (!added) {
      _showBar(messenger, errorBar);
      return;
    }
    _showBar(messenger, sampleBar);
    // The list exists, so the flag failure is reported after the sample bar
    // rather than replacing its Undo action.
    if (!saved) _queueBar(messenger, errorBar);
  }

  SnackBar _errorBar(BuildContext context, AppLocalizations l10n) =>
      appSnackBar(context, message: l10n.storageErrorMessage, isError: true);

  SnackBar _sampleBar(BuildContext context, AppLocalizations l10n) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final errorBar = _errorBar(context, l10n);
    return appSnackBar(
      context,
      message: l10n.sampleListAdded,
      action: SnackBarAction(
        label: l10n.undo,
        onPressed: () =>
            unawaited(_removeSampleList(l10n, messenger, errorBar)),
      ),
    );
  }

  Future<bool> _writeSampleList(AppLocalizations l10n) async {
    final result = await StorageService().addList(
      l10n.sampleListName,
      items: [l10n.sampleItemMilk, l10n.sampleItemEggs, l10n.sampleItemBread],
    );
    switch (result) {
      case StorageSuccess():
        return true;
      case StorageFailure(:final error):
        debugPrint('OnboardingWelcome: failed to add the sample list: $error');
        return false;
      case StorageRejected():
        debugPrint('OnboardingWelcome: the sample list already exists');
        return false;
    }
  }

  /// Never rethrows: a failed delete is logged and shown in the error bar, so
  /// the snackbar action cannot surface as an uncaught async error.
  Future<void> _removeSampleList(
    AppLocalizations l10n,
    ScaffoldMessengerState? messenger,
    SnackBar errorBar,
  ) async {
    var failed = false;
    try {
      final result = await StorageService().deleteList(l10n.sampleListName);
      if (result is StorageFailure) {
        debugPrint(
          'OnboardingWelcome: failed to remove the sample list: '
          '${result.error}',
        );
        failed = true;
      }
    } on Object catch (error) {
      debugPrint('OnboardingWelcome: failed to remove the sample list: $error');
      failed = true;
    }
    if (failed) {
      _showBar(messenger, errorBar);
    } else {
      lightHaptic();
    }
  }

  void _showBar(ScaffoldMessengerState? messenger, SnackBar bar) {
    if (messenger == null || !messenger.mounted) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(bar);
  }

  void _queueBar(ScaffoldMessengerState? messenger, SnackBar bar) {
    if (messenger == null || !messenger.mounted) return;
    messenger.showSnackBar(bar);
  }

  void _next() {
    if (_page == _cardCount - 1) {
      unawaited(_finish());
      return;
    }
    _pageController.nextPage(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void _onBack(bool didPop) {
    if (didPop) return;
    unawaited(_finish());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isLast = _page == _cardCount - 1;
    return PopScope(
      // Without this the system back gesture dismisses the welcome without
      // recording the flag, so it returns on the next launch.
      canPop: false,
      onPopInvokedWithResult: (didPop, _) => _onBack(didPop),
      child: _WelcomeFrame(
        children: [
          _SkipButton(label: l10n.onboardingSkip, onPressed: _finish),
          _Pages(
            controller: _pageController,
            count: _cardCount,
            onChanged: (page) => setState(() => _page = page),
            cardBuilder: (index) => _Card(card: _card(l10n, index)),
          ),
          _PageDots(page: _page, count: _cardCount),
          if (_page == 1) _SwipeHint(label: l10n.onboardingSwipeHint),
          const SizedBox(height: AppSpacing.gapMd),
          _WelcomeActions(
            l10n: l10n,
            isLast: isLast,
            busy: _savingSample,
            onNext: _next,
            onSample: _addSampleList,
          ),
        ],
      ),
    );
  }
}

class _WelcomeFrame extends StatelessWidget {
  const _WelcomeFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Dialog(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.gapLg,
          AppSpacing.gapXs,
          AppSpacing.gapLg,
          AppSpacing.gapMd,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

class _SkipButton extends StatelessWidget {
  const _SkipButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerEnd,
    child: TextButton(
      key: const Key('onboardingSkip'),
      onPressed: onPressed,
      child: Text(label),
    ),
  );
}

class _WelcomeActions extends StatelessWidget {
  const _WelcomeActions({
    required this.l10n,
    required this.isLast,
    required this.busy,
    required this.onNext,
    required this.onSample,
  });

  final AppLocalizations l10n;
  final bool isLast;
  final bool busy;
  final VoidCallback onNext;
  final VoidCallback onSample;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton(
          style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(AppSpacing.gapXxl),
          ),
          onPressed: busy ? null : onNext,
          child: Text(isLast ? l10n.onboardingStart : l10n.onboardingNext),
        ),
        if (isLast)
          TextButton(
            style: TextButton.styleFrom(
              minimumSize: const Size.fromHeight(AppSpacing.gapXxl),
            ),
            onPressed: busy ? null : onSample,
            child: Text(l10n.onboardingSample),
          ),
      ],
    );
  }
}

class _Pages extends StatelessWidget {
  const _Pages({
    required this.controller,
    required this.count,
    required this.onChanged,
    required this.cardBuilder,
  });

  /// Card height at the default text scale; the box grows with the scale and
  /// the frame above scrolls when the viewport is shorter than the dialog.
  static const double _cardHeight = 240;

  final PageController controller;
  final int count;
  final ValueChanged<int> onChanged;
  final Widget Function(int index) cardBuilder;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: MediaQuery.textScalerOf(context).scale(_cardHeight),
    child: PageView.builder(
      controller: controller,
      itemCount: count,
      onPageChanged: onChanged,
      itemBuilder: (context, index) => cardBuilder(index),
    ),
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.card});

  final (IconData, String, String) card;

  @override
  Widget build(BuildContext context) {
    final (icon, title, body) = card;
    final colorScheme = Theme.of(context).colorScheme;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 56, color: colorScheme.primary),
        const SizedBox(height: AppSpacing.gapMd),
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSpacing.gapXs),
        Text(
          body,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}

class _SwipeHint extends StatelessWidget {
  const _SwipeHint({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.gapXs),
    child: Text(
      label,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    ),
  );
}

class _PageDots extends StatelessWidget {
  const _PageDots({required this.page, required this.count});

  final int page;
  final int count;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ExcludeSemantics(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          for (var index = 0; index < count; index++)
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: index == page ? 20 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: index == page
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
        ],
      ),
    );
  }
}
