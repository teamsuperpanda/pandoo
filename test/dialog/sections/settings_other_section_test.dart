import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pandoo/dialog/settings/settings_other_section.dart';

import '../../helpers/widget_wrapper.dart';

void main() {
  testWidgets('toggles the add button animation', (tester) async {
    bool? animated;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsOtherSection(
            fabAnimation: false,
            onFabAnimationChanged: (value) => animated = value,
            hapticsEnabled: true,
            onHapticsChanged: (_) {},
            onOpenNotifications: () {},
            onOpenWhatsNew: () {},
            onOpenAbout: () {},
          ),
        ),
      ),
    );

    expect(find.text('Animation'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(SwitchListTile, 'Animation'));
    await tester.pump();

    expect(animated, isTrue);
  });

  testWidgets('toggles haptic feedback', (tester) async {
    bool? enabled;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsOtherSection(
            fabAnimation: true,
            onFabAnimationChanged: (_) {},
            hapticsEnabled: true,
            onHapticsChanged: (value) => enabled = value,
            onOpenNotifications: () {},
            onOpenWhatsNew: () {},
            onOpenAbout: () {},
          ),
        ),
      ),
    );

    expect(find.text('Haptic feedback'), findsNWidgets(2));

    await tester.tap(find.widgetWithText(SwitchListTile, 'Haptic feedback'));
    await tester.pump();

    expect(enabled, isFalse);
  });

  testWidgets('opens About', (tester) async {
    var opened = 0;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsOtherSection(
            fabAnimation: true,
            onFabAnimationChanged: (_) {},
            hapticsEnabled: true,
            onHapticsChanged: (_) {},
            onOpenNotifications: () {},
            onOpenWhatsNew: () {},
            onOpenAbout: () => opened++,
          ),
        ),
      ),
    );

    await tester.tap(find.text('About'));
    await tester.pump();

    expect(opened, 1);
    expect(
      tester
          .widget<SwitchListTile>(
            find.widgetWithText(SwitchListTile, 'Animation'),
          )
          .value,
      isTrue,
    );
  });

  testWidgets("opens What's new", (tester) async {
    var opened = 0;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsOtherSection(
            fabAnimation: true,
            onFabAnimationChanged: (_) {},
            hapticsEnabled: true,
            onHapticsChanged: (_) {},
            onOpenNotifications: () {},
            onOpenWhatsNew: () => opened++,
            onOpenAbout: () {},
          ),
        ),
      ),
    );

    await tester.tap(find.text("What's new"));
    await tester.pump();

    expect(opened, 1);
  });

  testWidgets('offers the reminder prompt', (tester) async {
    var opened = 0;

    await tester.pumpWidget(
      wrapWithMaterialApp(
        Scaffold(
          body: SettingsOtherSection(
            fabAnimation: true,
            onFabAnimationChanged: (_) {},
            hapticsEnabled: true,
            onHapticsChanged: (_) {},
            onOpenNotifications: () => opened++,
            onOpenWhatsNew: () {},
            onOpenAbout: () {},
          ),
        ),
      ),
    );

    await tester.tap(find.text('Turn on due date reminders'));
    await tester.pump();

    expect(opened, 1);
    expect(find.byIcon(Icons.notifications_active_outlined), findsOneWidget);
    expect(find.byIcon(Icons.notifications_outlined), findsNothing);
  });
}
