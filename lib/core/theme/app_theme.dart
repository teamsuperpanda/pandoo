import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pandoo/core/theme/app_accent.dart';
import 'package:pandoo/core/theme/app_spacing.dart';

class AppTheme {
  AppTheme._();

  static const menuShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(AppSpacing.radiusLg)),
  );

  static const _pandaBlack = Color(0xFF0D0D0D);
  static const _pandaWhite = Color(0xFFFAFAFA);
  static const _pandaDarkGrey = Color(0xFF1A1A1A);
  static const _pandaSurfaceGrey = Color(0xFF242424);
  // Darkened from #4CAF50 so near-white text reaches 4.9:1 (WCAG AA).
  static const _bambooGreen = Color(0xFF2E7D32);
  static const _bambooGreenVivid = Color(0xFF66BB6A);

  static final Map<(AppAccent, Brightness), ColorScheme> _schemes = {};

  /// Every accent derives its pair from the seed, except green, whose fixed
  /// primary keeps the shipped bamboo look with a checked text contrast.
  static ColorScheme _colorScheme(AppAccent accent, Brightness brightness) {
    return _schemes.putIfAbsent((accent, brightness), () {
      final isLight = brightness == Brightness.light;
      final seeded = ColorScheme.fromSeed(
        seedColor: accent.seed,
        brightness: brightness,
      );
      final shippedGreen = accent == AppAccent.green;
      return ColorScheme(
        brightness: brightness,
        primary: shippedGreen
            ? (isLight ? _bambooGreen : _bambooGreenVivid)
            : seeded.primary,
        onPrimary: shippedGreen
            ? (isLight ? _pandaWhite : _pandaBlack)
            : seeded.onPrimary,
        secondary: isLight ? const Color(0xFF757575) : const Color(0xFF9E9E9E),
        onSecondary: isLight ? _pandaWhite : _pandaBlack,
        surface: isLight ? _pandaWhite : _pandaSurfaceGrey,
        onSurface: isLight ? _pandaBlack : _pandaWhite,
        surfaceContainerLowest: seeded.surfaceContainerLowest,
        surfaceContainerLow: seeded.surfaceContainerLow,
        surfaceContainer: seeded.surfaceContainer,
        surfaceContainerHigh: seeded.surfaceContainerHigh,
        surfaceContainerHighest: seeded.surfaceContainerHighest,
        error: isLight ? const Color(0xFFD32F2F) : const Color(0xFFEF5350),
        onError: isLight ? _pandaWhite : _pandaBlack,
        outline: isLight ? const Color(0xFFBDBDBD) : const Color(0xFF616161),
        outlineVariant: isLight
            ? const Color(0xFFE0E0E0)
            : const Color(0xFF424242),
        scrim: isLight ? Colors.black54 : Colors.black87,
      );
    });
  }

  static final Map<(AppAccent, Brightness), ThemeData> _themes = {};

  static ThemeData light({AppAccent accent = AppAccent.green}) {
    return _themes.putIfAbsent((accent, Brightness.light), () {
      final colorScheme = _colorScheme(accent, Brightness.light);
      return _build(
        colorScheme: colorScheme,
        scaffoldBackground: _pandaWhite,
        iconColor: colorScheme.onSurface,
      );
    });
  }

  static ThemeData dark({AppAccent accent = AppAccent.green}) {
    return _themes.putIfAbsent((accent, Brightness.dark), () {
      final colorScheme = _colorScheme(accent, Brightness.dark);
      return _build(
        colorScheme: colorScheme,
        scaffoldBackground: _pandaDarkGrey,
        iconColor: colorScheme.onSurface,
      );
    });
  }

  /// One builder for both themes. Only the [ColorScheme] and the scaffold
  /// color differ between light and dark; every component rule is shared. The
  /// app bar follows the page background like Fox's global app bar theme.
  static ThemeData _build({
    required ColorScheme colorScheme,
    required Color scaffoldBackground,
    required Color iconColor,
  }) {
    final typography = Typography.material2021();
    final baseText = colorScheme.brightness == Brightness.light
        ? typography.black
        : typography.white;
    final textTheme = baseText.apply(
      fontFamily: 'Inter',
      bodyColor: colorScheme.onSurface,
      displayColor: colorScheme.onSurface,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: scaffoldBackground,
      fontFamily: 'Inter',
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: scaffoldBackground,
        foregroundColor: colorScheme.onSurface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        titleTextStyle: textTheme.titleMedium?.copyWith(
          color: colorScheme.onSurface,
          fontWeight: FontWeight.w600,
        ),
      ),
      iconTheme: IconThemeData(color: iconColor, size: 24),
      cardTheme: CardThemeData(
        color: colorScheme.surfaceContainerHighest,
        elevation: 0,
        shadowColor: Colors.transparent,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        ),
        margin: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gapMd,
          vertical: AppSpacing.gapXs,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: colorScheme.primary,
        foregroundColor: colorScheme.onPrimary,
        elevation: 4,
        shape: const CircleBorder(),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colorScheme.surfaceContainerHighest,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: BorderSide(color: colorScheme.primary, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.gapMd,
          vertical: AppSpacing.gapSm,
        ),
        hintStyle: textTheme.labelMedium?.copyWith(
          color: colorScheme.onSurface.withAlpha(100),
        ),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.outlineVariant;
        }),
        checkColor: WidgetStatePropertyAll(colorScheme.onPrimary),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary;
          }
          return colorScheme.outline;
        }),
        trackColor: WidgetStateProperty.resolveWith<Color>((states) {
          if (states.contains(WidgetState.selected)) {
            return colorScheme.primary.withAlpha(200);
          }
          return colorScheme.outlineVariant;
        }),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
        contentTextStyle: textTheme.bodyMedium?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppSpacing.radiusLg),
          ),
        ),
      ),
      dropdownMenuTheme: DropdownMenuThemeData(
        menuStyle: MenuStyle(
          backgroundColor: WidgetStatePropertyAll(
            colorScheme.surfaceContainerHigh,
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colorScheme.outlineVariant,
        thickness: 1,
        space: 0,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colorScheme.inverseSurface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
        ),
        textStyle: textTheme.labelSmall?.copyWith(
          color: colorScheme.onInverseSurface,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colorScheme.surfaceContainerHigh,
        titleTextStyle: textTheme.headlineMedium?.copyWith(
          color: colorScheme.onSurface,
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colorScheme.surfaceContainerHigh,
        shape: menuShape,
      ),
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          // Native builders keep the iOS edge swipe and Android predictive
          // back gestures, wrapped so reduced motion skips the transition.
          TargetPlatform.iOS: const _ReducedMotionPageTransitionsBuilder(
            CupertinoPageTransitionsBuilder(),
          ),
          TargetPlatform.macOS: const _ReducedMotionPageTransitionsBuilder(
            CupertinoPageTransitionsBuilder(),
          ),
          TargetPlatform.android: const _ReducedMotionPageTransitionsBuilder(
            PredictiveBackPageTransitionsBuilder(),
          ),
          for (final platform in const [
            TargetPlatform.windows,
            TargetPlatform.linux,
            TargetPlatform.fuchsia,
          ])
            platform: const _FadeThroughPageTransitionsBuilder(),
        },
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: colorScheme.onSurface),
      ),
    );
  }
}

