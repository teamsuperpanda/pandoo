import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_ce/hive.dart';
import 'package:pandoo/core/theme/app_theme.dart';
import 'package:pandoo/dialog/settings.dart';
import 'package:pandoo/l10n/app_localizations.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/models/settings_model.dart';
import 'package:pandoo/screens/about_screen.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/archive_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/screens/global_search.dart';
import 'package:pandoo/screens/home_screen.dart';
import 'package:pandoo/screens/startup_error_screen.dart';
import 'package:pandoo/screens/tag_list_screen.dart';
import 'package:pandoo/services/settings_service.dart';
import 'package:pandoo/services/storage_service.dart';

import '../widgets/helpers/mock_box.dart';

/// The narrowest phone the app supports, at the largest text scale Android
/// and iOS expose.
const _phone = Size(320, 640);
const _textScaler = TextScaler.linear(2);
const _listName = 'Weekly groceries for the whole family';
const _milk = 'Milk and a bag of the seeded rye bread from the corner shop';

class _FakeSettingsBox extends Fake implements Box<Settings> {
  _FakeSettingsBox(this._settings);

  Settings _settings;

  @override
  Settings? get(dynamic key, {Settings? defaultValue}) => _settings;

  @override
  Future<void> put(dynamic key, Settings value) async => _settings = value;

  @override
  bool get isOpen => true;
}

ListModel _groceries() {
  final today = DateTime.now();
  return MockBox.createMockList(
    _listName,
    0,
    dueDate: today,
    hasDueTime: true,
    items: [
      TodoItem(
        text: _milk,
        priorityIndex: ItemPriority.high.index,
        tags: const ['dairy', 'weekly shop'],
        note: 'Two litres, the carton with the blue lid',
      ),
      for (var index = 1; index <= 9; index++)
        TodoItem(
          text: 'Completed item $index',
          isCompleted: true,
          order: index,
        ),
      TodoItem(text: 'Archived eggs', isArchived: true, order: 10),
      TodoItem(
        text: 'Wash the car',
        priorityIndex: ItemPriority.low.index,
        order: 11,
      ),
    ],
  );
}

