import 'dart:convert';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

const grammar = LessonPart.grammar;
const vocabulary = LessonPart.vocabulary;

Future<void> completeLesson(ProgressController c, Lesson lesson) async {
  await c.recordStudy(lesson, grammar);
  await c.recordQuizAttempt(
    lesson,
    grammar,
    QuizResult(correct: 5, total: 5, passPercent: grammar.passPercent),
  );
  await c.recordStudy(lesson, vocabulary);
  await c.recordQuizAttempt(
    lesson,
    vocabulary,
    QuizResult(correct: 10, total: 10, passPercent: vocabulary.passPercent),
  );
}

void nextDay() => testNow = testNow.add(const Duration(days: 1));

const plan = StudyPlan(
  goal: StudyGoal.learning,
  dailyMinutes: 20,
  days: {1, 2, 3, 4, 5}, // الاثنين حتى الجمعة
  hour: 18,
  minute: 0,
);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Motivation', () {
    final day = Day(2026, 12, 3);

    test('XP مرّة وحدة لكل عنصر، و300 في النهار على الأكثر', () {
      final m = Motivation();
      expect(m.award('lesson:a', Xp.lesson, day), 20);
      expect(m.award('lesson:a', Xp.lesson, day), 0);
      for (var i = 0; i < 3; i++) {
        m.award('exam:$i', Xp.levelExam, day);
      }
      expect(m.xpOn(day), Xp.dailyCap);
      // العنصر اللي ما خذاش حتى نقطة ينجم ياخذ غدوة.
      expect(m.award('exam:3', Xp.levelExam, day), 0);
      expect(m.award('exam:3', Xp.levelExam, day.addDays(1)), 100);
      expect(m.totalXp, 400);

      final back = Motivation.fromJson(m.toJson());
      expect(back.totalXp, 400);
      expect(back.award('lesson:a', 20, day.addDays(2)), 0);
    });

    test('السلسلة: الأيام المتتالية، واليوم ما يقطعهاش قبل ما يفوت', () {
      final m = Motivation();
      expect(m.streak(day), 0);
      for (var i = 3; i >= 1; i--) {
        m.markActive(day.addDays(-i));
      }
      expect(m.streak(day), 3, reason: 'اليوم مازال ما تعلّمش');
      m.markActive(day);
      expect(m.streak(day), 4);
      expect(m.streak(day.addDays(2)), 0, reason: 'فات نهار بلا نشاط');
    });

    test('أيام الراحة ما تقطعهاش، ويوم الدراسة يقطعها', () {
      const work = {1, 2, 3, 4, 5};
      // الجمعة 4/12 والاثنين 7/12.
      final m = Motivation(activeDays: {'2026-12-04', '2026-12-07'});
      expect(m.streak(Day(2026, 12, 7), defaultDays: work), 2);
      expect(m.streak(Day(2026, 12, 7)), 1, reason: 'بلا خطة: كل يوم');
      expect(m.streak(Day(2026, 12, 9), defaultDays: work), 0);
      // تبديل الخطة من بعد ما يصلّحش اللي فات.
      m.studyDays['2026-12-08'] = [1, 2, 3, 4, 5];
      m.studyDays['2026-12-09'] = [1];
      expect(m.streak(Day(2026, 12, 9)), 0);
    });

    test('حماية السلسلة: بعد 7 أيام، نهار غياب واحد، ومن بعد 7 أخرى', () {
      Motivation active(Iterable<int> days) =>
          Motivation(activeDays: {for (final d in days) '${Day(2026, 11, d)}'});
      Iterable<int> range(int a, int b) => [for (var i = a; i <= b; i++) i];
      StreakState at(Motivation m, int d) => m.streakState(Day(2026, 11, d));

      expect(at(active(range(1, 6)), 6).shield, isFalse);
      expect(at(active(range(1, 6)), 8).days, 0);
      final week = active(range(1, 7));
      expect(at(week, 7).shield, isTrue);
      final saved = at(week, 9);
      expect(saved.days, 7);
      expect(saved.shield, isFalse);
      expect(saved.shieldedOn, Day(2026, 11, 8));
      expect(at(week, 10).days, 0, reason: 'نهار ثاني ما تحميهش');
      // 6 أيام بعد الحماية: مازال ما ربح وحدة أخرى.
      expect(at(active([...range(1, 7), ...range(9, 14)]), 16).days, 0);
      expect(at(active([...range(1, 7), ...range(9, 15)]), 17).days, 14);
      // وحدة على الأكثر، حتى بعد 20 نهار.
      expect(at(active(range(1, 20)), 22).days, 20);
      expect(at(active(range(1, 20)), 23).days, 0);
    });

    test('الغياب ما ينقّصش الـ XP، وأيام الدراسة تتحفظ', () {
      final m = Motivation()..markActive(day);
      m.award('lesson:a', 20, day);
      m.studyDays['$day'] = [1, 3];
      final back = Motivation.fromJson(m.toJson());
      expect(back.streak(day.addDays(30)), 0);
      expect(back.totalXp, 20);
      expect(back.studyDays, {
        '$day': [1, 3],
      });
    });

    test('الأسبوع يبدا الاثنين', () {
      expect(weekStart(Day(2026, 12, 7)), Day(2026, 12, 7)); // اثنين
      expect(weekStart(Day(2026, 12, 6)), Day(2026, 11, 30)); // أحد
      expect(weekStart(Day(2027, 1, 1)), Day(2026, 12, 28)); // عام جديد
    });

    test('التمارين تتحفظ وتتقرا بأنواعها', () {
      const exercises = <Exercise>[
        MultipleChoiceExercise(
          prompt: 'p',
          german: 'g',
          answer: 'a',
          distractors: ['b'],
          optionsAreGerman: true,
          explanation: 'e',
          topic: 't',
        ),
        FillBlankExercise(
          sentence: 'Ich ___ Anna.',
          translation: 'أنا آنا.',
          answer: 'bin',
          distractors: ['bist'],
        ),
        WordOrderExercise(sentence: 'Ich bin Anna.', translation: 'x'),
        WordOrderExercise(
          sentence: 'Er kommt heute.',
          translation: 'x',
          alsoCorrect: ['Heute kommt er.'],
        ),
        TypingExercise(prompt: 'اكتب', answer: 'Haus'),
        ListeningExercise(audio: 'Hallo', answer: 'Hallo', distractors: ['Ja']),
      ];
      for (final e in exercises) {
        final back = exerciseFromJson(exerciseToJson(e));
        expect(back.runtimeType, e.runtimeType);
        expect(exerciseKey(back), exerciseKey(e));
        expect(back.explanation, e.explanation);
        expect(back.topic, e.topic);
        if (e is WordOrderExercise) {
          expect((back as WordOrderExercise).alsoCorrect, e.alsoCorrect);
        }
      }
    });
  });

  group('ProgressController', () {
    final exercise = a0Alphabet.exercises.first;

    test('XP: تمرين 5 مرّة وحدة، اختبار 30، درس 20', () async {
      final c = await makeController();
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      expect(c.xpToday, Xp.exercise);
      // سؤال اختبار صحيح ما يعطيش XP وحدو.
      await c.recordAnswer(
        a0Alphabet,
        grammar,
        a0Alphabet.quiz.first,
        correct: true,
        practice: false,
      );
      expect(c.xpToday, 5);
      await completeLesson(c, a0Alphabet);
      expect(c.xpToday, 5 + 2 * Xp.quiz + Xp.lesson);
      // نفس الدرس من جديد ما يعطي شي.
      await completeLesson(c, a0Alphabet);
      expect(c.xpToday, 85);
      expect(c.totalXp, 85);
    });

    test('المراجعة 15 مرّة في النهار، والنص الناجح 40', () async {
      final c = await makeController();
      await completeLesson(c, a0Alphabet);
      final base = c.xpToday;
      final words = a0Alphabet.words;
      await c.recordWordReview(words[0], remembered: true);
      await c.recordWordReview(words[1], remembered: false);
      expect(c.xpToday, base + Xp.review);

      final passage = Course.levels.first.readings.first;
      await c.recordReading(
        passage,
        const ReadingResult(quizPercent: 50, readAloudSkipped: true),
      );
      expect(c.xpToday, base + Xp.review);
      await c.recordReading(
        passage,
        const ReadingResult(quizPercent: 100, readAloudPercent: 95),
      );
      expect(c.xpToday, base + Xp.review + Xp.reading);
      expect(c.achievedOn(c.achievements[5]), isNotNull); // أول نص
    });

    test('السلسلة: النشاط الحقيقي برك', () async {
      final c = await makeController();
      expect(c.streak, 0);
      expect(c.activeToday, isFalse);
      await c.recordStudy(a0Alphabet, grammar);
      expect(c.streak, 1);
      nextDay();
      expect(c.streak, 1);
      expect(c.activeToday, isFalse);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      expect(c.streak, 2);
      // السبت والأحد راحة في الخطة: ما يقطعوهاش. الاثنين يقطعها.
      for (var i = 0; i < 3; i++) {
        nextDay();
      }
      expect(c.streak, 2);
      nextDay();
      expect(c.streak, 0);
    });

    test('الشارات: أول درس وسلسلة 7 أيام', () async {
      final c = await makeController();
      Achievement badge(String id) =>
          c.achievements.firstWhere((b) => b.id == id);
      expect(c.earnedBadgeCount, 0);
      await completeLesson(c, a0Alphabet);
      expect(c.achievedOn(badge('first-lesson')), Day.of(testNow));
      for (var i = 0; i < 6; i++) {
        nextDay();
        await c.recordStudy(a0Greetings, grammar);
      }
      expect(c.streak, 7);
      expect(c.achievedOn(badge('streak-7')), isNotNull);
      expect(c.achievedOn(badge('streak-30')), isNull);
      expect(c.achievements.map((b) => b.id), contains('level-A0'));

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.earnedBadgeCount, c.earnedBadgeCount);
    });

    test('دفتر الأخطاء: يخرج بعد صحيح في يومين مختلفين', () async {
      final c = await makeController();
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      expect(c.mistakes, hasLength(1));
      final mistake = c.mistakes.single;
      expect(mistake.lessonId, a0Alphabet.id);
      expect(c.mistakeLesson(mistake), a0Alphabet);

      await c.recordMistakePractice(mistake, correct: true);
      await c.recordMistakePractice(c.mistakes.single, correct: true);
      expect(c.mistakes, hasLength(1), reason: 'نفس النهار');
      nextDay();
      // الغلطة ترجّع العدّ.
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      expect(c.mistakes.single.correctDays, hasLength(1));
      nextDay();
      await c.recordMistakePractice(c.mistakes.single, correct: true);
      expect(c.mistakes, isEmpty);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.mistakes, isEmpty);
    });

    test('تقرير الأسبوع: الدروس، الكلمات، XP، أضعف مهارة', () async {
      final c = await makeController(); // الخميس 3/12
      await completeLesson(c, a0Alphabet);
      for (var i = 0; i < 6; i++) {
        await c.recordAnswer(
          a0Alphabet,
          vocabulary,
          MultipleChoiceExercise(
            prompt: 'سؤال $i',
            answer: 'a',
            distractors: const ['b'],
          ),
          correct: i == 0,
        );
      }
      for (var i = 0; i < 5; i++) {
        await c.recordAnswer(a0Alphabet, grammar, exercise, correct: true);
      }
      // الدرس يتحسب في نهارو، والتقرير من الاثنين لليوم.
      final r = c.weeklyReport;
      expect(r.from, Day(2026, 11, 30));
      expect(r.to, Day(2026, 12, 3));
      expect(r.lessons, 1);
      expect(r.words, a0Alphabet.words.length);
      expect(r.xp, c.totalXp);
      expect(r.activeDays, 1);
      expect(r.weakestSkill, Skill.vocabulary);

      // المهارات الكل من 80% لفوق: ما فماش مهارة ضعيفة.
      WeeklyReport report(Map<Skill, Tally> skills) => WeeklyReport(
        from: r.from,
        to: r.to,
        lessons: 1,
        words: 0,
        xp: 0,
        activeDays: 1,
        skills: skills,
      );
      expect(
        report(const {
          Skill.grammar: Tally(10, 10),
          Skill.vocabulary: Tally(8, 10),
        }).weakestSkill,
        isNull,
      );
      expect(
        report(const {
          Skill.grammar: Tally(10, 10),
          Skill.vocabulary: Tally(79, 100),
        }).weakestSkill,
        Skill.vocabulary,
      );

      testNow = DateTime(2026, 12, 6, 23); // الأحد: نفس الأسبوع
      expect(c.weeklyReport.lessons, 1);
      testNow = DateTime(2026, 12, 7, 1); // الاثنين: من الصفر
      expect(c.weeklyReport.isEmpty, isTrue);
      expect(c.weeklyReport.from, Day(2026, 12, 7));
    });

    test('التذكيرات تتعاود جدولتها مع الخطة والنشاط', () async {
      final c = await makeController(); // الخميس 3/12، 12:00
      final scheduler = NoReminders();
      c.reminders = scheduler;
      await c.saveStudyPlan(plan);
      final today = scheduler.last.where(
        (r) => Day.of(r.at) == Day.of(testNow),
      );
      expect(today, hasLength(1));
      expect(today.first.body, contains(a0Alphabet.title));

      await c.recordStudy(a0Alphabet, grammar);
      await Future<void>.delayed(Duration.zero);
      expect(
        scheduler.last.where((r) => Day.of(r.at) == Day.of(testNow)),
        isEmpty,
      );
    });
  });

  group('الواجهة', () {
    testWidgets('الرئيسية: السلسلة وXP', (tester) async {
      final c = await pumpApp(tester);
      expect(find.byKey(const ValueKey('home-streak')), findsOneWidget);
      expect(find.byKey(const ValueKey('home-xp')), findsOneWidget);
      await c.recordAnswer(
        a0Alphabet,
        grammar,
        a0Alphabet.exercises.first,
        correct: true,
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('home-xp')),
          matching: find.text('5'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('«تقدّمي»: التقرير والشارات ودفتر الأخطاء', (tester) async {
      final c = await pumpApp(tester);
      final exercise = a0Alphabet.exercises.firstWhere(
        (e) => e is MultipleChoiceExercise,
      );
      await c.recordAnswer(a0Alphabet, grammar, exercise, correct: false);
      await tester.tap(find.text(arL10n.navProgress));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('weekly-report')));
      expect(find.byKey(const ValueKey('weekly-report')), findsOneWidget);

      await scrollTo(tester, find.byKey(const ValueKey('mistakes-tile')));
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-tile')));
      expect(
        find.byKey(ValueKey('mistakes-lesson-${a0Alphabet.id}')),
        findsOneWidget,
      );
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-practice')));
      await answerCurrent(tester, correctly: true);
      expect(find.byKey(const ValueKey('mistakes-summary')), findsOneWidget);
      expect(c.mistakes.single.correctDays, hasLength(1));
      await tapVisible(tester, find.byKey(const ValueKey('mistakes-done')));
      expect(find.byKey(const ValueKey('mistakes-practice')), findsOneWidget);
    });

    testWidgets('«تقدّمي»: الرحلة، رسم الأسبوع، المهارات، والشارات', (
      tester,
    ) async {
      final c = await pumpApp(tester, {
        'placement.level': 'A1',
        'progress.completed_lessons': ['a1-01-numbers'],
        'motivation': jsonEncode({
          'xp': {'2026-12-01': 60, '2026-12-03': 25},
          'active': ['2026-12-01', '2026-12-02', '2026-12-03'],
          'badges': {'first-lesson': '2026-12-01'},
        }),
      });
      await tester.tap(find.text(arL10n.navProgress));
      await tester.pumpAndSettle();
      Finder key(String k) => find.byKey(ValueKey(k));
      Finder inside(String k, String text) =>
          find.descendant(of: key(k), matching: find.textContaining(text));

      expect(inside('progress-journey', arL10n.journeyTravel), findsOneWidget);
      expect(inside('progress-journey', '1/35'), findsOneWidget);

      // الثلاثاء (أحسن نهار) واليوم برقمهم؛ الجمعة مازالت.
      await scrollTo(tester, key('week-xp-1'));
      expect(inside('week-xp-1', '60'), findsOneWidget);
      expect(inside('week-xp-3', '25'), findsOneWidget);
      double bar(int i) => tester
          .getSize(
            find.descendant(
              of: key('week-xp-$i'),
              matching: find.byType(TweenAnimationBuilder<double>),
            ),
          )
          .height;
      expect(bar(1), greaterThan(bar(3)));
      expect(bar(4), 0);
      await tapVisible(tester, key('week-xp-1'));
      expect(
        find.text(arL10n.weeklyChartDay(arL10n.weekdayTuesday, 60)),
        findsOneWidget,
      );
      await tester.pumpAndSettle(const Duration(seconds: 3));

      await scrollTo(tester, key('skill-conversation'));
      expect(inside('skill-grammar', '1 / 35'), findsOneWidget);
      expect(inside('skill-vocabulary', '23 / 805'), findsOneWidget);

      await scrollTo(tester, key('badge-streak-7'));
      expect(inside('badge-first-lesson', '01/12'), findsOneWidget);
      expect(inside('badge-streak-7', arL10n.badgeStreak7How), findsOneWidget);
      expect(inside('badge-streak-7', '3 / 7'), findsOneWidget);
      expect(c.badgeProgress(c.achievements.first), isNull);
      // A0: ما فيهش استماع ولا كتابة ولا محادثة.
      expect(c.skillProgress(c.levelDefinitions.first).map((s) => s.area), [
        SkillArea.grammar,
        SkillArea.vocabulary,
        SkillArea.reading,
      ]);
    });
  });
}