bool _reduceMotion(BuildContext context) {
  return (MediaQuery.maybeDisableAnimationsOf(context) ?? false) ||
      (MediaQuery.maybeReduceMotionOf(context) ?? false);
}

class _ReducedMotionPageTransitionsBuilder extends PageTransitionsBuilder {
  const _ReducedMotionPageTransitionsBuilder(this._delegate);

  final PageTransitionsBuilder _delegate;

  @override
  Duration get transitionDuration => _delegate.transitionDuration;

  @override
  DelegatedTransitionBuilder? get delegatedTransition =>
      _delegate.delegatedTransition;

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (_reduceMotion(context)) return child;
    return _delegate.buildTransitions(
      route,
      context,
      animation,
      secondaryAnimation,
      child,
    );
  }
}

class _FadeThroughPageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadeThroughPageTransitionsBuilder();

  static final Animatable<double> _incomingOpacity =
      Tween<double>(begin: 0, end: 1).chain(
        CurveTween(curve: const Interval(0.3, 1, curve: Curves.easeOutCubic)),
      );
  static final Animatable<double> _incomingScale =
      Tween<double>(begin: 0.92, end: 1).chain(
        CurveTween(curve: const Interval(0.3, 1, curve: Curves.easeOutCubic)),
      );
  static final Animatable<double> _outgoingOpacity = Tween<double>(
    begin: 1,
    end: 0,
  ).chain(CurveTween(curve: const Interval(0, 0.3, curve: Curves.easeInCubic)));

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (_reduceMotion(context)) return child;
    return FadeTransition(
      opacity: _outgoingOpacity.animate(secondaryAnimation),
      child: FadeTransition(
        opacity: _incomingOpacity.animate(animation),
        child: ScaleTransition(
          scale: _incomingScale.animate(animation),
          child: child,
        ),
      ),
    );
  }
}
