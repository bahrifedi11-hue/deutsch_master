// صور الشاشات للمراجعة وقت تبديل التصميم (بلا هاتف)، بالعربية والفرنسية.
//
//   flutter test tool/design_preview_test.dart
//   flutter test tool/design_preview_test.dart --plain-name home
//
// يكتب: build/preview/*.png (ما يدخلش لـ git).
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/comeback.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/screens/comeback/comeback_screen.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/screens/journey/journey_arrival_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/motivation/mistakes_screen.dart';
import 'package:deutsch_master/screens/onboarding/onboarding_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_screen.dart';
import 'package:deutsch_master/screens/lesson/quiz_screen.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/listening/listening_screen.dart';
import 'package:deutsch_master/screens/profile/about_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/reading/reading_screen.dart';
import 'package:deutsch_master/screens/subscription/paywall_screen.dart';
import 'package:deutsch_master/screens/vocabulary/review_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/screens/vocabulary/word_match_screen.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/helpers.dart';
import '../test/subscription_test.dart' show FakeStore;

/// طالب في A1 بنشاط أسبوعين (مثال).
final _student = <String, Object>{
  'placement.level': 'A1',
  'progress.completed_lessons': ['a1-01-numbers', 'a1-02-present-regular'],
  'progress.completed_on': jsonEncode({
    'a1-01-numbers': '2026-12-02',
    'a1-02-present-regular': '2026-12-03',
  }),
  'progress.level_started': jsonEncode({'A1': '2026-12-01'}),
  'account.offer_dismissed': true,
  'reminders.offer_dismissed': true,
  'motivation': jsonEncode({
    'xp': {'2026-12-01': 60, '2026-12-02': 125, '2026-12-03': 90},
    'active': ['2026-12-01', '2026-12-02', '2026-12-03'],
    'badges': {'first-lesson': '2026-12-02'},
    'tallies': {
      '2026-12-02': {
        'grammar': [15, 18],
        'listening': [4, 9],
      },
    },
  }),
};

Future<void> _font(String family, Iterable<Future<ByteData>> fonts) {
  final loader = FontLoader(family);
  fonts.forEach(loader.addFont);
  return loader.load();
}

