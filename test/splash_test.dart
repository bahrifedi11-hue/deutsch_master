// المقدّمة: الفيديو في كل فتحة، بلا صوت. كي ما يخدمش: الرحلة كاملة في أوّل
// فتحة وبعد تحديث كبير، وقصيرة من بعد. «تخطَّ» ديما، تتطفى من «حسابي»،
// وتتعاود من «حول التطبيق».
import 'dart:async';
import 'dart:io';

import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/app_version.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/screens/splash/journey_intro.dart';
import 'package:deutsch_master/screens/splash/splash_screen.dart';
import 'package:deutsch_master/services/intro_video.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const _seen = {'intro.release': appRelease};

class _FakeVideo implements IntroVideo {
  final ended = Completer<void>();
  bool? sound;
  bool disposed = false;

  @override
  Size size = const Size(720, 1280);

  @override
  Widget build() => const SizedBox.expand(key: ValueKey('video'));

  @override
  Future<void> play({required bool sound}) {
    this.sound = sound;
    return ended.future;
  }

  @override
  Future<void> dispose() async => disposed = true;
}

_FakeVideo _useVideo() {
  final video = _FakeVideo();
  SplashScreen.loadVideo = () async => video;
  return video;
}

Future<void> _openAbout(WidgetTester tester) async {
  await tester.pumpAndSettle();
  await tester.tap(find.text('حسابي').last);
  await tester.pumpAndSettle();
  await scrollTo(tester, find.byKey(const ValueKey('about-open')));
  await tapVisible(tester, find.byKey(const ValueKey('about-open')));
  await tester.pumpAndSettle();
}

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
    expect(time, lessThan(const Duration(seconds: 7)));
  }
  return time;
}

