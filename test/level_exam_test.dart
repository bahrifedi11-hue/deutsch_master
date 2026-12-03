import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/a0_level_exam.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'exam_test.dart' show FakeSpeaker, answerSection;
import 'helpers.dart';

/// نتيجة امتحان شامل من نقاط الأقسام (score, max).
ExamResult levelResult(List<(int, int)> sections) => ExamResult(
  scores: [
    for (var i = 0; i < sections.length; i++)
      SectionScore(
        kind: ExamSectionKind.values[i],
        score: sections[i].$1,
        max: sections[i].$2,
      ),
  ],
  finishedAt: DateTime(2026),
  minTotalPercent: levelExamTotalPercent,
);

ExamResult passingResult() => levelResult(const [(12, 12), (8, 8), (8, 8)]);

void main() {
  final a0 = Course.levels.first;

  group('قاعدة النجاح في الامتحان الشامل', () {
    test('70% في المجموع و60% في كل قسم = ناجح', () {
      // 9/12 = 75%، 6/8 = 75%، 5/8 = 62.5% → المجموع 20/28 = 71%.
      final r = levelResult(const [(9, 12), (6, 8), (5, 8)]);
      expect(r.percent, 71);
      expect(r.passed, isTrue);
    });

    test('70% بالضبط تنجح، و69% ما تنجحش', () {
      expect(levelResult(const [(70, 100)]).passed, isTrue);
      expect(levelResult(const [(69, 100)]).passed, isFalse);
    });

    test('69.5% تتعرض 69% وما تنجحش (ما فماش تقريب للفوق)', () {
      final r = levelResult(const [(139, 200)]);
      expect(r.percent, 69);
      expect(r.passed, isFalse);
    });

    test('مجموع عالي مع قسم تحت 60% = غير ناجح', () {
      // 12/12، 8/8، 4/8 = 50% → المجموع 24/28 = 85%.
      final r = levelResult(const [(12, 12), (8, 8), (4, 8)]);
      expect(r.percent, 85);
      expect(r.passed, isFalse);
    });

    test('التدريبات ما عندهاش شرط على المجموع: 60% في كل قسم تكفي', () {
      final r = ExamResult(
        scores: const [
          SectionScore(kind: ExamSectionKind.reading, score: 6, max: 10),
        ],
        finishedAt: DateTime(2026),
      );
      expect(r.passed, isTrue);
    });

    test('الحفظ والتحميل يحافظو على الشرط والدروس الضعيفة', () {
      final r = ExamResult(
        scores: const [
          SectionScore(kind: ExamSectionKind.grammar, score: 7, max: 10),
        ],
        finishedAt: DateTime(2026),
        minTotalPercent: 70,
        weakLessonIds: const ['a0-07-family'],
      );
      final back = ExamResult.fromJson(r.toJson());
      expect(back.minTotalPercent, 70);
      expect(back.weakLessonIds, ['a0-07-family']);
      expect(back.passed, isTrue);
    });
  });

  group('التوجيه حسب النتيجة', () {
    LevelExamGuidance of(int score) =>
        LevelExamGuidance.of(levelResult([(score, 100)]));

    test('90% وأكثر: متفوّق', () {
      expect(of(100), LevelExamGuidance.excellent);
      expect(of(90), LevelExamGuidance.excellent);
    });

    test('من 70 إلى 89%: ناجح', () {
      expect(of(89), LevelExamGuidance.passed);
      expect(of(70), LevelExamGuidance.passed);
    });

    test('من 50 إلى 69%: يحتاج مراجعة', () {
      expect(of(69), LevelExamGuidance.needsReview);
      expect(of(50), LevelExamGuidance.needsReview);
    });

    test('تحت 50%: يعيد المستوى', () {
      expect(of(49), LevelExamGuidance.repeatLevel);
      expect(of(0), LevelExamGuidance.repeatLevel);
    });

    test('مجموع عالي وقسم تحت 60%: يحتاج مراجعة، موش ناجح', () {
      expect(
        LevelExamGuidance.of(levelResult(const [(12, 12), (8, 8), (4, 8)])),
        LevelExamGuidance.needsReview,
      );
      expect(
        LevelExamGuidance.of(levelResult(const [(20, 20), (20, 20), (1, 8)])),
        LevelExamGuidance.needsReview,
      );
    });

    test('الأسماء', () {
      expect(LevelExamGuidance.excellent.label, 'متفوّق');
      expect(LevelExamGuidance.passed.label, 'ناجح');
      expect(LevelExamGuidance.needsReview.label, 'يحتاج مراجعة');
      expect(LevelExamGuidance.repeatLevel.label, 'يعيد المستوى');
    });
  });

  group('فتح المستويات', () {
    test('الامتحان الشامل مقفل حتى تكمل الدروس العشرة', () async {
      final c = await makeController({
        'progress.completed_lessons': [
          for (final l in a0.lessons.take(9)) l.id,
        ],
      });
      expect(c.isLevelExamUnlocked(a0), isFalse);
      expect(c.pendingLevelExam, isNull);

      await c.completeAllLessons('A0');
      expect(c.isLevelExamUnlocked(a0), isTrue);
      expect(c.pendingLevelExam?.id, a0LevelExam.id);
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.isExamLevelUnlocked('A1'), isFalse);
    });

    test('النجاح يفتح A1 في «تعلّم» والخريطة و«امتحانات»، ويتحفظ', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await c.recordExamResult(a0LevelExam, passingResult());

      expect(c.isLevelExamPassed('A0'), isTrue);
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.levels[1].isUnlocked, isTrue);
      expect(c.isExamLevelUnlocked('A1'), isTrue);
      expect(c.isExamLevelUnlocked('A2'), isFalse);
      expect(c.pendingLevelExam, isNull);

      final reloaded = await ProgressController.load();
      expect(reloaded.isLevelUnlocked('A1'), isTrue);
      expect(reloaded.isExamLevelUnlocked('A1'), isTrue);
    });

    test('الرسوب ما يفتحش A1، ومحاولة أضعف بعد النجاح ما تسكّرهوش', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');

      await c.recordExamResult(
        a0LevelExam,
        levelResult(const [(12, 12), (8, 8), (4, 8)]),
      );
      expect(c.isLevelUnlocked('A1'), isFalse);

      await c.recordExamResult(a0LevelExam, passingResult());
      await c.recordExamResult(a0LevelExam, levelResult(const [(1, 28)]));
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.examResult(a0LevelExam.id)!.passed, isFalse);
    });

    test('أحسن نتيجة: الناجحة تبقى حتى بعد محاولة أضعف، وتتحفظ', () async {
      final c = await makeController();
      await c.recordExamResult(a0LevelExam, levelResult(const [(27, 28)]));
      await c.recordExamResult(a0LevelExam, levelResult(const [(8, 28)]));
      expect(c.examResult(a0LevelExam.id)!.percent, 28);
      expect(c.bestExamResult(a0LevelExam.id)!.percent, 96);

      // 85% راسبة (قسم تحت 60%) ما تغلبش 75% ناجحة.
      final c2 = await makeController();
      await c2.recordExamResult(
        a0LevelExam,
        levelResult(const [(9, 12), (6, 8), (6, 8)]),
      );
      await c2.recordExamResult(
        a0LevelExam,
        levelResult(const [(12, 12), (8, 8), (4, 8)]),
      );
      expect(c2.bestExamResult(a0LevelExam.id)!.percent, 75);
      expect(
        (await ProgressController.load())
            .bestExamResult(a0LevelExam.id)!
            .percent,
        75,
      );
    });
  });

  group('المحتوى', () {
    test('A0 فيه 10 دروس، والامتحان الشامل مربوط بدروسو', () {
      expect(a0.lessons, hasLength(10));
      expect(a0.levelExam, same(a0LevelExam));
      expect(a0LevelExam.sections.map((s) => s.kind), [
        ExamSectionKind.grammar,
        ExamSectionKind.reading,
        ExamSectionKind.listening,
      ]);
      final lessonIds = {for (final l in a0.lessons) l.id};
      final questions = [for (final s in a0LevelExam.sections) ...s.questions];
      expect(questions.map((q) => q.id).toSet(), hasLength(questions.length));
      for (final q in questions) {
        expect(lessonIds, contains(q.lessonId), reason: q.id);
      }
    });

    test('أسماء الدروس ما تتكرّرش', () {
      final ids = [
        for (final level in Course.levels) ...level.lessons.map((l) => l.id),
      ];
      expect(ids.toSet(), hasLength(ids.length));
    });
  });

  group('الواجهة', () {
    late FakeSpeaker speaker;
    setUp(() {
      speaker = FakeSpeaker();
      ExamScreen.createSpeaker = () => speaker;
    });
    tearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);

    Future<void> openLevelExam(WidgetTester tester) async {
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();
      await tapVisible(
        tester,
        find.byKey(const ValueKey('debug-complete-lessons')),
      );
      final tile = find.byKey(const ValueKey('level-exam-A0'));
      await scrollTo(tester, tile);
      await tapVisible(tester, tile);
      await tapVisible(tester, find.text('ابدأ الامتحان'));
    }

    Future<void> runSection(
      WidgetTester tester,
      ExamSection section, {
      int? correct,
    }) async {
      await tapVisible(tester, find.text('ابدأ القسم'));
      await answerSection(tester, section, correct: correct);
      await tapVisible(tester, find.text('إنهاء القسم'));
    }

    testWidgets('زرّ المطوّر ← الامتحان كامل صحيح ← متفوّق ويتفتح A1', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await openLevelExam(tester);
      for (final s in a0LevelExam.sections) {
        await runSection(tester, s);
      }

      expect(find.text('متفوّق'), findsOneWidget);
      expect(find.text('28 / 28'), findsOneWidget);
      expect(find.byKey(const ValueKey('next-level-unlocked')), findsOneWidget);
      expect(progress.isLevelUnlocked('A1'), isTrue);

      // «تعلّم» يعرض A1 مفتوح.
      await tapVisible(tester, find.text('رجوع'));
      await scrollTo(tester, find.byKey(const ValueKey('level-A1')));
      expect(
        find.textContaining('دروس هذا المستوى قيد الإعداد'),
        findsOneWidget,
      );
    });

    testWidgets('بطاقة الامتحان في «تعلّم» تعرض أحسن نتيجة بعد النجاح', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await progress.recordExamResult(
        a0LevelExam,
        levelResult(const [(12, 12), (8, 8), (7, 8)]),
      );
      await progress.recordExamResult(
        a0LevelExam,
        levelResult(const [(2, 12), (2, 8), (4, 8)]),
      );
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('level-exam-A0')));
      expect(find.text('ناجح · أحسن نتيجة 96%'), findsOneWidget);
      expect(find.textContaining('28%'), findsNothing);
    });

    testWidgets('قسم تحت 60%: يحتاج مراجعة مع الدروس اللي غلط فيها', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await openLevelExam(tester);
      final [grammar, reading, listening] = a0LevelExam.sections;
      await runSection(tester, grammar);
      await runSection(tester, reading);
      // الاستماع: 4 من 8 = 50%.
      await runSection(tester, listening, correct: 4);

      expect(find.text('يحتاج مراجعة'), findsOneWidget);
      expect(find.text('24 / 28'), findsOneWidget);
      expect(progress.isLevelUnlocked('A1'), isFalse);

      // الأسئلة الغالطة h5–h8: الأيام، العائلة، sein/haben، التحية.
      final weak = [for (final q in listening.questions.skip(4)) q.lessonId!];
      for (final id in weak) {
        expect(find.byKey(ValueKey('review-$id')), findsOneWidget, reason: id);
      }
      expect(find.byKey(const ValueKey('review-a0-04-numbers')), findsNothing);
      expect(progress.examResult(a0LevelExam.id)!.weakLessonIds, weak);
    });
  });
}
