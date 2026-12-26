import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/widgets/shared/due_date_text.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  group('DueDateDayBuilder', () {
    testWidgets('rebuilds a due-date colour when the local day changes', (
      tester,
    ) async {
      var now = DateTime(2026, 12, 9, 23, 59, 59, 500);
      final due = DateTime(2026, 12, 10, 12);
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) {
              final colors = Theme.of(context).colorScheme;
              return DueDateDayBuilder(
                dueDate: due,
                hasTime: false,
                now: () => now,
                builder: (context, current) => Text(
                  'due',
                  key: const Key('dueLabel'),
                  style: TextStyle(
                    color: dueDateColor(
                      colors,
                      due,
                      hasTime: false,
                      now: current,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      );
      final colors = Theme.of(
        tester.element(find.byKey(const Key('dueLabel'))),
      ).colorScheme;
      expect(
        tester.widget<Text>(find.byKey(const Key('dueLabel'))).style?.color,
        colors.onSurfaceVariant,
      );

      now = DateTime(2026, 12, 10, 0, 0, 1);
      await tester.pump(const Duration(milliseconds: 600));

      expect(
        tester.widget<Text>(find.byKey(const Key('dueLabel'))).style?.color,
        colors.primary,
      );
    });

    testWidgets('cancels its timer on dispose', (tester) async {
      final now = DateTime(2026, 12, 9, 23, 59, 59, 500);
      await tester.pumpWidget(
        wrapWithMaterialApp(
          DueDateDayBuilder(
            dueDate: DateTime(2026, 12, 10),
            hasTime: false,
            now: () => now,
            builder: (context, current) => const Text('due'),
          ),
        ),
      );

      await tester.pumpWidget(const SizedBox());

      expect(tester.takeException(), isNull);
    });
  });
}