void main() {
  // بلا فيديو: الرحلة، حتى كي intro.mp4 يتزاد من بعد.
  setUp(() => SplashScreen.loadVideo = () async => null);

  final splash = find.byKey(const ValueKey('splash'));
  final skip = find.byKey(const ValueKey('intro-skip'));
  final journey = find.byType(JourneyIntro);

  testWidgets('أوّل فتحة: الرحلة ومن بعد اللوغو، قرابة 5 ثواني', (
    tester,
  ) async {
    final progress = await _start(tester);
    expect(journey, findsOneWidget);
    expect(find.text('تونس'), findsOneWidget);
    expect(find.text('ألمانيا'), findsOneWidget);
    expect(find.text('Lerne Deutsch'), findsOneWidget);
    expect(find.byType(AppNavBar), findsNothing);
    await tester.pump(const Duration(milliseconds: 4500));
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

  testWidgets('تحديث كبير: المقدّمة الكاملة ترجع مرّة', (tester) async {
    final progress = await _start(tester, saved: {'intro.release': '0.9'});
    expect(journey, findsOneWidget);
    await _untilGone(tester);
    expect(progress.introSeen, isTrue);
  });

  test('appRelease = الرقمين الأوائل من version في pubspec.yaml', () {
    final version = RegExp(
      r'^version: (\d+\.\d+)\.',
      multiLine: true,
    ).firstMatch(File('pubspec.yaml').readAsStringSync())![1];
    expect(appRelease, version);
  });

  testWidgets('الرحلة تعبّي الشاشة، واللوغو على عرضها', (tester) async {
    await _start(tester);
    final screen = tester.getSize(splash);
    expect(tester.getSize(journey), screen);
    await tester.pump(const Duration(milliseconds: 4600));
    final logo = tester.getSize(
      find.descendant(of: splash, matching: find.byType(Image)).last,
    );
    expect(logo.width, greaterThan(screen.width * 0.85));
    await _untilGone(tester);
  });

  testWidgets('«شاهد المقدّمة» تعاودها كاملة وترجع لـ«حول التطبيق»', (
    tester,
  ) async {
    await _start(tester, saved: {'settings.intro': false});
    await _openAbout(tester);
    final watch = find.byKey(const ValueKey('about-intro'));
    for (final skipIt in [false, true]) {
      await tester.tap(watch);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(journey, findsOneWidget);
      if (skipIt) await tester.tap(skip);
      final time = await _untilGone(tester);
      expect(time.inMilliseconds, skipIt ? lessThan(600) : greaterThan(4000));
      expect(watch.hitTestable(), findsOneWidget);
    }
    // زرّ الرجوع وسطها يرجّع لنفس الصفحة، وما يسكّرهاش.
    await tester.tap(watch);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 4600));
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(watch.hitTestable(), findsOneWidget);
  });

  testWidgets('الفيديو في كل فتحة، بلا صوت، ومن بعد التطبيق في الحين', (
    tester,
  ) async {
    for (final saved in [const <String, Object>{}, _seen, _seen]) {
      final video = _useVideo();
      final progress = await _start(tester, saved: saved);
      expect(find.byKey(const ValueKey('video')), findsOneWidget);
      expect(journey, findsNothing);
      expect(skip.hitTestable(), findsOneWidget);
      expect(video.sound, isFalse);
      expect(find.byType(AppNavBar), findsNothing);
      video.ended.complete();
      expect(await _untilGone(tester), lessThan(const Duration(seconds: 1)));
      expect(find.byType(AppNavBar), findsOneWidget);
      expect(progress.introSeen, isTrue);
      await tester.pumpWidget(const SizedBox());
      expect(video.disposed, isTrue);
    }
  });

  testWidgets('«تخطَّ» يخدم حتى والفيديو يتحمّل', (tester) async {
    final loading = Completer<IntroVideo?>();
    SplashScreen.loadVideo = () => loading.future;
    await _start(tester, saved: _seen);
    expect(find.byKey(const ValueKey('video')), findsNothing);
    expect(skip.hitTestable(), findsOneWidget);
    await tester.tap(skip);
    expect(await _untilGone(tester), lessThan(const Duration(seconds: 1)));
    expect(find.byType(AppNavBar), findsOneWidget);
    // وصل بعد ما تخطّاه: يتسكّر وما يتشغّلش.
    final late = _FakeVideo();
    loading.complete(late);
    await tester.pump();
    expect(late.disposed, isTrue);
    expect(late.sound, isNull);
  });

  for (final (name, screen, padding) in [
    ('20:9', const Size(360, 820), const EdgeInsets.fromLTRB(0, 34, 0, 48)),
    ('قصيرة', const Size(320, 568), const EdgeInsets.only(top: 24)),
    ('تابلات', const Size(800, 1280), const EdgeInsets.only(top: 24)),
    ('بالعرض', const Size(740, 360), const EdgeInsets.only(top: 24)),
  ]) {
    testWidgets('الفيديو كامل و«تخطَّ» ما يغطّيهش: $name', (tester) async {
      for (final size in const [
        Size(720, 1280),
        Size(1080, 2400),
        Size(1920, 1080),
      ]) {
        final video = _useVideo()..size = size;
        await _start(tester);
        tester.platformDispatcher.textScaleFactorTestValue = 1.5;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        tester.view
          ..physicalSize = screen * 3
          ..padding = FakeViewPadding(
            top: padding.top * 3,
            bottom: padding.bottom * 3,
          );
        await tester.pump();
        await tester.pump();
        final shown = tester.getRect(find.byKey(const ValueKey('video')));
        final area = padding.deflateRect(Offset.zero & screen);
        expect(area.expandToInclude(shown), area, reason: '$size: مقصوص');
        expect(shown.width / shown.height, closeTo(size.aspectRatio, 0.01));
        expect(shown.overlaps(tester.getRect(skip)), isFalse, reason: '$size');
        // كبير قدّ ما تسمح الشاشة: العرض ولا الارتفاع معبّي.
        final top = tester.getRect(skip).bottom;
        expect(
          (shown.width - area.width).abs() < 1 ||
              (shown.height - (area.bottom - top)).abs() < 1,
          isTrue,
          reason: '$size: $shown',
        );
        video.ended.complete();
        await tester.pumpAndSettle();
        await tester.pumpWidget(const SizedBox());
      }
    });
  }

  testWidgets('فيديو يتعطّل: الرحلة كاملة بلاصتو، موش شاشة فارغة', (
    tester,
  ) async {
    final video = _useVideo();
    await _start(tester);
    video.ended.completeError(StateError('codec'));
    await tester.pump();
    await tester.pump();
    expect(find.byKey(const ValueKey('video')), findsNothing);
    expect(journey, findsOneWidget);
    expect(video.disposed, isTrue);
    expect((await _untilGone(tester)).inMilliseconds, greaterThan(4000));
    expect(find.byType(AppNavBar), findsOneWidget);
  });

  testWidgets('«شاهد المقدّمة» بلا intro.mp4 وبحركة منقّصة: الأنيميشن الكامل', (
    tester,
  ) async {
    tester.platformDispatcher.accessibilityFeaturesTestValue =
        const FakeAccessibilityFeatures(disableAnimations: true);
    addTearDown(tester.platformDispatcher.clearAccessibilityFeaturesTestValue);
    await _start(tester, saved: _seen);
    await tester.pump(SplashScreen.reducedDuration);
    await _openAbout(tester);
    // القراءة الحقيقية من ملفات التطبيق، موش الوهمية.
    if (!File(IntroVideo.asset).existsSync()) {
      expect(await tester.runAsync(IntroVideo.load), isNull);
    }
    await tester.tap(find.byKey(const ValueKey('about-intro')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(journey, findsOneWidget);
    expect((await _untilGone(tester)).inMilliseconds, greaterThan(4000));
  });

  testWidgets('الفيديو يتخطّى، وكي المقدّمة مطفية ما يتحمّلش', (tester) async {
    _useVideo();
    await _start(tester);
    await tester.tap(skip);
    expect(await _untilGone(tester), lessThan(const Duration(seconds: 1)));
    await tester.pumpWidget(const SizedBox());
    SplashScreen.loadVideo = () => fail('ما يلزمش يتحمّل');
    await _start(tester, saved: {..._seen, 'settings.intro': false});
    expect(find.byType(AppNavBar), findsOneWidget);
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
    expect(find.text('شغّل المقدّمة عند الفتح'), findsOneWidget);
    expect(progress.introEnabled, isTrue);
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
