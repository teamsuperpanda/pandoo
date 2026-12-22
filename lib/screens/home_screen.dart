import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pandoo/core/layout/app_layout.dart';
import 'package:pandoo/core/theme/theme_controller.dart';
import 'package:pandoo/dialog/list_name_dialog.dart';
import 'package:pandoo/dialog/list_style_dialog.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/dialog/whats_new_dialog.dart';
import 'package:pandoo/l10n/l10n.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/global_search.dart';
import 'package:pandoo/screens/quick_add_screen.dart';
import 'package:pandoo/services/backup_service.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';
import 'package:pandoo/widgets/lists/show_lists.dart';
import 'package:pandoo/widgets/onboarding/first_run_view.dart';
import 'package:pandoo/widgets/shared/app_snackbar.dart';
import 'package:pandoo/widgets/shared/content_width.dart';

enum _OverflowAction { quickAdd, whatsNew, settings }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, this.exportRawData, this.shareRawData});

  /// Saves the quarantined raw bytes. Tests inject a wrapper around the real
  /// export to observe when it finishes.
  final Future<String?> Function()? exportRawData;

  /// Hands an exported raw-data file to the OS share sheet. Tests inject a
  /// no-op so the export finishes without touching a platform channel.
  final Future<void> Function(File file)? shareRawData;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;
  bool _isRotatingForward = true;
  bool _reduceMotion = false;
  bool _creatingSample = false;
  String? _selectedListId;

  bool get _shouldAnimateFab =>
      !_reduceMotion && SettingsService().getFabAnimation();

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(_animationController);
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _fabAnimation = Tween<double>(
      begin: -0.05,
      end: 0.05,
    ).animate(CurvedAnimation(parent: _fabController, curve: Curves.easeInOut));
    SettingsService().notifier.addListener(_onSettingsChanged);
    unawaited(_dismissIfLibraryNotEmpty());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion == _reduceMotion) return;
    _reduceMotion = reduceMotion;
    if (_reduceMotion) {
      _fabController.stop();
      _fabController.value = 0.5;
    } else if (_shouldAnimateFab && !_fabController.isAnimating) {
      _fabController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    SettingsService().notifier.removeListener(_onSettingsChanged);
    _animationController.dispose();
    _fabController.dispose();
    super.dispose();
  }

  void _onSettingsChanged() {
    if (!mounted) return;
    if (_shouldAnimateFab) {
      if (!_fabController.isAnimating) {
        _fabController.repeat(reverse: true);
      }
    } else {
      if (_fabController.isAnimating) {
        _fabController.stop();
      }
      _fabController.value = 0.5;
    }
  }

  void _openSettings(BuildContext context) {
    unawaited(
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        useSafeArea: true,
        builder: (context) => const SettingsSheet(),
      ),
    );
  }

  void _openWhatsNew() {
    unawaited(
      showDialog<void>(
        context: context,
        builder: (context) => const WhatsNewDialog(),
      ),
    );
  }

  void _openQuickAdd() {
    Navigator.push(
      context,
      MaterialPageRoute<bool>(
        builder: (context) => const QuickAddScreen(),
        settings: const RouteSettings(name: '/quick-add'),
      ),
    );
  }

  void _openAgenda() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const AgendaScreen(),
        settings: const RouteSettings(name: '/agenda'),
      ),
    );
  }

  void _openSearch() {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (context) => const GlobalSearchScreen(),
        settings: const RouteSettings(name: '/search'),
      ),
    );
  }

  Future<void> _createList() async {
    final l10n = context.l10n;
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => ListNameDialog(
        title: ctx.l10n.addNewList,
        buttonLabel: ctx.l10n.addNewList,
      ),
    );
    if (name == null || !mounted) return;
    final result = await StorageService().addList(name);
    if (!mounted) return;
    switch (result) {
      case StorageFailure():
        showErrorSnackBar(
          context,
          title: l10n.storageErrorTitle,
          message: l10n.storageErrorMessage,
        );
      case StorageRejected():
        showErrorSnackBar(
          context,
          title: l10n.listExists,
          message: l10n.listExistsMessage(name),
        );
      case StorageSuccess():
        await _dismissOnboarding();
        unawaited(HapticFeedback.lightImpact());
        await _customizeList(name);
    }
  }

  /// Offers the icon and colour picker right after a list is created, so a
  /// new list can be made scannable without a second trip. Cancelling keeps
  /// the default look.
  Future<void> _customizeList(String name) async {
    final selection = await showDialog<ListStyleSelection>(
      context: context,
      builder: (context) => const ListStyleDialog(),
    );
    if (selection == null || !mounted) return;
    final result = await StorageService().setListStyle(
      name,
      icon: selection.icon,
      color: selection.color,
    );
    if (!mounted) return;
    switch (result) {
      case StorageFailure():
        showErrorSnackBar(
          context,
          title: context.l10n.storageErrorTitle,
          message: context.l10n.storageErrorMessage,
        );
      case StorageRejected():
        showErrorSnackBar(
          context,
          title: context.l10n.listExists,
          message: context.l10n.listExistsMessage(name),
        );
      case StorageSuccess():
        break;
    }
  }

  Future<void> _startSampleList() async {
    if (_creatingSample) return;
    _creatingSample = true;
    final l10n = context.l10n;
    try {
      final result = await StorageService().addList(
        l10n.sampleListName,
        items: [l10n.sampleItemMilk, l10n.sampleItemEggs, l10n.sampleItemBread],
      );
      if (!mounted) return;
      switch (result) {
        case StorageFailure():
          showErrorSnackBar(
            context,
            title: l10n.storageErrorTitle,
            message: l10n.storageErrorMessage,
          );
          return;
        case StorageRejected():
          showErrorSnackBar(
            context,
            title: l10n.listExists,
            message: l10n.listExistsMessage(l10n.sampleListName),
          );
          return;
        case StorageSuccess():
          break;
      }
      await _dismissOnboarding();
      if (!mounted) return;
      unawaited(HapticFeedback.lightImpact());
      await Navigator.push(
        context,
        MaterialPageRoute<DetailScreen>(
          builder: (context) => DetailScreen(listTitle: l10n.sampleListName),
          settings: RouteSettings(name: '/detail/${l10n.sampleListName}'),
        ),
      );
    } finally {
      _creatingSample = false;
    }
  }

  /// Upgrading users already have lists, so they should never see the first-run
  /// screen later, even if they delete every list.
  Future<void> _dismissIfLibraryNotEmpty() async {
    if (SettingsService().getOnboardingDismissed()) return;
    if (StorageService().getAllLists().isEmpty) return;
    await _dismissOnboarding();
  }

  Future<void> _skipOnboarding() async {
    await _dismissOnboarding();
  }

  Future<void> _dismissOnboarding() async {
    try {
      await SettingsService().setOnboardingDismissed(true);
    } on Object catch (error) {
      debugPrint('Failed to dismiss onboarding: $error');
    }
  }

  void _toggleTheme() {
    ThemeController().toggleTheme();
    unawaited(_clearLegacyTheme());
  }

  Future<void> _clearLegacyTheme() async {
    try {
      await SettingsService().clearLegacyTheme();
    } on Object catch (error) {
      debugPrint('Failed to clear legacy theme: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final appBar = AppBar(
      backgroundColor: theme.appBarTheme.backgroundColor,
      foregroundColor: theme.appBarTheme.foregroundColor,
      elevation: theme.appBarTheme.elevation,
      centerTitle: theme.appBarTheme.centerTitle,
      title: Semantics(
        header: true,
        child: Text(
          context.l10n.appTitle,
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      leading: ExcludeSemantics(
        child: RotationTransition(
          turns: _animation,
          child: IconButton(
            icon: Image.asset('assets/images/icon/icon.png', height: 36),
            onPressed: () {
              if (_reduceMotion) return;
              if (_isRotatingForward) {
                _animationController.forward(from: 0);
              } else {
                _animationController.reverse(from: 1);
              }
              _isRotatingForward = !_isRotatingForward;
            },
          ),
        ),
      ),
      actions: [
        if (!useCompactAppBar(context))
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: IconButton(
              key: const Key('quickAddButton'),
              icon: Icon(
                Icons.add_task,
                color: theme.appBarTheme.foregroundColor,
              ),
              tooltip: context.l10n.quickAddTitle,
              onPressed: _openQuickAdd,
            ),
          ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: IconButton(
            key: const Key('agendaButton'),
            icon: Icon(
              Icons.event_note,
              color: theme.appBarTheme.foregroundColor,
            ),
            tooltip: context.l10n.agendaTitle,
            onPressed: _openAgenda,
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: IconButton(
            icon: Icon(Icons.search, color: theme.appBarTheme.foregroundColor),
            tooltip: context.l10n.searchItems,
            onPressed: _openSearch,
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 8),
          child: ListenableBuilder(
            listenable: ThemeController(),
            builder: (context, _) {
              final controller = ThemeController();
              final label = controller.effectiveBrightness == Brightness.dark
                  ? context.l10n.dark
                  : context.l10n.light;
              return IconButton(
                key: const Key('themeToggleButton'),
                icon: Icon(
                  controller.icon,
                  color: theme.appBarTheme.foregroundColor,
                ),
                tooltip: label,
                onPressed: _toggleTheme,
              );
            },
          ),
        ),
        if (useCompactAppBar(context))
          PopupMenuButton<_OverflowAction>(
            key: const Key('homeOverflowButton'),
            icon: Icon(
              Icons.more_vert,
              color: theme.appBarTheme.foregroundColor,
            ),
            onSelected: (action) => switch (action) {
              _OverflowAction.quickAdd => _openQuickAdd(),
              _OverflowAction.whatsNew => _openWhatsNew(),
              _OverflowAction.settings => _openSettings(context),
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                key: const Key('homeOverflowQuickAdd'),
                value: _OverflowAction.quickAdd,
                child: Text(context.l10n.quickAddTitle),
              ),
              PopupMenuItem(
                key: const Key('homeOverflowWhatsNew'),
                value: _OverflowAction.whatsNew,
                child: Text(context.l10n.whatsNew),
              ),
              PopupMenuItem(
                key: const Key('homeOverflowSettings'),
                value: _OverflowAction.settings,
                child: Text(context.l10n.settings),
              ),
            ],
          )
        else
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: IconButton(
              icon: Icon(
                Icons.settings,
                color: theme.appBarTheme.foregroundColor,
              ),
              tooltip: context.l10n.settings,
              onPressed: () => _openSettings(context),
            ),
          ),
      ],
    );

    final onOpenListInPane = isTwoPane(context) ? _selectList : null;

    final body = SafeArea(
      child: ContentWidth(
        child: Column(
          children: [
            _UnreadableRecordsBanner(
              exportRawData: widget.exportRawData,
              shareRawData: widget.shareRawData,
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: SettingsService().notifier,
                builder: (context, _) => ValueListenableBuilder(
                  valueListenable: StorageService().getBoxNotifier(),
                  builder: (context, _, _) {
                    final isEmpty = StorageService().getAllLists().isEmpty;
                    if (!isEmpty) {
                      return ShowLists(onOpenList: onOpenListInPane);
                    }
                    if (!SettingsService().getOnboardingDismissed()) {
                      return FirstRunView(
                        onCreateList: _createList,
                        onStartSample: _startSampleList,
                        onSkip: _skipOnboarding,
                      );
                    }
                    return HomeEmptyState(onCreateList: _createList);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final fab = AnimatedBuilder(
      animation: _fabAnimation,
      builder: (context, child) =>
          Transform.rotate(angle: _fabAnimation.value, child: child),
      child: FloatingActionButton(
        tooltip: context.l10n.addNewList,
        onPressed: _createList,
        child: Semantics(
          label: context.l10n.addNewList,
          child: const Icon(Icons.add),
        ),
      ),
    );

    if (!isTwoPane(context)) {
      return Scaffold(appBar: appBar, body: body, floatingActionButton: fab);
    }

    return PopScope(
      canPop: _selectedListId == null,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        setState(() => _selectedListId = null);
      },
      child: Scaffold(
        body: SafeArea(
          child: Row(
            children: [
              SizedBox(
                width: listPaneWidth,
                child: Stack(
                  children: [
                    Column(
                      children: [
                        SizedBox(
                          height: appBar.preferredSize.height,
                          child: appBar,
                        ),
                        Expanded(child: body),
                      ],
                    ),
                    PositionedDirectional(end: 16, bottom: 16, child: fab),
                  ],
                ),
              ),
              const VerticalDivider(width: 1),
              Expanded(child: _buildDetailPane(context)),
            ],
          ),
        ),
      ),
    );
  }

  void _selectList(String name) {
    final list = StorageService().getList(name);
    if (list == null) return;
    setState(() => _selectedListId = list.id);
  }

  ListModel? _listById(String id) {
    for (final list in StorageService().getAllLists()) {
      if (list.id == id) return list;
    }
    return null;
  }

  /// Drops a selection whose list was deleted, so a new list cannot inherit it.
  void _clearSelectionAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() => _selectedListId = null);
    });
  }

  Widget _buildDetailPane(BuildContext context) {
    final selectedId = _selectedListId;
    return ValueListenableBuilder(
      valueListenable: StorageService().getBoxNotifier(),
      builder: (context, _, _) {
        final list = selectedId == null ? null : _listById(selectedId);
        if (list == null) {
          if (selectedId != null) _clearSelectionAfterFrame();
          return const _EmptyDetailPane();
        }
        return DetailScreen(
          key: ValueKey(list.id),
          listTitle: list.name,
          embedded: true,
        );
      },
    );
  }
}

/// Holds the detail pane before a list is opened.
class _EmptyDetailPane extends StatelessWidget {
  const _EmptyDetailPane();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        Icons.checklist_rounded,
        size: 72,
        color: Theme.of(context).colorScheme.outlineVariant,
      ),
    );
  }
}

