// SPDX-FileCopyrightText: 2026 Team Super Panda
// SPDX-License-Identifier: MIT

import 'package:flutter/material.dart';
import 'package:pandoo/core/layout/app_layout.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/widgets/shared/popup_menu_label.dart';

/// One home app bar action shared by the wide icon row and the narrow
/// overflow menu, each layout keeping its own key for tests.
class HomeMenuItem {
  const HomeMenuItem({
    required this.buttonKey,
    required this.menuKey,
    required this.icon,
    required this.label,
    required this.onSelected,
  });

  final Key buttonKey;
  final Key menuKey;
  final IconData icon;
  final String label;
  final VoidCallback onSelected;
}

/// The home screen app bar, matching Fox's structure: the logo leads, the
/// title is centred and hidden on narrow phones, narrow bars pin Search and
/// Theme beside an overflow menu, and wide bars render every action as an
/// icon with Search first and Theme last.
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    required this.title,
    required this.logoAnimation,
    required this.onLogoTap,
    required this.onSearch,
    required this.onToggleTheme,
    required this.menuItems,
    super.key,
  });

  final String title;
  final Animation<double> logoAnimation;
  final VoidCallback onLogoTap;
  final VoidCallback onSearch;
  final VoidCallback onToggleTheme;
  final List<HomeMenuItem> menuItems;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Widget _iconAction({
    required Key key,
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
    required Color? foreground,
  }) {
    return IconButton(
      key: key,
      icon: Icon(icon, color: foreground),
      tooltip: tooltip,
      onPressed: onPressed,
    );
  }

  Widget _searchButton(BuildContext context, ThemeData theme) => _iconAction(
    key: const Key('searchButton'),
    icon: Icons.search,
    tooltip: context.l10n.searchItems,
    onPressed: onSearch,
    foreground: theme.appBarTheme.foregroundColor,
  );

  Widget _themeButton(BuildContext context, ThemeData theme) {
    return ListenableBuilder(
      listenable: ThemeController(),
      builder: (context, _) => _iconAction(
        key: const Key('themeToggleButton'),
        icon: ThemeController().icon,
        tooltip: context.l10n.toggleTheme,
        onPressed: onToggleTheme,
        foreground: theme.appBarTheme.foregroundColor,
      ),
    );
  }

  Widget _overflowMenu(BuildContext context, ThemeData theme) {
    return PopupMenuButton<HomeMenuItem>(
      key: const Key('homeOverflowButton'),
      icon: Icon(Icons.more_vert, color: theme.appBarTheme.foregroundColor),
      tooltip: context.l10n.moreOptions,
      onSelected: (item) => item.onSelected(),
      itemBuilder: (context) => [
        for (final item in menuItems)
          PopupMenuItem(
            key: item.menuKey,
            value: item,
            child: PopupMenuLabel(icon: item.icon, label: item.label),
          ),
      ],
    );
  }

  List<Widget> _compactActions(BuildContext context, ThemeData theme) => [
    _searchButton(context, theme),
    _themeButton(context, theme),
    _overflowMenu(context, theme),
  ];

  List<Widget> _wideActions(BuildContext context, ThemeData theme) => [
    _searchButton(context, theme),
    for (final item in menuItems)
      _iconAction(
        key: item.buttonKey,
        icon: item.icon,
        tooltip: item.label,
        onPressed: item.onSelected,
        foreground: theme.appBarTheme.foregroundColor,
      ),
    _themeButton(context, theme),
  ];

  bool _showTitle(BuildContext context) =>
      !isTwoPane(context) &&
      MediaQuery.sizeOf(context).width > homeTitleBreakWidth;

  Widget? _buildTitle(ThemeData theme, bool showTitle) {
    if (!showTitle) return null;
    return Semantics(
      header: true,
      child: Text(
        title,
        style: theme.appBarTheme.titleTextStyle,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );
  }

  Widget _leading() => ExcludeSemantics(
    child: RotationTransition(
      turns: logoAnimation,
      child: IconButton(
        icon: Image.asset('assets/images/icon/icon.png', height: 36),
        onPressed: onLogoTap,
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppBar(
      backgroundColor: theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: theme.appBarTheme.elevation,
      centerTitle: theme.appBarTheme.centerTitle,
      title: _buildTitle(theme, _showTitle(context)),
      leading: _leading(),
      actions: useCompactAppBar(context)
          ? _compactActions(context, theme)
          : _wideActions(context, theme),
    );
  }
}
