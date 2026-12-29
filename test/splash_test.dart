// شاشة البداية المتحرّكة: وقت ثابت، النصوص بالألماني، ومن بعد التطبيق.
import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/screens/splash/splash_screen.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> _start(WidgetTester tester, {double width = 360}) async {
  tester.view
    ..physicalSize = Size(width * 3, 2000)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  final progress = await makeController();
  await tester.pumpWidget(
    DeutschMasterApp(progress: progress, showSplash: true),
  );
  // الصور تتحمّل برّا الوقت الوهمي.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 500)),
  );
  await tester.pump();
}

void main() {
  final splash = find.byKey(const ValueKey('splash'));

  testWidgets('اللوغو والاسم والجملة، ومن بعد التطبيق', (tester) async {
    await _start(tester);
    expect(splash, findsOneWidget);
    expect(find.byType(AppNavBar), findsNothing);
    await tester.pump(SplashScreen.duration ~/ 2);
    expect(find.text('Lerne Deutsch'), findsOneWidget);
    expect(find.bySemanticsLabel('Deutsch Master'), findsOneWidget);
    await tester.pumpAndSettle();
    expect(splash, findsNothing);
    expect(find.byType(AppNavBar), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('حركة منقّصة: بلا حركة ووقت أقصر', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _start(tester, width: 320);
    expect(find.text('Lerne Deutsch'), findsOneWidget);
    await tester.pump(SplashScreen.reducedDuration);
    await tester.pumpAndSettle();
    expect(splash, findsNothing);
    expect(find.byType(AppNavBar), findsOneWidget);
  });
}
