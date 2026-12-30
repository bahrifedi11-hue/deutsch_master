// كل شاشات التطبيق وحالاتها، بالثلاث لغات، على خمس أحجام: هاتف صغير بخط
// مكبّر، هاتف عادي، هاتف كبير، تابلات، وهاتف بالعرض. في كل وحدة: ما فماش
// overflow ولا نص مقصوص، ولا زرّ تحت أزرار الهاتف ولا تحت الكلافيي، والاتجاه
// صحيح، والمحتوى ما يتمطّش على الشاشات الكبار.
//
//   flutter test test/all_screens_layout_test.dart --plain-name tablet
//   flutter test test/all_screens_layout_test.dart --dart-define=SHOTS=true
//
// `SHOTS` يكتب صورة لكل شاشة في build/preview/all/ (ما يدخلش لـ git).
import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/battle.dart';
import 'package:deutsch_master/models/comeback.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/placement.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/screens/ai/ai_correction_screen.dart';
import 'package:deutsch_master/screens/ai/ai_partner_screen.dart';
import 'package:deutsch_master/screens/battle/battles_screen.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/screens/comeback/comeback_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_screen.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/journey/journey_arrival_screen.dart';
import 'package:deutsch_master/screens/leaderboard/leaderboard_screen.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/lesson/quiz_screen.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/listening/listening_screen.dart';
import 'package:deutsch_master/screens/motivation/mistakes_screen.dart';
import 'package:deutsch_master/screens/onboarding/onboarding_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/screens/profile/about_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/reading/reading_screen.dart';
import 'package:deutsch_master/screens/splash/splash_screen.dart';
import 'package:deutsch_master/screens/subscription/paywall_screen.dart';
import 'package:deutsch_master/screens/vocabulary/review_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/screens/vocabulary/word_match_screen.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/services/ai_backend.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/pronunciation_sheet.dart';
import 'package:deutsch_master/widgets/step_layout.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ai_test.dart' show FakeAi;
import 'helpers.dart';
import 'subscription_test.dart' show FakeStore;
import 'support/challenge_play.dart';

const _shots = bool.fromEnvironment('SHOTS');

/// شاشة: الحجم، الخط، وبلايص الهاتف (الساعة، الأزرار، الكاميرا في الجنب).
class _Phone {
  const _Phone(
    this.name,
    this.size, {
    this.text = 1,
    this.bottom = 48,
    this.left = 0,
    this.right = 0,
    this.keyboard = 280,
  });

  final String name;
  final Size size;
  final double text;
  double get top => 28;
  final double bottom;
  final double left;
  final double right;
  final double keyboard;
}

const _phones = [
  _Phone('small', Size(320, 568), text: 1.3, keyboard: 230),
  _Phone('phone', Size(360, 740)),
  _Phone('large', Size(412, 915), text: 1.5),
  _Phone('tablet', Size(800, 1280), bottom: 24, keyboard: 380),
  _Phone(
    'landscape',
    Size(740, 360),
    bottom: 0,
    left: 32,
    right: 48,
    keyboard: 170,
  ),
];

const _lina = AuthUser(uid: 'lina', email: 'lina@example.com');
const _verified = AuthUser(
  uid: 'lina',
  email: 'lina@example.com',
  emailVerified: true,
);

final _saved = <String, Object>{
  'placement.level': 'A2',
  'progress.completed_lessons': ['a2-01-dative-articles'],
  'progress.completed_on': jsonEncode({'a2-01-dative-articles': '2026-12-02'}),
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
  'ai.consent': jsonEncode({
    'uid': _verified.uid,
    'features': [for (final f in AiFeature.values) f.name],
  }),
};

final _arabic = RegExp(r'[\u0600-\u06FF]');
final _pressable = find.byWidgetPredicate(
  (w) => w is ButtonStyleButton || w is InkResponse || w is TextField,
);

class _Walk {
  _Walk(this.tester, this.phone, this.language, this.c);

  final WidgetTester tester;
  final _Phone phone;
  final AppLanguage language;
  final ProgressController c;
  double keyboard = 0;