/// Tells the user some records could not be read and lets them save the raw
/// bytes before anything repairs the data.
class _UnreadableRecordsBanner extends StatefulWidget {
  const _UnreadableRecordsBanner({this.exportRawData, this.shareRawData});

  final Future<String?> Function()? exportRawData;
  final Future<void> Function(File file)? shareRawData;

  @override
  State<_UnreadableRecordsBanner> createState() =>
      _UnreadableRecordsBannerState();
}

class _UnreadableRecordsBannerState extends State<_UnreadableRecordsBanner> {
  bool _exporting = false;

  Future<void> _export() async {
    if (_exporting) return;
    setState(() => _exporting = true);
    try {
      final path =
          await (widget.exportRawData ??
              StorageService().exportUnreadableRawData)();
      if (path == null) return;
      await StorageService().markUnreadableExported();
      if (!mounted) return;
      // Sharing is best effort: the copy stays on disk either way.
      try {
        await (widget.shareRawData ?? shareRawDataFile)(File(path));
      } on Object catch (_) {}
      if (!mounted) return;
      _showMessage(context.l10n.rawDataSaved(path));
    } on Object catch (_) {
      if (!mounted) return;
      _showMessage(context.l10n.rawDataExportFailed);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: StorageService().unreadableRecords,
      builder: (context, state, _) {
        if (state == 0) return const SizedBox.shrink();
        final theme = Theme.of(context);
        final message = state < 0
            ? context.l10n.unreadableBox
            : context.l10n.unreadableRecords(state);
        return Material(
          color: theme.colorScheme.errorContainer,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    message,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onErrorContainer,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _exporting ? null : _export,
                  child: Text(context.l10n.exportRawData),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