Future<void> shoot(WidgetTester tester, String name) async {
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 200)),
  );
  await tester.pump();
  // ignore: invalid_use_of_protected_member
  final layer = tester.binding.renderViews.first.layer! as OffsetLayer;
  await tester.runAsync(() async {
    final image = await layer.toImage(
      Offset.zero & tester.view.physicalSize,
      pixelRatio: 0.5,
    );
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    File('build/preview/$name.png')
      ..parent.createSync(recursive: true)
      ..writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

void _shot(String name, Future<void> Function(WidgetTester) body) =>
    testWidgets(name, (tester) async {
      debugDisableShadows = false;
      try {
        await body(tester);
      } finally {
        debugDisableShadows = true;
      }
    });

Future<ProgressController> _open(
  WidgetTester tester, {
  Map<String, Object>? saved,
  bool onboarded = true,
  AppLanguage language = AppLanguage.arabic,
  FakeAuth? auth,
  FakeStore? store,
}) async {
  final c = await pumpApp(
    tester,
    saved ?? _student,
    onboarded,
    auth,
    null,
    null,
    null,
    null,
    store,
  );
  // هاتف 360×800 بشريط فوقاني.
  tester.view
    ..physicalSize = const Size(1080, 2400)
    ..padding = const FakeViewPadding(top: 84);
  if (language != AppLanguage.arabic) {
    useOpenLanguages({language});
    // ملفات الترجمة تتحمّل برّا الوقت الوهمي.
    await tester.runAsync(() => c.setLanguage(language));
  }
  await tester.pumpAndSettle();
  return c;
}

void main() {
  setUpAll(() async {
    await _font('Tajawal', [
      for (final f in Directory('assets/fonts').listSync().whereType<File>())
        if (f.path.endsWith('.ttf'))
          Future.value(ByteData.sublistView(f.readAsBytesSync())),
    ]);
    await _font('MaterialIcons', [
      rootBundle.load('fonts/MaterialIcons-Regular.otf'),
    ]);
  });

  for (final language in [AppLanguage.arabic, AppLanguage.french]) {
    final code = language.code;
    _shot('tabs-$code', (tester) async {
      await _open(tester, language: language);
      final tabs = tester.widget<AppNavBar>(find.byType(AppNavBar)).items;
      for (final (i, tab) in tabs.indexed) {
        await tester.tap(
          find.descendant(
            of: find.byType(AppNavBar),
            matching: find.text(tab.label),
          ),
        );
        await tester.pumpAndSettle();
        await shoot(tester, 'tab$i-$code');
        await tester.drag(
          find.byType(Scrollable).hitTestable().first,
          const Offset(0, -620),
        );
        await tester.pumpAndSettle();
        await shoot(tester, 'tab$i-$code-b');
      }
    });

    _shot('start-$code', (tester) async {
      final auth = FakeAuth();
      await _open(tester, language: language, auth: auth);
      final context = tester.element(find.byType(AppNavBar));
      unawaited(AccountScreen.open(context));
      await tester.pumpAndSettle();
      await shoot(tester, 'account-$code');
      Navigator.of(context).pop();
      await tester.pumpAndSettle();
      unawaited(
        Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const OnboardingScreen()),
        ),
      );
      await tester.pumpAndSettle();
      for (var i = 0; i < 5; i++) {
        await shoot(tester, 'start$i-$code');
        if (i == 4) break;
        await tester.tap(find.byKey(const ValueKey('onboarding-next')));
        await tester.pumpAndSettle();
      }
    });
  }

  for (final language in AppLanguage.values) {
    _shot('gates-${language.code}', (tester) async {
      ExamScreen.createSpeaker = FakeSpeaker.new;
      addTearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);
      final code = language.code;
      await _open(tester, language: language);
      final context = tester.element(find.byType(AppNavBar));
      unawaited(PlacementScreen.open(context));
      await tester.pumpAndSettle();
      await shoot(tester, 'placement-$code');
      Navigator.of(context).pop();
      await tester.pumpAndSettle();
      unawaited(ComebackScreen.openPreview(context, 30));
      await tester.pumpAndSettle();
      await shoot(tester, 'comeback0-$code');
      await tester.tap(find.byKey(const ValueKey('comeback-start')));
      await tester.pumpAndSettle();
      for (var i = 0; i < comebackQuestionCount; i++) {
        // 5 من 12: مراجعة، موش نزول.
        tester.widget<ExerciseView>(find.byType(ExerciseView)).onDone(i < 5);
        await tester.pumpAndSettle();
      }
      await shoot(tester, 'comeback1-$code');
    });
  }

  // الدروس والمهارات (المرحلة 7).
  for (final language in [AppLanguage.arabic, AppLanguage.french]) {
    _shot('skills-${language.code}', (tester) async {
      useFakeSpeakButtons();
      final c = await _open(tester, language: language);
      final context = tester.element(find.byType(AppNavBar));
      c.developerMode = true;
      await tester.pumpAndSettle();
      await tester.runAsync(c.refreshContent);
      await tester.pumpAndSettle();
      final level = c.levelDefinitions[1];
      final lesson = level.lessons.first;
      final part = c.writingParts('A1').last;
      final screens = <String, Future<void> Function()>{
        'lesson': () => LessonScreen.open(context, lesson),
        'grammar': () =>
            StudyScreen.openStudy(context, lesson, LessonPart.grammar),
        'words': () =>
            StudyScreen.openStudy(context, lesson, LessonPart.vocabulary),
        'quiz': () => QuizScreen.open(context, lesson, LessonPart.grammar),
        'match': () => WordMatchScreen.open(context, lesson),
        'vocabulary': () => VocabularyScreen.open(context, level),
        'review': () => ReviewScreen.open(context, level),
        'listening-list': () => ListeningListScreen.open(context, 'A1'),
        'listening': () =>
            ListeningScreen.open(context, c.listeningFor('A1').first),
        'reading-list': () => ReadingListScreen.open(context, level),
        'reading': () => ReadingScreen.open(context, level.readings.first),
        'conversation-list': () => ConversationListScreen.open(context, 'A1'),
        'conversation': () => ConversationScreen.open(
          context,
          c.conversationsFor('A1').first,
          'A1',
        ),
        'writing-list': () => WritingListScreen.open(context, 'A1'),
        'writing': () => WritingScreen.open(context, part, part.units.first),
      };
      for (final MapEntry(key: name, value: open) in screens.entries) {
        unawaited(open());
        await tester.pumpAndSettle();
        if (name == 'quiz') {
          await tester.tap(find.byType(FilledButton));
          await tester.pumpAndSettle();
        }
        if (name == 'match') {
          await tester.tap(find.byKey(const ValueKey('match-word-0')));
          await tester.tap(find.byKey(const ValueKey('match-meaning-0')));
          await tester.tap(find.byKey(const ValueKey('match-word-2')));
          await tester.pump(const Duration(milliseconds: 400));
        }
        await shoot(tester, 'p7-${language.code}-$name');
        Navigator.of(context).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
      }
      c.developerMode = false;
    });
  }

  // «تقدّمي» و«حسابي» كاملين، والدفتر (المرحلة 8).
  for (final language in AppLanguage.values) {
    _shot('profile-${language.code}', (tester) async {
      final code = language.code;
      final c = await _open(tester, language: language, store: FakeStore());
      final lesson = c.levelDefinitions[1].lessons.first;
      for (final e in lesson.exercises.take(3)) {
        await c.recordAnswer(lesson, LessonPart.grammar, e, correct: false);
      }
      final context = tester.element(find.byType(AppNavBar));
      final tabs = tester.widget<AppNavBar>(find.byType(AppNavBar)).items;
      tester.view.physicalSize = const Size(1080, 8400);
      for (final i in [3, 4]) {
        await tester.tap(find.text(tabs[i].label).last);
        await tester.pumpAndSettle();
        await shoot(tester, 'p8-$code-tab$i');
      }
      tester.view.physicalSize = const Size(1080, 2400);
      final screens = <String, Future<void> Function()>{
        'mistakes': () => MistakesScreen.open(context),
        'about': () => AboutScreen.open(context),
        'plus': () => PaywallScreen.open(context),
      };
      for (final MapEntry(key: name, value: open) in screens.entries) {
        unawaited(open());
        await tester.pumpAndSettle();
        await shoot(tester, 'p8-$code-$name');
        Navigator.of(context).pop();
        await tester.pumpAndSettle();
      }
    });
  }

  // خريطة الرحلة كاملة (هاتف طويل)، والدرس بخلفية المرحلة.
  for (final language in [AppLanguage.arabic, AppLanguage.french]) {
    _shot('journey-${language.code}', (tester) async {
      final code = language.code;
      await _open(tester, language: language);
      tester.view.physicalSize = const Size(1080, 9000);
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('journey-toggle')));
      await tester.pumpAndSettle();
      await shoot(tester, 'journey-$code');
      tester.view.physicalSize = const Size(1080, 2400);
      final lesson = Course.levels[1].lessons[2];
      unawaited(
        LessonScreen.open(tester.element(find.byType(AppNavBar)), lesson),
      );
      await tester.pumpAndSettle();
      await shoot(tester, 'journey-lesson-$code');
      Navigator.of(tester.element(find.byType(LessonScreen))).pop();
      await tester.pumpAndSettle();
      unawaited(
        JourneyArrivalScreen.open(tester.element(find.byType(AppNavBar)), 'A0'),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pump(const Duration(milliseconds: 1000));
      await shoot(tester, 'journey-arrival-$code');
      await tester.pumpAndSettle();
    });
  }

  for (final language in AppLanguage.values) {
    _shot('splash-${language.code}', (tester) async {
      final code = language.code;
      useOpenLanguages(AppLanguage.values.toSet());
      final progress = (await tester.runAsync(
        () => makeController({'settings.explanationLanguage': code}),
      ))!;
      tester.view
        ..physicalSize = const Size(1080, 2400)
        ..devicePixelRatio = 3;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        DeutschMasterApp(progress: progress, showSplash: true),
      );
      await tester.runAsync(
        () => Future<void>.delayed(const Duration(milliseconds: 500)),
      );
      await tester.pump();
      var at = 0;
      for (final ms in [
        0,
        500,
        1000,
        1400,
        1800,
        2300,
        2700,
        3000,
        3300,
        3700,
        4600,
      ]) {
        await tester.pump(Duration(milliseconds: ms - at));
        at = ms;
        await shoot(tester, 'splash-$code-$ms');
      }
      await tester.pumpAndSettle();
    });
  }
}