  AppLocalizations get l10n => lookupAppLocalizations(language.locale);

  BuildContext get home =>
      tester.element(find.byType(AppNavBar, skipOffstage: false));

  void apply() {
    final view = tester.view;
    final r = view.devicePixelRatio;
    view
      ..physicalSize = phone.size * r
      ..viewPadding = FakeViewPadding(
        top: phone.top * r,
        bottom: phone.bottom * r,
        left: phone.left * r,
        right: phone.right * r,
      )
      ..padding = FakeViewPadding(
        top: phone.top * r,
        bottom: keyboard > 0 ? 0 : phone.bottom * r,
        left: phone.left * r,
        right: phone.right * r,
      )
      ..viewInsets = FakeViewPadding(bottom: keyboard * r);
    tester.platformDispatcher.textScaleFactorTestValue = phone.text;
  }

  Future<void> settle() async {
    await tester.pump();
    await tester.pumpAndSettle();
  }

  /// الأغلاط الكل مع بعضها، وكل وحدة مرّة: التست يرسب في الآخر.
  final problems = <String, String>{};
  void report(String problem, String where) =>
      problems.putIfAbsent(problem, () => where);

  /// بلا سكرول: اللي على الشاشة توّا.
  void check(String where) {
    for (Object? e; (e = tester.takeException()) != null;) {
      report('خطأ: ${'$e'.split('\n').take(3).join(' ')}', where);
    }
    final texts = tester
        .renderObjectList<RenderParagraph>(find.byType(RichText))
        .where((p) => p.hasSize);
    for (final p in texts) {
      final t = p.text.toPlainText();
      if (p.didExceedMaxLines || p.textSize.width > p.size.width + 0.5) {
        report('نص مقصوص: $t', where);
      }
      var plain = true;
      p.text.visitChildren((s) => plain = plain && s is! WidgetSpan);
      if (plain && p.getMinIntrinsicWidth(double.infinity) > p.size.width + 1) {
        report('كلمة مقسومة على سطرين: $t', where);
      }
      // الاتجاه: العربي من اليمين، والفرنسي والإنجليزي من اليسار.
      if (_arabic.hasMatch(t) &&
          (language == AppLanguage.arabic
              ? p.textDirection != TextDirection.rtl
              : t != AppLanguage.arabic.nativeName)) {
        report('اتجاه ولا لغة غالطة: $t', where);
      }
    }

    final bottom = phone.size.height - max(phone.bottom, keyboard);
    for (final e in _pressable.hitTestable().evaluate()) {
      final box = e.renderObject! as RenderBox;
      final rect = box.localToGlobal(Offset.zero) & box.size;
      final name = '${e.widget.runtimeType} ${e.widget.key}';
      // في قائمة، السكرول يطلّعو: checkEnd يتثبّت من آخرها.
      if (rect.center.dy > bottom && Scrollable.maybeOf(e) == null) {
        report('تحت أزرار الهاتف ولا الكلافيي: $name', where);
      }
      if (rect.left < -0.5 || rect.right > phone.size.width + 0.5) {
        report('خارج من الجنب: $name', where);
      }
      if (e.widget is FilledButton && rect.width > 640) {
        report('ممطوط: $name', where);
      }
    }
  }

  /// آخر السكرول: كل زرّ لازم يكون فوق أزرار الهاتف كامل.
  void checkEnd(String where) {
    final limit = phone.size.height - max(phone.bottom, keyboard);
    for (final e in _pressable.evaluate()) {
      // الشاشة اللي وراء نافذة ما تتحسبش.
      if (!(ModalRoute.of(e)?.isCurrent ?? true)) continue;
      // قائمة أخرى مازالت ما وصلتش لآخرها.
      final list = Scrollable.maybeOf(e, axis: Axis.vertical)?.position;
      if (list != null &&
          (list.extentAfter > 0.5 || list.axisDirection == AxisDirection.up)) {
        continue;
      }
      final box = e.renderObject;
      if (box is! RenderBox || !box.hasSize || !box.attached) continue;
      final rect = box.localToGlobal(Offset.zero) & box.size;
      if (rect.top >= phone.size.height || rect.bottom <= 0) continue;
      if (rect.bottom > limit + 0.5) {
        report(
          'مخبّي في آخر الصفحة: ${e.widget.runtimeType} ${e.widget.key}',
          where,
        );
      }
    }
  }

