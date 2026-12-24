import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/models/list_model.dart';
import 'package:pandoo/screens/agenda_screen.dart';
import 'package:pandoo/screens/detail.dart';
import 'package:pandoo/services/ics_export.dart';
import 'package:pandoo/services/storage_service.dart';
import 'package:pandoo/widgets/empty/empty_states.dart';

import '../helpers/widget_wrapper.dart';
import '../widgets/helpers/mock_box.dart';

void main() {
  group('AgendaScreen', () {
    final now = DateTime(2026, 12, 10, 9);
    late MockBox mockBox;

    setUp(() {
      mockBox = MockBox();
      StorageService.setTestInstance(mockBox);
    });

    Future<void> pumpAgenda(WidgetTester tester) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(AgendaScreen(clock: () => now)),
      );
      await tester.pumpAndSettle();
    }

    Future<void> openUpcoming(WidgetTester tester) async {
      await tester.tap(find.text('Upcoming'));
      await tester.pumpAndSettle();
    }

    testWidgets('the Today tab lists every open item due today with its list', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
            TodoItem(
              text: 'Bread',
              dueDate: DateTime(2026, 12, 10),
              isCompleted: true,
            ),
            TodoItem(
              text: 'Eggs',
              dueDate: DateTime(2026, 12, 10),
              isArchived: true,
            ),
            TodoItem(text: 'Butter', dueDate: DateTime(2026, 12, 11)),
          ],
        ),
      );
      await mockBox.putList(
        MockBox.createMockList(
          'Chores',
          1,
          items: [
            TodoItem(
              id: 'milk',
              text: 'Vacuum',
              dueDate: DateTime(2026, 12, 10),
            ),
          ],
        ),
      );

      await pumpAgenda(tester);

      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Vacuum'), findsOneWidget);
      expect(find.text('Groceries'), findsOneWidget);
      expect(find.text('Chores'), findsOneWidget);
      expect(find.text('Bread'), findsNothing);
      expect(find.text('Eggs'), findsNothing);
      expect(find.text('Butter'), findsNothing);
    });

    testWidgets('two lists holding one item id get distinct row keys', (
      tester,
    ) async {
      final groceries = MockBox.createMockList(
        'Groceries',
        0,
        items: [
          TodoItem(id: 'shared', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
        ],
      );
      final chores = MockBox.createMockList(
        'Chores',
        1,
        items: [
          TodoItem(
            id: 'shared',
            text: 'Vacuum',
            dueDate: DateTime(2026, 12, 10),
          ),
        ],
      );
      await mockBox.putList(groceries);
      await mockBox.putList(chores);

      await pumpAgenda(tester);

      expect(
        find.byKey(Key('agendaItem-${groceries.id}-shared')),
        findsOneWidget,
      );
      expect(find.byKey(Key('agendaItem-${chores.id}-shared')), findsOneWidget);
    });

    testWidgets('a resume after midnight rebuilds on the new day', (
      tester,
    ) async {
      var day = DateTime(2026, 12, 10, 9);
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [TodoItem(text: 'Milk', dueDate: DateTime(2026, 12, 10))],
        ),
      );

      await tester.pumpWidget(
        wrapWithMaterialApp(AgendaScreen(clock: () => day)),
      );
      await tester.pumpAndSettle();
      expect(find.text('Milk'), findsOneWidget);

      day = DateTime(2026, 12, 11, 9);
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      expect(find.text('Milk'), findsNothing);
      expect(find.byKey(const Key('agendaEmptyToday')), findsOneWidget);
    });

    testWidgets('the Today tab shows an empty state when nothing is due', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [TodoItem(text: 'Butter', dueDate: DateTime(2026, 12, 11))],
        ),
      );

      await pumpAgenda(tester);

      expect(find.byKey(const Key('agendaEmptyToday')), findsOneWidget);
      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('Nothing due today'), findsOneWidget);
      expect(find.byType(ListTile), findsNothing);
    });

    testWidgets('the Upcoming tab groups the next 7 days by day', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 11)),
            TodoItem(
              id: 'bread',
              text: 'Bread',
              dueDate: DateTime(2026, 12, 13),
            ),
            TodoItem(id: 'eggs', text: 'Eggs', dueDate: DateTime(2026, 12, 10)),
            TodoItem(id: 'jam', text: 'Jam', dueDate: DateTime(2026, 12, 18)),
          ],
        ),
      );

      await pumpAgenda(tester);
      await openUpcoming(tester);

      expect(find.byKey(const Key('agendaDay-2026-12-11')), findsOneWidget);
      expect(find.byKey(const Key('agendaDay-2026-12-13')), findsOneWidget);
      expect(find.text('Milk'), findsOneWidget);
      expect(find.text('Bread'), findsOneWidget);
      expect(find.text('Eggs'), findsNothing);
      expect(find.text('Jam'), findsNothing);
    });

    testWidgets('the Upcoming tab shows an empty state when nothing is ahead', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [TodoItem(text: 'Milk', dueDate: DateTime(2026, 12, 10))],
        ),
      );

      await pumpAgenda(tester);
      await openUpcoming(tester);

      expect(find.byKey(const Key('agendaEmptyUpcoming')), findsOneWidget);
      expect(find.byType(EmptyState), findsOneWidget);
      expect(find.text('No upcoming items'), findsOneWidget);
    });

    testWidgets('tapping an item opens its list', (tester) async {
      final groceries = MockBox.createMockList(
        'Groceries',
        0,
        items: [
          TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
        ],
      );
      await mockBox.putList(groceries);

      await pumpAgenda(tester);
      await tester.tap(find.byKey(Key('agendaItem-${groceries.id}-milk')));
      await tester.pumpAndSettle();

      expect(find.byType(DetailScreen), findsOneWidget);
    });

    testWidgets('the export action shares a calendar of every dated item', (
      tester,
    ) async {
      await mockBox.putList(
        MockBox.createMockList(
          'Groceries',
          0,
          items: [
            TodoItem(id: 'milk', text: 'Milk', dueDate: DateTime(2026, 12, 10)),
            TodoItem(id: 'eggs', text: 'Eggs', dueDate: DateTime(2026, 12, 12)),
          ],
        ),
      );
      final directory = Directory.systemTemp.createTempSync('pandoo_agenda_');
      addTearDown(() => directory.deleteSync(recursive: true));
      final file = File('${directory.path}/pandoo-calendar-2026-12-10.ics');
      final exported = <Iterable<ListModel>>[];
      final shared = <File>[];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          AgendaScreen(
            clock: () => now,
            exportIcs: (lists) async {
              exported.add(lists);
              file.writeAsStringSync(buildIcsCalendar(lists, now: now));
              return file;
            },
            shareIcs: (file) async => shared.add(file),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('exportCalendar')));
      await tester.pumpAndSettle();

      expect(exported.single.map((list) => list.name), ['Groceries']);
      expect(shared, [file]);
      expect(file.readAsStringSync(), contains('UID:milk@pandoo'));
      expect(file.readAsStringSync(), contains('UID:eggs@pandoo'));
      expect(find.text('Saved to ${file.path}'), findsOneWidget);
    });

    testWidgets('a failed export reports it instead of sharing', (
      tester,
    ) async {
      final shared = <File>[];

      await tester.pumpWidget(
        wrapWithMaterialApp(
          AgendaScreen(
            clock: () => now,
            exportIcs: (lists) => throw StateError('write failed'),
            shareIcs: (file) async => shared.add(file),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('exportCalendar')));
      await tester.pumpAndSettle();

      expect(shared, isEmpty);
      expect(
        find.text('The file could not be written. Try again.'),
        findsOneWidget,
      );
    });
  });
}
