// امتحان الرجوع بعد غياب: وقتاش يلزم، الأسئلة، والنتائج الأربعة.
import 'dart:math';

import 'package:deutsch_master/data/comeback_questions.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/comeback.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/placement.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/comeback/comeback_screen.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';
import 'level_exam_test.dart' show levelResult;

Finder _key(String key) => find.byKey(ValueKey(key));

List<Lesson> _lessons(String code) =>
    Course.levels.firstWhere((l) => l.code == code).lessons;

/// طالب كمّل أوّل [count] دروس في [level]، وآخر نشاط من [days] يوم.
Map<String, Object> _away(
  int days, {
  String level = 'A0',
  int count = 8,
  String? placement,
}) {
  final last = DateTime(2026, 12, 3).subtract(Duration(days: days));
  String two(int n) => '$n'.padLeft(2, '0');
  return {
    'progress.completed_lessons': [
      for (final l in _lessons(level).take(count)) l.id,
    ],
    'motivation':
        '{"active":["${last.year}-${two(last.month)}-${two(last.day)}"],'
        '"xp":{"2026-10-01":120},"keys":[]}',
    'placement.level': ?placement,
  };
}

/// أجوبة بـ[correct] صحاح من 12.
List<(ComebackQuestion, bool)> _answers(ProgressController c, int correct) => [
  for (final (i, q) in comebackQuestions(
    c.comebackLessons,
    arL10n,
    Random(1),
  ).indexed)
    (q, i < correct),
];

Future<void> _redo(ProgressController c, Lesson lesson) async {
  for (final part in LessonPart.values) {
    await c.recordStudy(lesson, part);
    await c.recordQuizAttempt(
      lesson,
      part,
      QuizResult(correct: 10, total: 10, passPercent: part.passPercent),
    );
  }
}