void main() {
  late MockBox lists;

  void useSettings({
    bool onboardingDismissed = true,
    bool fabAnimation = false,
  }) {
    SettingsService.setTestInstance(
      _FakeSettingsBox(
        Settings(
          fabAnimation: fabAnimation,
          onboardingDismissed: onboardingDismissed,
        ),
      ),
    );
  }

  void useLists(List<ListModel> seed) {
    lists = MockBox();
    StorageService.setTestInstance(lists);
    for (final list in seed) {
      unawaited(lists.putList(list));
    }
  }

  setUp(() {
    useLists([_groceries()]);
    useSettings();
  });

  group('200 percent text on a 320 dp phone', () {
    testWidgets('home with lists', (tester) async {
      await _pumpPhone(tester, const HomeScreen());

      expect(find.text(_listName), findsOneWidget);
      _expectNoOverflow(tester, 'home with lists');
    });

    testWidgets('home keeps settings in the overflow menu', (tester) async {
      await _pumpPhone(tester, const HomeScreen());

      await tester.tap(find.byKey(const Key('homeOverflowButton')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('homeOverflowSettings')));
      await tester.pumpAndSettle();

      expect(find.byType(SettingsScreen), findsOneWidget);
    });

    testWidgets('home empty', (tester) async {
      useLists([]);

      await _pumpPhone(tester, const HomeScreen());

      expect(find.text('No lists yet...'), findsOneWidget);
      _expectNoOverflow(tester, 'home empty');
    });

    testWidgets('detail with items', (tester) async {
      await _pumpPhone(tester, const DetailScreen(listTitle: _listName));

      expect(find.textContaining('Milk and a bag'), findsOneWidget);
      _expectNoOverflow(tester, 'detail');
    });

    testWidgets('detail search results', (tester) async {
      await _pumpPhone(tester, const DetailScreen(listTitle: _listName));
      await tester.enterText(find.byKey(const Key('searchField')), 'milk');
      await tester.pumpAndSettle();

      expect(find.text('Completed item 1'), findsNothing);
      _expectNoOverflow(tester, 'detail search results');
    });

    testWidgets('detail inline editor', (tester) async {
      useLists([
        MockBox.createMockList(
          'Work',
          0,
          items: [TodoItem(text: 'Call back', note: 'About the invoice')],
        ),
      ]);

      await _pumpPhone(tester, const DetailScreen(listTitle: 'Work'));
      final tile = find
          .ancestor(of: find.text('Call back'), matching: find.byType(ListTile))
          .first;
      await tester.tap(
        find.descendant(
          of: tile,
          matching: find.byWidgetPredicate(
            (widget) => widget is PopupMenuButton<String>,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(PopupMenuItem<String>, 'Edit'));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.close), findsOneWidget);
      _expectNoOverflow(tester, 'detail editor');
    });

    testWidgets('archive with archived items', (tester) async {
      await _pumpPhone(tester, const ArchiveScreen(listTitle: _listName));

      expect(find.text('Archived eggs'), findsOneWidget);
      _expectNoOverflow(tester, 'archive');
    });

    testWidgets('first run', (tester) async {
      useLists([]);
      useSettings(onboardingDismissed: false);

      await _pumpPhone(tester, const HomeScreen());

      expect(find.text('Welcome to Pandoo'), findsOneWidget);
      _expectNoOverflow(tester, 'first run');
    });

    testWidgets('settings page', (tester) async {
      await _pumpPhone(tester, const SettingsScreen());

      expect(find.text('Export backup'), findsOneWidget);
      _expectNoOverflow(tester, 'settings');
    });

    testWidgets('about', (tester) async {
      await _pumpPhone(
        tester,
        const AboutScreen(versionOverride: '3.0.0 (15)'),
      );

      expect(find.text('Version 3.0.0 (15)'), findsOneWidget);
      _expectNoOverflow(tester, 'about');
    });

    testWidgets('startup error', (tester) async {
      await _pumpPhone(
        tester,
        StartupErrorScreen(
          diagnostics: 'HiveError: the box is corrupt',
          onRetry: () async => null,
          onReset: () async {},
        ),
      );

      expect(find.text('Retry'), findsOneWidget);
      _expectNoOverflow(tester, 'startup error');
    });

    testWidgets('agenda', (tester) async {
      await _pumpPhone(tester, const AgendaScreen());

      expect(find.text(_listName), findsOneWidget);
      _expectNoOverflow(tester, 'agenda');
    });

    testWidgets('tag list', (tester) async {
      await _pumpPhone(tester, const TagListScreen());

      expect(find.byKey(const Key('tagTile-dairy')), findsOneWidget);
      _expectNoOverflow(tester, 'tag list');
    });

    testWidgets('global search', (tester) async {
      await _pumpPhone(tester, const GlobalSearchScreen());
      await tester.enterText(
        find.byKey(const Key('globalSearchField')),
        'milk',
      );
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();

      expect(find.text('Show archived'), findsOneWidget);
      _expectNoOverflow(tester, 'global search');
    });
  });

  group('right to left', () {
    for (final locale in const [Locale('ar'), Locale('iw')]) {
      testWidgets('home mirrors in $locale', (tester) async {
        await _pumpPhone(tester, const HomeScreen(), locale: locale);

        expect(_direction(tester), TextDirection.rtl);
        final search = tester.getCenter(find.byKey(const Key('searchButton')));
        final theme = tester.getCenter(
          find.byKey(const Key('themeToggleButton')),
        );
        final overflow = tester.getCenter(
          find.byKey(const Key('homeOverflowButton')),
        );
        expect(search.dx, greaterThan(theme.dx));
        expect(theme.dx, greaterThan(overflow.dx));
        final card = tester.widget<Dismissible>(find.byType(Dismissible).first);
        expect(
          (card.background! as Container).alignment?.resolve(TextDirection.rtl),
          Alignment.centerRight,
        );
        _expectNoOverflow(tester, 'home in $locale');
      });

      testWidgets('detail mirrors in $locale', (tester) async {
        await _pumpPhone(
          tester,
          const DetailScreen(listTitle: _listName),
          locale: locale,
        );

        expect(_direction(tester), TextDirection.rtl);
        expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
        expect(find.byIcon(Icons.arrow_back), findsNothing);
        final row = tester.widget<Dismissible>(find.byType(Dismissible).first);
        expect(
          (row.background! as Container).alignment?.resolve(TextDirection.rtl),
          Alignment.centerLeft,
        );
        _expectNoOverflow(tester, 'detail in $locale');
      });
    }

    testWidgets('a row deletes on the mirrored swipe', (tester) async {
      await _pumpPhone(
        tester,
        const DetailScreen(listTitle: _listName),
        locale: const Locale('ar'),
      );

      // endToStart runs rightwards in RTL, the opposite of the LTR gesture.
      await tester.dragFrom(_firstRowStart(tester), const Offset(400, 0));
      await tester.pumpAndSettle();

      final items = StorageService().getList(_listName)!.items;
      expect(items.map((item) => item.text), isNot(contains(_milk)));
    });

    testWidgets('a row keeps its item on the LTR swipe', (tester) async {
      await _pumpPhone(
        tester,
        const DetailScreen(listTitle: _listName),
        locale: const Locale('ar'),
      );

      await tester.dragFrom(_firstRowStart(tester), const Offset(-400, 0));
      await tester.pumpAndSettle();

      final items = StorageService().getList(_listName)!.items;
      expect(items.map((item) => item.text), contains(_milk));
    });
  });
}

Future<void> _pumpPhone(
  WidgetTester tester,
  Widget home, {
  Locale? locale,
}) async {
  tester.view.physicalSize = _phone;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(textScaler: _textScaler),
        child: child ?? const SizedBox.shrink(),
      ),
      home: home,
    ),
  );
  await tester.pumpAndSettle();
}

/// A point inside the first item row, clear of the text that scales off screen.
Offset _firstRowStart(WidgetTester tester) {
  final row = tester.getRect(find.byType(ListTile).first);
  return Offset(row.center.dx, row.top + 20);
}

TextDirection _direction(WidgetTester tester) {
  return Directionality.of(tester.element(find.byType(Scaffold).first));
}

void _expectNoOverflow(WidgetTester tester, String screen) {
  final exception = tester.takeException();
  expect(exception, isNull, reason: '$screen overflowed');
}
