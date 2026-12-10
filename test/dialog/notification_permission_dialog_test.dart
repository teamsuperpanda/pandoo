import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/notification_permission_dialog.dart';

import '../helpers/widget_wrapper.dart';

void main() {
  group('NotificationPermissionDialog', () {
    testWidgets('explains why and offers to turn notifications on', (
      tester,
    ) async {
      await tester.pumpWidget(
        wrapWithMaterialApp(const NotificationPermissionDialog()),
      );
      await tester.pumpAndSettle();

      expect(find.text('Turn on due date reminders'), findsOneWidget);
      expect(
        find.text(
          'Pandoo can remind you when an item with a due time is due. '
          'Reminders stay on this device.',
        ),
        findsOneWidget,
      );
      expect(find.text('Turn on notifications'), findsOneWidget);
    });

    Future<bool?> openAndTap(WidgetTester tester, String label) async {
      bool? result;
      await tester.pumpWidget(
        wrapWithMaterialApp(
          Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                result = await showDialog<bool>(
                  context: context,
                  builder: (context) => const NotificationPermissionDialog(),
                );
              },
              child: const Text('Open'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      return result;
    }

    testWidgets('returns true when the user turns them on', (tester) async {
      expect(await openAndTap(tester, 'Turn on notifications'), isTrue);
    });

    testWidgets('returns false when the user declines', (tester) async {
      expect(await openAndTap(tester, 'Cancel'), isFalse);
    });
  });
}