  Future<void> shoot(String where) async {
    if (!_shots) return;
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pump();
    // ignore: invalid_use_of_protected_member
    final layer = tester.binding.renderViews.first.layer! as OffsetLayer;
    await tester.runAsync(() async {
      final image = await layer.toImage(
        Offset.zero & tester.view.physicalSize,
        pixelRatio: 0.4,
      );
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      final name = where.replaceAll(RegExp('[^a-zA-Z0-9_-]+'), '_');
      File('build/preview/all/${phone.name}-${language.code}-$name.png')
        ..parent.createSync(recursive: true)
        ..writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  /// الشاشة الكل: يسكرول كل قائمة من فوق لتحت، ويرجع لفوق.
  Future<void> survey(String where) async {
    check(where);
    await shoot(where);
    final lists = find
        .byWidgetPredicate((w) => w is Scrollable && w.axis == Axis.vertical)
        .evaluate()
        .map((e) => (e as StatefulElement).state as ScrollableState)
        .where((s) => s.position.hasContentDimensions)
        .where((s) => s.position.maxScrollExtent > 0)
        .toList();
    for (final s in lists) {
      final p = s.position;
      for (var i = 0; i < 14 && p.pixels < p.maxScrollExtent - 0.5; i++) {
        p.jumpTo(min(p.pixels + p.viewportDimension * 0.8, p.maxScrollExtent));
        await tester.pump();
        check('$where ↓$i');
      }
      // الطول يتبدّل كي تتبنى العناصر الجاية.
      for (
        var i = 0;
        i < 20 && (p.pixels - p.maxScrollExtent).abs() > 0.5;
        i++
      ) {
        p.jumpTo(p.maxScrollExtent);
        await tester.pump();
      }
      check('$where آخر');
      checkEnd(where);
      if (_shots) await shoot('$where-end');
      if (s.mounted) p.jumpTo(0);
      await tester.pump();
    }
    if (lists.isEmpty) checkEnd(where);
  }

  Future<void> tap(String key) => tapFinder(find.byKey(ValueKey(key)));

  /// يسكرول كيف الطالب حتى يبان [f] (عناصر القائمة ما تتبناش قبل).
  Future<void> reveal(Finder f) async {
    final lists = find
        .byWidgetPredicate((w) => w is Scrollable && w.axis == Axis.vertical)
        .hitTestable()
        .evaluate()
        .map((e) => (e as StatefulElement).state as ScrollableState)
        .toList();
    for (final s in lists.reversed) {
      if (f.evaluate().isNotEmpty) break;
      s.position.jumpTo(0);
      await settle();
      while (f.evaluate().isEmpty &&
          s.position.pixels < s.position.maxScrollExtent - 0.5) {
        s.position.jumpTo(
          min(
            s.position.pixels + s.position.viewportDimension * 0.7,
            s.position.maxScrollExtent,
          ),
        );
        await tester.pump();
      }
    }
    expect(f, findsWidgets);
    await Scrollable.ensureVisible(tester.element(f), alignment: 0.5);
    await settle();
  }

  Future<void> tapFinder(Finder f) async {
    await reveal(f);
    await tester.tap(f);
    await settle();
  }

  /// يفتح الشاشة، يمشي فيها، ويرجع للتبويبات.
  Future<void> open(
    String name,
    Future<void> Function() go, [
    Future<void> Function()? then,
  ]) async {
    unawaited(go());
    await settle();
    await survey(name);
    await then?.call();
    await close();
  }

  Future<void> close() async {
    hideKeyboard();
    Navigator.of(home).popUntil((r) => r.isFirst);
    await settle();
  }

  void hideKeyboard() {
    keyboard = 0;
    apply();
  }

  /// يكتب والكلافيي محلول: الخانة وزرّ [action] يوصللهم الطالب.
  Future<void> type(
    String where,
    String field,
    String text, {
    String? action,
  }) => typeIn(where, find.byKey(ValueKey(field)), text, action: action);

  Future<void> typeIn(
    String where,
    Finder f,
    String text, {
    String? action,
  }) async {
    await reveal(f);
    await tester.showKeyboard(f);
    keyboard = phone.keyboard;
    apply();
    await settle();
    await tester.enterText(f, text);
    await settle();
    final limit = phone.size.height - keyboard;
    if (tester.getRect(f).top > limit - 20) {
      report('الخانة تحت الكلافيي', where);
    }
    await survey('$where-keyboard');
    if (action != null) {
      final button = find.byKey(ValueKey(action));
      await reveal(button);
      if (tester.getRect(button).bottom > limit + 0.5 ||
          button.hitTestable().evaluate().isEmpty) {
        report('$action تحت الكلافيي: ${tester.getRect(button)} $limit', where);
      }
    }
    hideKeyboard();
    await settle();
  }
}

void main() {
  setUpAll(() async {
    Future<void> load(String family, Iterable<Future<ByteData>> fonts) {
      final loader = FontLoader(family);
      fonts.forEach(loader.addFont);
      return loader.load();
    }

    await load('Tajawal', [
      for (final f in Directory('assets/fonts').listSync().whereType<File>())
        if (f.path.endsWith('.ttf'))
          Future.value(ByteData.sublistView(f.readAsBytesSync())),
    ]);
    if (_shots) {
      await load('MaterialIcons', [
        rootBundle.load('fonts/MaterialIcons-Regular.otf'),
      ]);
    }
  });
  setUp(() {
    ExamScreen.createSpeaker = FakeSpeaker.new;
    QuizScreen.createRandom = () => Random(1);
    ChallengeScreen.createRandom = () => Random(1);
    ComebackScreen.createRandom = () => Random(1);
  });
  tearDown(() {
    ExamScreen.createSpeaker = TtsSpeaker.new;
    QuizScreen.createRandom = Random.new;
    ChallengeScreen.createRandom = Random.new;
    ComebackScreen.createRandom = Random.new;
  });

  void walk(
    String group,
    Future<void> Function(_Walk w) body, {
    AuthUser? user,
    bool account = false,
    bool store = false,
    FakeBattles Function()? battles,
  }) {
    for (final phone in _phones) {
      for (final language in AppLanguage.values) {
        testWidgets('$group: ${phone.name} ${language.code}', (tester) async {
          debugDisableShadows = !_shots;
          try {
            final board = FakeLeaderboard();
            for (var i = 0; i < 9; i++) {
              board.add('student-$i', 300 - i * 30);
            }
            useOpenLanguages(AppLanguage.values.toSet());
            useFakeRecognizer(text: 'Guten Tag');
            final c = await pumpApp(
              tester,
              _saved,
              true,
              account ? FakeAuth(user: user) : null,
              account ? FakeBackend() : null,
              account ? board : null,
              battles?.call(),
              account ? FakeAi() : null,
              store ? (FakeStore()..owned = group != 'plus') : null,
            );
            c.developerMode = true;
            await tester.runAsync(() => c.setLanguage(language));
            addTearDown(
              tester.platformDispatcher.clearTextScaleFactorTestValue,
            );
            final w = _Walk(tester, phone, language, c)..apply();
            await w.settle();
            try {
              await body(w);
            } finally {
              // حتى كي المشية توقف في وسطها: اللي تلقى لتوّا.
              for (final e in w.problems.entries) {
                printOnFailure('§ ${e.key}  @ ${e.value}');
              }
            }
            c.developerMode = false;
            // الساعات والتنبيهات اللي قعدو.
            await tester.pump(const Duration(minutes: 6));
            expect(w.problems.length, 0, reason: 'الأغلاط فوق (§)');
          } finally {
            debugDisableShadows = true;
          }
        });
      }
    }
  }

  walk('tabs', account: true, user: _verified, (w) async {
    final lesson = w.c.levelDefinitions[2].lessons.first;
    for (final e in lesson.exercises.take(3)) {
      await w.c.recordAnswer(lesson, LessonPart.grammar, e, correct: false);
    }
    await w.settle();
    final items = w.tester.widget<AppNavBar>(find.byType(AppNavBar)).items;
    for (final (i, item) in items.indexed) {
      await w.tapFinder(
        find.descendant(
          of: find.byType(AppNavBar),
          matching: find.text(item.label),
        ),
      );
      await w.survey('tab$i');
      if (i == 0) {
        await w.tap('journey-toggle');
        await w.survey('journey-map');
      }
    }
    // «حسابي»: الاسم واللغة.
    await w.tap('name-tile');
    await w.type('name', 'student-name', 'Lina', action: 'name-save');
    await w.close();
    await w.tap('language-change');
    await w.survey('language');
  });

  walk('start', (w) async {
    Future<void> push(Widget screen) =>
        Navigator.of(w.home).push(MaterialPageRoute(builder: (_) => screen));
    await w.open('onboarding0', () => push(const OnboardingScreen()), () async {
      for (var i = 1; i < 5; i++) {
        if (find.byKey(const ValueKey('student-name')).evaluate().isNotEmpty) {
          await w.type('welcome', 'student-name', 'Lina');
        }
        await w.tap('onboarding-next');
        await w.survey('onboarding$i');
      }
    });
    // قبل اختبار تحديد المستوى: نتيجتو تبدّل مستوى الطالب.
    for (final right in [4, comebackQuestionCount]) {
      await w.open(
        'comeback',
        () => ComebackScreen.openPreview(w.home, 30),
        () async {
          await w.tap('comeback-start');
          for (var i = 0; i < comebackQuestionCount; i++) {
            if (i < 2) await w.survey('comeback-q$i');
            w.tester
                .widget<ExerciseView>(find.byType(ExerciseView))
                .onDone(i < right);
            await w.settle();
          }
          await w.survey('comeback-result$right');
        },
      );
    }
    await w.open('placement', () => PlacementScreen.open(w.home), () async {
      await w.tap('placement-start');
      for (var i = 0; i < placementQuestionCount; i++) {
        if (i < 8) await w.survey('placement-q$i');
        await w.tap('placement-o0');
        await w.tap('placement-next');
      }
      await w.survey('placement-result');
    });
    for (final level in ['A0', 'C1']) {
      await w.open(
        'arrival-$level',
        () => JourneyArrivalScreen.open(w.home, level),
      );
    }
    unawaited(SplashScreen.openReplay(w.home));
    for (var ms = 0; ms < 5000; ms += 400) {
      await w.tester.pump(const Duration(milliseconds: 400));
      if (find.byKey(const ValueKey('splash')).evaluate().isEmpty) break;
      w.check('splash $ms');
      if (ms % 1200 == 0) await w.shoot('splash-$ms');
    }
    await w.settle();
  });

  walk('lesson', (w) async {
    final level = w.c.levelDefinitions[1];
    final lesson = level.lessons.first;

    Future<void> press() => w.tapFinder(find.byType(StepButton));
    Future<void> steps(String name) async {
      final seen = <Type>{};
      var plain = 0;
      while (find.byType(StepButton).evaluate().isNotEmpty) {
        if (find.byType(ExerciseView).evaluate().isEmpty) {
          // الشرح والكلمات: الأربعة الأوائل يكفّيو.
          if (plain++ < 4) await w.survey('$name-step$plain');
          await press();
          continue;
        }
        final e = currentExercise(w.tester);
        final fresh = seen.add(e.runtimeType);
        if (!fresh) {
          w.tester
              .widget<ExerciseView>(find.byType(ExerciseView))
              .onDone(false);
          await w.settle();
          if (find
              .byKey(const ValueKey('quiz-percent'))
              .evaluate()
              .isNotEmpty) {
            await w.survey('$name-result');
            return;
          }
          continue;
        }
        await w.survey('$name-${e.runtimeType}');
        switch (e) {
          case MultipleChoiceExercise(:final distractors):
          case FillBlankExercise(:final distractors):
          case ListeningExercise(:final distractors):
            await w.tap('option:${distractors.first}');
          case WordOrderExercise(:final words):
            for (var i = words.length - 1; i >= 0; i--) {
              await w.tap('bank-$i');
            }
          case TypingExercise():
            await w.type('$name-typing', 'typing-field', 'xxx');
          // الزرّ فوق الكلافيي (الشاشة تصغر بيه).
        }
        await press();
        await w.survey('$name-${e.runtimeType}-checked');
        await press();
        if (find.byKey(const ValueKey('quiz-percent')).evaluate().isNotEmpty) {
          await w.survey('$name-result');
          return;
        }
      }
    }

    await w.open('lesson', () => LessonScreen.open(w.home, lesson));
    for (final part in LessonPart.values) {
      unawaited(StudyScreen.openStudy(w.home, lesson, part));
      await w.settle();
      await steps('study-${part.name}');
      await w.close();
      unawaited(QuizScreen.open(w.home, lesson, part));
      await w.settle();
      await steps('quiz-${part.name}');
      await w.close();
    }
    await w.open('support', () {
      return StudyScreen.openSupport(w.home, lesson, LessonPart.grammar);
    });
    await w.open('match', () => WordMatchScreen.open(w.home, lesson), () async {
      for (var round = 0; round < WordMatchScreen.maxRounds; round++) {
        for (var i = 0; i < WordMatchScreen.pairsPerRound; i++) {
          await w.tap('match-word-$i');
          await w.tap('match-meaning-$i');
        }
        await w.survey('match-round$round');
        final next = find.byKey(const ValueKey('match-next'));
        if (next.evaluate().isNotEmpty) await w.tapFinder(next);
      }
      await w.survey('match-end');
    });
    await w.open(
      'pronunciation',
      () => PronunciationSheet.show(w.home, lesson.words.first),
    );
    await w.open('vocabulary', () => VocabularyScreen.open(w.home, level));
    await w.open(
      'review',
      () => ReviewScreen.open(w.home, w.c.levelDefinitions[2]),
      () async {
        for (var i = 0; i < 3; i++) {
          if (find.byType(StepButton).evaluate().isEmpty) break;
          if (find.byKey(ValueKey('card-$i')).evaluate().isEmpty) break;
          await press();
          await w.survey('review-flipped');
          await w.tap('review-remembered');
        }
      },
    );
    for (final e in lesson.exercises.take(3)) {
      await w.c.recordAnswer(lesson, LessonPart.grammar, e, correct: false);
    }
    await w.open('mistakes', () => MistakesScreen.open(w.home), () async {
      await w.tap('mistakes-practice');
      await w.survey('mistakes-practice');
      while (find.byType(ExerciseView).evaluate().isNotEmpty) {
        w.tester.widget<ExerciseView>(find.byType(ExerciseView)).onDone(true);
        await w.settle();
      }
      await w.survey('mistakes-end');
    });
    await w.open('about', () => AboutScreen.open(w.home));
  });

  walk('skills', (w) async {
    final c = w.c;
    final level = c.levelDefinitions[1];
    Future<void> press() => w.tapFinder(find.byType(StepButton));

    await w.open('listening', () => ListeningListScreen.open(w.home, 'A1'));
    final hoeren = c.listeningFor('A1').first;
    await w.open(
      'listening-unit',
      () => ListeningScreen.open(w.home, hoeren),
      () async {
        await w.tapFinder(
          find.descendant(
            of: byKey('listening-play'),
            matching: find.byWidgetPredicate((b) => b is ButtonStyleButton),
          ),
        );
        for (final (i, q) in hoeren.questions.indexed) {
          await w.tap('listening-q$i-o${q.answer}');
        }
        await w.tap('listening-check');
        await w.survey('listening-checked');
        await w.tap('listening-to-transcript');
        await w.survey('listening-transcript');
        await w.tap('listening-finish');
        await w.survey('listening-end');
      },
    );

    await w.open('readings', () => ReadingListScreen.open(w.home, level));
    final passage = level.readings.first;
    await w.open(
      'reading',
      () => ReadingScreen.open(w.home, passage),
      () async {
        await w.tap('reading-to-quiz');
        await w.survey('reading-quiz');
        for (final (i, q) in passage.questions.indexed) {
          final answer = switch (q) {
            ReadingChoice(:final answer) => answer,
            ReadingTrueFalse(:final answer) => answer ? 0 : 1,
          };
          await w.tap('reading-q$i-o$answer');
        }
        await w.tap('reading-check');
        await w.survey('reading-checked');
        await w.tap('reading-to-aloud');
        await w.survey('reading-aloud');
        await w.tap('reading-start');
        await w.survey('reading-listening');
        await w.tap('reading-stop');
        await w.survey('reading-stopped');
      },
    );

    await w.open(
      'conversations',
      () => ConversationListScreen.open(w.home, 'A1'),
    );
    await w.open(
      'conversation',
      () =>
          ConversationScreen.open(w.home, c.conversationsFor('A1').first, 'A1'),
      () async {
        await press();
        await w.survey('conversation-phrases');
        await w.tap('phrase-mic-0');
        await w.survey('phrase-sheet');
        Navigator.of(w.home).pop();
        await w.settle();
        await press();
        for (var i = 0; i < 5; i++) {
          await w.survey('conversation-q$i');
          await press();
        }
        await w.survey('conversation-end');
      },
    );

    await w.open('writings', () => WritingListScreen.open(w.home, 'A1'));
    for (final (level, part) in [
      ('A1', c.writingParts('A1').first),
      ('B1', c.writingParts('B1').first),
    ]) {
      final unit = part.units.first;
      await w.open(
        'writing-$level',
        () => WritingScreen.open(w.home, part, unit),
        () async {
          for (final step in ['phrases', 'exercises', 'model', 'write']) {
            final tab = find.byKey(ValueKey('writing-step-$step'));
            if (tab.evaluate().isEmpty) continue;
            await w.tapFinder(tab);
            await w.survey('writing-$level-$step');
          }
          if (level == 'B1') {
            await w.type(
              'writing-text',
              'writing-text',
              List.filled(part.maxWords, 'schreiben').join(' '),
              action: 'writing-finish',
            );
            await w.tap('writing-finish');
            await w.survey('writing-end');
          }
        },
      );
    }

    await w.open(
      'challenge',
      () => ChallengeScreen.open(w.home, 'A1'),
      () async {
        await w.reveal(byKey('challenge-start'));
        await startChallenge(w.tester);
        for (var i = 0; i < 10; i++) {
          w.check('challenge-q$i');
          if (i == 0) await w.shoot('challenge-q');
          await answerChallenge(w.tester, c, correctly: i.isEven);
        }
        await w.settle();
        await w.survey('challenge-result');
      },
    );
  });

  walk('exams', (w) async {
    final practice = ExamCatalog.all.firstWhere((e) => e.id == 'goethe-a1-01');
    final levelExam = w.c.levelDefinitions[1].levelExams.first;
    for (final exam in [levelExam, practice]) {
      await w.open(
        'exam-${exam.id}',
        () => ExamScreen.open(w.home, exam),
        () async {
          await w.tapFinder(find.byType(StepButton));
          for (final s in exam.sections) {
            await w.survey('${exam.id}-${s.kind.name}-intro');
            await w.tapFinder(find.text(w.l10n.startSection));
            await w.survey('${exam.id}-${s.kind.name}');
            final field = find.byType(TextField);
            if (field.evaluate().isNotEmpty) {
              await w.typeIn(
                '${exam.id}-${s.kind.name}',
                field.first,
                'Berlin',
              );
            }
            await w.tapFinder(find.text(w.l10n.examFinishSection));
            final confirm = find.text(w.l10n.examFinishSection);
            if (confirm.evaluate().isNotEmpty) {
              await w.survey('exam-confirm');
              await w.tapFinder(confirm.last);
            }
          }
          await w.survey('${exam.id}-result');
        },
      );
    }
  });

  FakeBattles battles() {
    final server = FakeBattles();
    server.battles['WAIT2345'] = Battle(
      id: 'WAIT2345',
      levelCode: 'A1',
      quarter: 1,
      setId: 'a1-battle-02',
      order: const [4, 1, 7, 0, 9, 2, 8, 3, 6, 5],
      open: true,
      host: 'sami',
      createdAt: DateTime(2026, 12, 3, 11),
      hostStartedAt: DateTime(2026, 12, 3, 11),
      hostScore: BattleScore.of(
        correct: 6,
        elapsed: const Duration(seconds: 70),
      ),
    );
    return server;
  }

  walk('account', account: true, user: _verified, battles: battles, (w) async {
    await w.open('account-in', () => AccountScreen.open(w.home), () async {
      await w.tap('account-delete');
      await w.type(
        'delete',
        'account-delete-password',
        'secret-password',
        action: 'account-delete-confirm',
      );
    });
    await w.open('leaderboard', () => LeaderboardScreen.open(w.home));
    await w.open('battles', () => BattlesScreen.open(w.home, 'A1'), () async {
      await w.tap('battle-code');
      await w.type(
        'join',
        'battle-code-field',
        'ABCD2345',
        action: 'battle-code-join',
      );
      Navigator.of(w.home).pop();
      await w.settle();
      await w.tap('battle-friend');
      await w.survey('battle-friend');
    });
    await w.open('battles', () => BattlesScreen.open(w.home, 'A1'), () async {
      await w.tap('battle-random');
      await w.survey('battle-intro');
      await w.reveal(byKey('battle-start'));
      await w.tester.tap(byKey('battle-start'));
      for (var i = 0; i < 4; i++) {
        await w.tester.pump();
      }
      for (var i = 0; i < 10; i++) {
        w.check('battle-q$i');
        await answerChallenge(w.tester, w.c, correctly: i < 8);
      }
      await w.settle();
      await w.survey('battle-result');
    });
    final shipped = AppFeatures.aiFeatures;
    AppFeatures.aiFeatures = AiFeature.values.toSet();
    try {
      await w.open(
        'ai-correction',
        () => AiCorrectionScreen.open(w.home),
        () async {
          await w.type(
            'ai-correction',
            'ai-sentence',
            'Ich gehen nach Hause.',
            action: 'ai-correct',
          );
          await w.tap('ai-correct');
          await w.survey('ai-corrected');
        },
      );
      await w.open(
        'ai-partner',
        () => AiPartnerScreen.open(w.home, 'A1'),
        () async {
          await w.tap('ai-topic-${w.c.conversationsFor('A1').first.id}');
          await w.type(
            'ai-chat',
            'ai-message',
            'Guten Tag!',
            action: 'ai-send',
          );
          await w.tap('ai-send');
          await w.survey('ai-chat');
        },
      );
    } finally {
      AppFeatures.aiFeatures = shipped;
    }
  });

  walk('sign-in', account: true, battles: battles, (w) async {
    await w.open('account-out', () => AccountScreen.open(w.home), () async {
      await w.type('sign-in', 'account-email', 'lina@example.com');
      await w.type(
        'sign-in',
        'account-password',
        'password',
        action: 'account-submit',
      );
      await w.tap('account-switch');
      await w.survey('account-register');
    });
    await w.open('leaderboard-guest', () => LeaderboardScreen.open(w.home));
    await w.open('battles-guest', () => BattlesScreen.open(w.home, 'A1'));
  });

  walk('verify', account: true, user: _lina, (w) async {
    await w.open('account-verify', () => AccountScreen.open(w.home));
  });

  walk('plus', store: true, (w) async {
    await w.open('paywall', () => PaywallScreen.open(w.home));
  });
}