void main() {
  group('وقتاش', () {
    test('من 7 أيام، وبدروس مكتملة برك', () async {
      expect((await makeController(_away(6))).comebackDays, isNull);
      expect((await makeController(_away(7))).comebackDays, 7);
      expect((await makeController(_away(40))).comebackDays, 40);
      expect((await makeController(_away(40, count: 0))).comebackDays, isNull);
      expect((await makeController()).comebackDays, isNull);
    });
  });

  test('الأسئلة: 12 مختلفين، من آخر 6 دروس، زوز لكل درس', () async {
    for (final level in Course.levels) {
      for (final count in [1, 3, 8]) {
        final lessons = level.lessons.take(count).toList();
        final questions = comebackQuestions(lessons, arL10n, Random(3));
        expect(questions, hasLength(12), reason: '${level.code} $count');
        expect(questions.map((q) => q.exercise).toSet(), hasLength(12));
        final used = {for (final q in questions) q.lesson.id};
        expect(used, {for (final l in lessons.skip(max(0, count - 6))) l.id});
        expect({for (final q in questions) q.part}, hasLength(2));
      }
    }
  });

  group('النتيجة', () {
    test('50% ولا أكثر: يكمّل، بلا مراجعة', () async {
      final c = await makeController(_away(45));
      final outcome = await c.recordComeback(45, _answers(c, 6));
      expect(outcome.percent, 50);
      expect(outcome.passed, isTrue);
      expect(outcome.review, isEmpty);
      expect(c.nextLesson!.isReview, isFalse);
      // نشاط اليوم: ما يتعاودش.
      expect(c.comebackDays, isNull);
    });

    test('أقلّ من 50%: آخر 3 ضعاف، والتقدّم ما ينقصش', () async {
      final c = await makeController(_away(10));
      final before = (
        c.levels.first.completedLessons,
        c.totalXp,
        c.learnedWordCount,
      );
      final outcome = await c.recordComeback(10, _answers(c, 0));
      expect(outcome.lowered, isFalse);
      expect(
        [for (final l in outcome.review) l.id],
        [for (final l in _lessons('A0').sublist(5, 8)) l.id],
      );
      expect((
        c.levels.first.completedLessons,
        c.totalXp,
        c.learnedWordCount,
      ), before);
      final next = c.nextLesson!;
      expect(next.lesson.id, outcome.review.first.id);
      expect((next.isReview, next.afterBreak), (true, true));

      // يقعد بعد إعادة الفتح، ويوفى كي يعاودهم.
      final again = await ProgressController.load(clock: testClock);
      expect(again.nextLesson!.lesson.id, outcome.review.first.id);
      for (final l in outcome.review) {
        await _redo(again, l);
      }
      expect(again.nextLesson!.isReview, isFalse);
      expect(again.nextLesson!.lesson.id, _lessons('A0')[8].id);
    });

    test('30 يوم وأقلّ من 40%: مستوى لتحت (بدا بالاختبار)', () async {
      final c = await makeController(_away(30, level: 'A2', placement: 'A2'));
      expect(c.currentLevel.code, 'A2');
      final outcome = await c.recordComeback(30, _answers(c, 4)); // 33%
      expect((outcome.loweredFrom, outcome.loweredTo), ('A2', 'A1'));
      expect(c.currentLevel.code, 'A1');
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.isLevelUnlocked('A2'), isFalse);
      // دروس A2 تقعد مكتملة.
      expect(c.levels[2].completedLessons, 8);

      // اختبار تحديد المستوى يرجّعو لفوق.
      await c.recordPlacement(
        PlacementResult(
          levelCode: 'A2',
          percent: 80,
          skillPercents: const {},
          takenOn: c.today,
        ),
      );
      expect(c.currentLevel.code, 'A2');
    });

    test('مستوى نجح فيه قبل: يراجع آخر 5 دروس ويرجع يتفتح', () async {
      final c = await makeController(_away(31));
      // نجح في A0 وكمّل 8 دروس في A1.
      c.developerMode = true;
      await c.completeAllLessons('A0');
      c.developerMode = false;
      for (final exam in Course.levels.first.levelExams) {
        await c.recordExamResult(exam, levelResult(100));
      }
      for (final l in _lessons('A1').take(8)) {
        await _redo(c, l);
      }
      expect(c.isLevelPassed('A0'), isTrue);
      expect(c.currentLevel.code, 'A1');

      final outcome = await c.recordComeback(31, _answers(c, 2));
      expect(outcome.loweredTo, 'A0');
      expect(outcome.review, hasLength(5));
      expect(c.currentLevel.code, 'A0');
      expect(c.isLevelUnlocked('A1'), isFalse);
      // المستوى يقعد ناجح.
      expect(c.isLevelPassed('A0'), isTrue);

      for (final l in outcome.review) {
        await _redo(c, l);
      }
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.currentLevel.code, 'A1');
      expect(c.levels[1].completedLessons, 8);
    });

    test('30 يوم و40%، ولا 29 يوم، ولا A0: مراجعة، موش نزول', () async {
      final a1 = _away(30, level: 'A1', placement: 'A1');
      var c = await makeController(a1);
      expect(c.comebackOutcome(30, _answers(c, 5)).lowered, isFalse); // 41%
      expect(c.comebackOutcome(29, _answers(c, 0)).lowered, isFalse);
      expect(c.comebackOutcome(30, _answers(c, 4)).lowered, isTrue);
      c = await makeController(_away(60));
      expect(c.comebackOutcome(60, _answers(c, 0)).lowered, isFalse);
      expect(c.comebackOutcome(60, _answers(c, 0)).review, hasLength(3));
    });

    test('المراجعة تتزامن', () async {
      final c = await makeController(_away(10));
      await c.recordComeback(10, _answers(c, 0));
      final data = c.store.exportPart(SyncPart.core);
      final other = await makeController();
      await other.applySynced(SyncPart.core, data);
      expect(other.nextLesson!.afterBreak, isTrue);
    });
  });

  group('الشاشة', () {
    for (final language in AppLanguage.values) {
      testWidgets('إجباري، ويكمّل للتبويبات (${language.name})', (
        tester,
      ) async {
        useOpenLanguages({...AppLanguage.values});
        ComebackScreen.createRandom = () => Random(1);
        addTearDown(() => ComebackScreen.createRandom = Random.new);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final c = await pumpApp(
          tester,
          _away(30, level: 'A1', placement: 'A1'),
        );
        tester.view.physicalSize = const Size(960, 1920); // 320×640
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(language.locale);

        expect(find.text(l10n.comebackTitle), findsOneWidget);
        expect(find.byType(AppNavBar), findsNothing);
        expect(find.byType(BackButton), findsNothing);
        await tapVisible(tester, _key('comeback-start'));
        for (var i = 0; i < comebackQuestionCount; i++) {
          final view = tester.widget<ExerciseView>(find.byType(ExerciseView));
          view.onDone(false);
          await tester.pumpAndSettle();
        }
        expect(_key('comeback-message'), findsOneWidget);
        expect(find.byType(AppNavBar), findsNothing);
        await tapVisible(tester, _key('comeback-done'));
        expect(find.byType(AppNavBar), findsOneWidget);
        expect(c.currentLevel.code, 'A0');
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('التجربة من أدوات المطوّر ما تسجّل شي', (tester) async {
      final c = await pumpApp(tester, _away(1));
      final before = c.store.exportPart(SyncPart.core);
      ComebackScreen.openPreview(
        tester.element(find.byType(AppNavBar)),
        30,
      ).ignore();
      await tester.pumpAndSettle();
      await tapVisible(tester, _key('comeback-start'));
      for (var i = 0; i < comebackQuestionCount; i++) {
        tester.widget<ExerciseView>(find.byType(ExerciseView)).onDone(false);
        await tester.pumpAndSettle();
      }
      await tapVisible(tester, _key('comeback-done'));
      expect(find.byType(AppNavBar), findsOneWidget);
      expect(c.store.exportPart(SyncPart.core), before);
    });
  });

  test('الشارة وبطاقة «تابع»: نفس المستوى كي الامتحانات تستنّى', () async {
    final c = await makeController(_away(1, count: 10));
    expect(c.nextLesson, isNull);
    expect(c.pendingLevelExam!.levelCode, 'A0');
    expect(c.currentLevel.code, 'A0');
  });
}
