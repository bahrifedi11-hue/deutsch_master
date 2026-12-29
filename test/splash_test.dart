// المقدّمة المتحرّكة: كاملة في أوّل فتحة، قصيرة من بعد، «تخطَّ» ديما،
// وتتطفى من «حسابي».
import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/screens/splash/journey_intro.dart';
import 'package:deutsch_master/screens/splash/splash_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const _seen = {'intro.seen': true};

Future<ProgressController> _start(
  WidgetTester tester, {
  Map<String, Object> saved = const {},
  double width = 360,
}) async {
  tester.view
    ..physicalSize = Size(width * 3, 2000)
    ..devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  // ترجمة المحتوى تتحمّل برّا الوقت الوهمي.
  final progress = (await tester.runAsync(() => makeController(saved)))!;
  await tester.pumpWidget(
    DeutschMasterApp(progress: progress, showSplash: true),
  );
  // الصور تتحمّل برّا الوقت الوهمي.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 500)),
  );
  await tester.pump();
  return progress;
}

/// يعدّي الوقت بخطوات صغار حتى توفى المقدّمة، ويرجّع قدّاش خذات.
Future<Duration> _untilGone(WidgetTester tester) async {
  const step = Duration(milliseconds: 50);
  var time = Duration.zero;
  while (find.byKey(const ValueKey('splash')).evaluate().isNotEmpty) {
    await tester.pump(step);
    time += step;
    expect(time, lessThan(const Duration(seconds: 6)));
  }
  return time;
}

void main() {
  final splash = find.byKey(const ValueKey('splash'));
  final skip = find.byKey(const ValueKey('intro-skip'));
  final journey = find.byType(JourneyIntro);

  testWidgets('أوّل فتحة: الرحلة ومن بعد اللوغو، قرابة 3 ثواني', (
    tester,
  ) async {
    final progress = await _start(tester);
    expect(journey, findsOneWidget);
    expect(find.text('تونس'), findsOneWidget);
    expect(find.text('ألمانيا'), findsOneWidget);
    expect(find.text('Lerne Deutsch'), findsOneWidget);
    expect(find.byType(AppNavBar), findsNothing);
    await tester.pump(const Duration(milliseconds: 2500));
    expect(find.bySemanticsLabel('Deutsch Master'), findsOneWidget);
    final time = await _untilGone(tester);
    expect(time.inMilliseconds, inInclusiveRange(400, 800));
    expect(find.byType(AppNavBar), findsOneWidget);
    expect(progress.introSeen, isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('الفتحات الجاية: ثانية وحدة، بلا رحلة', (tester) async {
    await _start(tester, saved: _seen);
    expect(splash, findsOneWidget);
    expect(journey, findsNothing);
    expect(skip, findsOneWidget);
    final time = await _untilGone(tester);
    expect(time.inMilliseconds, inInclusiveRange(900, 1300));
    expect(find.byType(AppNavBar), findsOneWidget);
  });

  testWidgets('«تخطَّ» يدخل للتطبيق في الحين، والرحلة ما تتعاودش', (
    tester,
  ) async {
    final progress = await _start(tester);
    await tester.pump(const Duration(milliseconds: 300));
    await tester.tap(skip);
    final time = await _untilGone(tester);
    expect(time, lessThan(const Duration(milliseconds: 500)));
    expect(find.byType(AppNavBar), findsOneWidget);
    expect(progress.introSeen, isTrue);
  });

  testWidgets('مطفية: التطبيق في الحين', (tester) async {
    await _start(tester, saved: {'settings.intro': false});
    expect(splash, findsNothing);
    expect(find.byType(AppNavBar), findsOneWidget);
  });

  testWidgets('تتطفى من «حسابي»، والشاشة تقعد في بلاصتها', (tester) async {
    final progress = await _start(tester, saved: _seen);
    await tester.pumpAndSettle();
    await tester.tap(find.text('حسابي').last);
    await tester.pumpAndSettle();
    final toggle = find.byKey(const ValueKey('intro-switch'));
    await scrollTo(tester, toggle);
    await tapVisible(tester, toggle);
    expect(progress.introEnabled, isFalse);
    expect(toggle, findsOneWidget);
    expect(splash, findsNothing);
  });

  for (final language in AppLanguage.values) {
    testWidgets('بلغة الشرح: ${language.code}', (tester) async {
      useOpenLanguages(AppLanguage.values.toSet());
      await _start(
        tester,
        saved: {'settings.explanationLanguage': language.code},
        width: 320,
      );
      final (tunis, germany, label) = switch (language) {
        AppLanguage.arabic => ('تونس', 'ألمانيا', 'تخطَّ'),
        AppLanguage.french => ('Tunisie', 'Allemagne', 'Passer'),
        AppLanguage.english => ('Tunisia', 'Germany', 'Skip'),
      };
      for (final text in [tunis, germany, label]) {
        expect(find.text(text), findsOneWidget);
      }
      // تونس في الجنوب، حتى كي الواجهة من اليمين.
      expect(
        tester.getCenter(find.text(tunis)).dy,
        greaterThan(tester.getCenter(find.text(germany)).dy),
      );
      await _untilGone(tester);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('حركة منقّصة: بلا رحلة ووقت أقصر', (tester) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _start(tester, width: 320);
    expect(journey, findsNothing);
    expect(find.text('Lerne Deutsch'), findsOneWidget);
    await tester.pump(SplashScreen.reducedDuration);
    await tester.pumpAndSettle();
    expect(splash, findsNothing);
    expect(find.byType(AppNavBar), findsOneWidget);
  });
}
