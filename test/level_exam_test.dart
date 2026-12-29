import 'dart:convert';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/a0_level_exam.dart';
import 'package:deutsch_master/data/exams/a1_lesson_ids.dart';
import 'package:deutsch_master/data/lessons/a0_family.dart';
import 'package:deutsch_master/data/lessons/a0_numbers.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'exam_test.dart' show answerSection;
import 'helpers.dart';
import 'support/exam_words.dart';

/// نتيجة امتحان شامل بنسبة [percent] من 100، ونقاط الدروس [lessons].
ExamResult levelResult(
  int percent, {
  Map<String, LessonScore> lessons = const {},
}) => ExamResult(
  scores: [
    SectionScore(kind: ExamSectionKind.grammar, score: percent, max: 100),
  ],
  finishedAt: DateTime(2026),
  minTotalPercent: levelExamPassPercent,
  minSectionPercent: a0LevelExam.minSectionPercent,
  lessonScores: lessons,
);

/// نتيجة امتحان شامل من نقاط الأقسام (score, max): القواعد، القراءة،
/// الاستماع.
ExamResult sections(List<(int, int)> scores) => ExamResult(
  scores: [
    for (var i = 0; i < scores.length; i++)
      SectionScore(
        kind: [
          ExamSectionKind.grammar,
          ExamSectionKind.reading,
          ExamSectionKind.listening,
        ][i],
        score: scores[i].$1,
        max: scores[i].$2,
      ),
  ],
  finishedAt: DateTime(2026),
  minTotalPercent: a0LevelExam.minTotalPercent,
  minSectionPercent: a0LevelExam.minSectionPercent,
);

void main() {
  final a0 = Course.levels.first;

  /// ينجح في امتحانات A0 الشاملة من 2 لـ 10 بنسبة [percent].
  Future<void> passOtherExams(ProgressController c, int percent) async {
    for (final e in a0.levelExams.skip(1)) {
      await c.recordExamResult(e, levelResult(percent));
    }
  }

  group('قاعدة النجاح في امتحان شامل', () {
    test('70% تنجح، و69% ما تنجحش (التقريب للأسفل)', () {
      expect(levelResult(70).passed, isTrue);
      expect(levelResult(69).passed, isFalse);
      final r = ExamResult(
        scores: const [
          SectionScore(kind: ExamSectionKind.grammar, score: 139, max: 200),
        ],
        finishedAt: DateTime(2026),
        minTotalPercent: levelExamPassPercent,
        minSectionPercent: 60,
      );
      expect(r.percent, 69);
      expect(r.passed, isFalse);
    });

    test('الامتحان الشامل: 70% في المجموع و60% في كل قسم', () {
      expect(a0LevelExam.minTotalPercent, 70);
      expect(a0LevelExam.minSectionPercent, 60);
      // 9/12 = 75%، 6/8 = 75%، 5/8 = 62% ← المجموع 20/28 = 71%.
      final r = sections(const [(9, 12), (6, 8), (5, 8)]);
      expect(r.percent, 71);
      expect(r.passed, isTrue);
    });

    test('مجموع عالي مع قسم تحت 60% = راسب', () {
      // 12/12، 8/8، 4/8 = 50% ← المجموع 24/28 = 85%.
      final r = sections(const [(12, 12), (8, 8), (4, 8)]);
      expect(r.percent, 85);
      expect(r.passed, isFalse);
      expect(LevelExamGuidance.of(r), LevelExamGuidance.failed);
    });

    test('60% بالضبط في قسم تكفي، و59% ما تكفيش', () {
      expect(sections(const [(60, 100), (100, 100)]).passed, isTrue);
      expect(sections(const [(59, 100), (100, 100)]).passed, isFalse);
    });

    test('كل الأقسام فوق 60% لكن المجموع تحت 70% = راسب', () {
      final r = sections(const [(65, 100), (65, 100), (65, 100)]);
      expect(r.percent, 65);
      expect(r.passed, isFalse);
    });

    test('التدريبات تقعد بـ 60% في كل قسم', () {
      final r = ExamResult(
        scores: const [
          SectionScore(kind: ExamSectionKind.reading, score: 6, max: 10),
          SectionScore(kind: ExamSectionKind.listening, score: 5, max: 10),
        ],
        finishedAt: DateTime(2026),
      );
      expect(r.passed, isFalse);
    });

    test('التقييم: 90+ متفوّق، 80–89 ناجح، 70–79 مقبول، تحت 70 غير ناجح', () {
      LevelExamGuidance of(int p) => LevelExamGuidance.of(levelResult(p));
      expect(of(90), LevelExamGuidance.excellent);
      expect(of(89), LevelExamGuidance.passed);
      expect(of(80), LevelExamGuidance.passed);
      expect(of(79), LevelExamGuidance.acceptable);
      expect(of(70), LevelExamGuidance.acceptable);
      expect(of(69), LevelExamGuidance.failed);
    });

    test('الحفظ والتحميل يحافظو على الشروط ونقاط الدروس', () {
      final r = levelResult(
        75,
        lessons: {a0Family.id: const LessonScore(1, 3)},
      );
      final back = ExamResult.fromJson(r.toJson());
      expect(back.minTotalPercent, 70);
      expect(back.minSectionPercent, 60);
      expect(back.lessonScores[a0Family.id]!.correct, 1);
      expect(back.lessonScores[a0Family.id]!.total, 3);
      expect(back.passed, isTrue);
    });
  });

  group('المستوى: 10 امتحانات، معدّل 80% ولا امتحان تحت 70%', () {
    test('عشرة امتحانات في المستوى، مرقّمة من 1 لـ 10، بمفاتيح ثابتة', () {
      expect(levelExamsPerLevel, 10);
      expect(a0.levelExams, hasLength(10));
      expect(a0.levelExams.first, same(a0LevelExam));
      expect(a0.levelExams.map((e) => e.number), [
        for (var n = 1; n <= 10; n++) n,
      ]);
      expect(a0.levelExams.map((e) => e.id), [
        'a0-level-exam',
        for (var n = 2; n <= 10; n++) 'a0-level-exam-$n',
      ]);
      for (final e in a0.levelExams) {
        expect(e.levelCode, 'A0');
        expect(e.minTotalPercent, 70);
        expect(e.minSectionPercent, 60);
      }
    });

    test('الامتحانات مقفولة حتى تكمل الدروس العشرة', () async {
      final c = await makeController({
        'progress.completed_lessons': [
          for (final l in a0.lessons.take(9)) l.id,
        ],
      });
      expect(c.isLevelExamUnlocked(a0), isFalse);
      expect(c.canTakeLevelExam(a0LevelExam), isFalse);
      expect(c.pendingLevelExam, isNull);

      await c.completeAllLessons('A0');
      expect(c.isLevelExamUnlocked(a0), isTrue);
      expect(c.canTakeLevelExam(a0LevelExam), isTrue);
      expect(c.pendingLevelExam?.id, a0LevelExam.id);
    });

    test(
      'ناجح بـ 75%: الامتحان ناجح لكن المعدّل تحت 80%، A1 يقعد مقفل',
      () async {
        final c = await makeController();
        await c.completeAllLessons('A0');
        await c.recordExamResult(a0LevelExam, levelResult(75));

        expect(c.isExamPassed(a0LevelExam), isTrue);
        final s = c.levelStanding(a0);
        expect(s.passedCount, 1);
        expect(s.average, 75);
        expect(s.levelPassed, isFalse);
        // الامتحان الجاي: اللي ما نجحش فيه.
        expect(c.pendingLevelExam?.number, 2);

        // نجح في العشرة لكن المعدّل 75%: A1 يقعد مقفل.
        await passOtherExams(c, 75);
        final all = c.levelStanding(a0);
        expect(all.passedCount, 10);
        expect(all.average, 75);
        expect(all.levelPassed, isFalse);
        expect(c.isLevelUnlocked('A1'), isFalse);
        // يقدر يعاود باش يطلّع المعدّل.
        expect(c.pendingLevelExam, isNotNull);
        expect(c.canTakeLevelExam(a0LevelExam), isTrue);
      },
    );

    test(
      '80%: المستوى ناجح ويتفتح A1 في «تعلّم» و«امتحانات»، ويتحفظ',
      () async {
        final c = await makeController();
        await c.completeAllLessons('A0');
        for (final e in a0.levelExams.take(9)) {
          await c.recordExamResult(e, levelResult(80));
        }
        // 9 من 10 برك: المستوى موش ناجح.
        expect(c.levelStanding(a0).passedCount, 9);
        expect(c.levelStanding(a0).levelPassed, isFalse);
        expect(c.isLevelUnlocked('A1'), isFalse);
        expect(c.pendingLevelExam?.number, 10);

        await c.recordExamResult(a0.levelExams.last, levelResult(80));
        expect(c.levelStanding(a0).levelPassed, isTrue);
        expect(c.isLevelPassed('A0'), isTrue);
        expect(c.isLevelUnlocked('A1'), isTrue);
        expect(c.levels[1].isUnlocked, isTrue);
        expect(c.isExamLevelUnlocked('A1'), isTrue);
        expect(c.isExamLevelUnlocked('A2'), isFalse);
        expect(c.pendingLevelExam, isNull);

        final reloaded = await ProgressController.load(clock: testClock);
        expect(reloaded.isLevelUnlocked('A1'), isTrue);
      },
    );

    test('معدّل 80% ما يكفيش كان فما امتحان راسب', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await passOtherExams(c, 95);
      await c.recordExamResult(a0LevelExam, levelResult(60));
      final s = c.levelStanding(a0);
      expect(s.passedCount, 9);
      expect(s.levelPassed, isFalse);
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.pendingLevelExam?.id, a0LevelExam.id);

      await c.recordExamResult(a0LevelExam, levelResult(70));
      // (95×9 + 70) / 10 = 92.
      expect(c.levelStanding(a0).average, 92);
      expect(c.isLevelUnlocked('A1'), isTrue);
    });

    test('قسم تحت 60% يحسب محاولة راسبة، ويقعد A1 مقفل', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await c.recordExamResult(
        a0LevelExam,
        sections(const [(12, 12), (8, 8), (4, 8)]),
      );
      expect(c.isExamPassed(a0LevelExam), isFalse);
      expect(c.attemptsLeft(a0LevelExam), 2);
      expect(c.levelStanding(a0).passedCount, 0);
      expect(c.isLevelUnlocked('A1'), isFalse);
    });

    test('أحسن نتيجة: 75% ناجحة تغلب 85% راسبة بقسم تحت 60%', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await c.recordExamResult(
        a0LevelExam,
        sections(const [(9, 12), (6, 8), (6, 8)]),
      );
      await c.recordExamResult(
        a0LevelExam,
        sections(const [(12, 12), (8, 8), (4, 8)]),
      );
      expect(c.bestExamResult(a0LevelExam.id)!.percent, 75);
      expect(c.isExamPassed(a0LevelExam), isTrue);
    });

    test('محاولة أضعف بعد النجاح ما تسكّرش A1 وما تمسحش أحسن نتيجة', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await passOtherExams(c, 90);
      await c.recordExamResult(a0LevelExam, levelResult(95));
      expect(c.isLevelUnlocked('A1'), isTrue);
      await c.recordExamResult(a0LevelExam, levelResult(20));
      expect(c.isLevelUnlocked('A1'), isTrue);
      expect(c.levelStanding(a0).average, 90);
      expect(c.examResult(a0LevelExam.id)!.percent, 20);
      expect(c.bestExamResult(a0LevelExam.id)!.percent, 95);
      expect(c.examAttempts(a0LevelExam).failures, 0);
    });

    test('النجاح القديم في امتحان واحد ما يفتحش A1: لازم العشرة', () async {
      final c = await makeController({
        'progress.completed_lessons': [for (final l in a0.lessons) l.id],
        'exams.last_result.a0-level-exam': jsonEncode(
          sections(const [(3, 12), (2, 8), (2, 8)]).toJson(),
        ),
        'progress.passed_level_exams': ['A0'],
      });
      expect(c.isExamPassed(a0LevelExam), isTrue);
      expect(c.isLevelPassed('A0'), isFalse);
      expect(c.isLevelUnlocked('A1'), isFalse);
      await passOtherExams(c, 90);
      expect(c.isLevelUnlocked('A1'), isTrue);
    });

    test('9 امتحانات ناجحة بـ 100% والعاشر لا: A1 مقفول', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      for (final e in a0.levelExams.take(9)) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.levelStanding(a0).average, 100);
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.isExamLevelUnlocked('A1'), isFalse);
      await c.recordExamResult(a0.levelExams.last, levelResult(100));
      expect(c.isLevelUnlocked('A1'), isTrue);
    });

    test('مستوى امتحاناتو مازالت ما تكتبتش: اللي بعدو يقعد مقفول', () async {
      final c = await makeController();
      await passOtherExams(c, 100);
      await c.recordExamResult(a0LevelExam, levelResult(100));
      expect(c.isLevelUnlocked('A1'), isTrue);
      final a1 = Course.levels[1];
      await c.completeAllLessons('A1');
      expect(a1.lessons.every(c.isCompleted), isTrue);
      // الدروس الكل ما تكفيش: A2 يستنّى امتحانات A1 العشرة.
      expect(c.isLevelUnlocked('A2'), isFalse);
      for (final e in a1.levelExams) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.isLevelPassed('A1'), isTrue);
      expect(c.isLevelUnlocked('A2'), isTrue);
      // A2: الدروس برك ما يكفيوش، امتحاناتو العشرة يفتحو B1.
      final a2 = Course.levels[2];
      await c.completeAllLessons('A2');
      expect(c.isLevelUnlocked('B1'), isFalse);
      for (final e in a2.levelExams) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.isLevelPassed('A2'), isTrue);
      expect(c.isLevelUnlocked('B1'), isTrue);
      // B1 كيف كيف: امتحاناتو العشرة يفتحو B2.
      final b1 = Course.levels[3];
      await c.completeAllLessons('B1');
      expect(c.isLevelUnlocked('B2'), isFalse);
      for (final e in b1.levelExams) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.isLevelPassed('B1'), isTrue);
      expect(c.isLevelUnlocked('B2'), isTrue);
      // B2 كيف كيف: امتحاناتو العشرة يفتحو C1.
      final b2 = Course.levels[4];
      await c.completeAllLessons('B2');
      expect(c.isLevelPassed('B2'), isFalse);
      expect(c.isLevelUnlocked('C1'), isFalse);
      for (final e in b2.levelExams) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.isLevelPassed('B2'), isTrue);
      expect(c.isLevelUnlocked('C1'), isTrue);
      // C1 آخر مستوى: يتعدّى بامتحاناتو العشرة كذلك.
      final c1 = Course.levels[5];
      await c.completeAllLessons('C1');
      expect(c.isLevelPassed('C1'), isFalse);
      for (final e in c1.levelExams) {
        await c.recordExamResult(e, levelResult(100));
      }
      expect(c.isLevelPassed('C1'), isTrue);
    });

    test('ناقص امتحانات: النجاح في الموجودين الكل ما يكفيش', () {
      const standing = LevelExamStanding(
        available: 1,
        taken: 1,
        passedCount: 1,
        average: 100,
      );
      expect(standing.levelPassed, isFalse);
      const full = LevelExamStanding(
        available: levelExamsPerLevel,
        taken: levelExamsPerLevel,
        passedCount: levelExamsPerLevel,
        average: 80,
      );
      expect(full.levelPassed, isTrue);
    });
  });

  group('أحسن نتيجة والنتائج القديمة', () {
    /// نتيجة محفوظة بصيغة النسخ القديمة (قبل شرط الأقسام ونقاط الدروس).
    String oldJson(List<(int, int)> scores, {int minTotal = 70}) => jsonEncode({
      'scores': [
        for (var i = 0; i < scores.length; i++)
          {
            'kind': ['grammar', 'reading', 'listening'][i],
            'score': scores[i].$1,
            'max': scores[i].$2,
          },
      ],
      'finishedAt': '2026-12-03T13:00:00.000',
      'minTotalPercent': minTotal,
    });

    // 27/28 = 96% ناجحة، و8/28 = 28% راسبة.
    const passed96 = [(12, 12), (8, 8), (7, 8)];
    const failed28 = [(2, 12), (2, 8), (4, 8)];

    test('النجاح والمعدّل من أحسن نتيجة، موش آخر محاولة', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      await c.recordExamResult(a0LevelExam, sections(passed96));
      await c.recordExamResult(a0LevelExam, sections(failed28));

      expect(c.examResult(a0LevelExam.id)!.percent, 28);
      expect(c.bestExamPercent(a0LevelExam), 96);
      final s = c.levelStanding(a0);
      expect(s.passedCount, 1);
      expect(s.average, 96);
      expect(c.attemptsLeft(a0LevelExam), 3);
      expect(c.examAttempts(a0LevelExam).failures, 0);
    });

    test('أحسن نتيجة محفوظة بالصيغة القديمة تتحسب', () async {
      final c = await makeController({
        'exams.last_result.a0-level-exam': oldJson(failed28),
        'exams.best_result.a0-level-exam': oldJson(passed96),
        'progress.passed_level_exams': ['A0'],
      });
      expect(c.isExamPassed(a0LevelExam), isTrue);
      expect(c.bestExamPercent(a0LevelExam), 96);
      expect(c.levelStanding(a0).passedCount, 1);
      expect(c.levelStanding(a0).average, 96);
    });

    test('أقدم نسخة (آخر محاولة برك، ناجحة) تتحسب بنتيجتها', () async {
      final c = await makeController({
        'exams.last_result.a0-level-exam': oldJson(passed96),
        'progress.passed_level_exams': ['A0'],
      });
      expect(c.isExamPassed(a0LevelExam), isTrue);
      expect(c.bestExamPercent(a0LevelExam), 96);
      expect(c.levelStanding(a0).average, 96);
    });

    test('نجح في نسخة قديمة وتمسحت النتيجة بمحاولة أضعف: يقعد ناجح', () async {
      // هذا اللي محفوظ على الهاتف: آخر محاولة 28%، والمستوى ناجح.
      final c = await makeController({
        'progress.completed_lessons': [for (final l in a0.lessons) l.id],
        'exams.last_result.a0-level-exam': oldJson(failed28),
        'progress.passed_level_exams': ['A0'],
      });
      expect(c.isExamPassed(a0LevelExam), isTrue);
      // 28% موش «أحسن نتيجة»، والنتيجة الناجحة ما تحفظتش.
      expect(c.bestExamPercent(a0LevelExam), isNull);
      final s = c.levelStanding(a0);
      expect(s.passedCount, 1);
      expect(s.average, isNull);
      // امتحان واحد ناجح ما يكفيش: A1 يستنّى الامتحانات العشرة.
      expect(c.isLevelUnlocked('A1'), isFalse);
      expect(c.attemptsLeft(a0LevelExam), 3);

      // محاولة راسبة جديدة ما تنقصش محاولة.
      await c.recordExamResult(a0LevelExam, sections(failed28));
      expect(c.examAttempts(a0LevelExam).failures, 0);
      expect(c.isExamPassed(a0LevelExam), isTrue);

      // محاولة ناجحة جديدة تولّي أحسن نتيجة، وتتحفظ.
      await c.recordExamResult(
        a0LevelExam,
        sections(const [(12, 12), (8, 8), (5, 8)]),
      );
      expect(c.bestExamPercent(a0LevelExam), 89);
      expect(c.levelStanding(a0).average, 89);
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.bestExamPercent(a0LevelExam), 89);
    });

    testWidgets('البطاقة: 1 من 10، المعدّل 96%، و«أحسن نتيجة 96%»', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await progress.recordExamResult(a0LevelExam, sections(passed96));
      await progress.recordExamResult(a0LevelExam, sections(failed28));
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();

      await scrollTo(tester, find.byKey(const ValueKey('exams-average')));
      Finder stat(String key, String value) => find.descendant(
        of: find.byKey(ValueKey(key)),
        matching: find.text(value),
      );
      expect(stat('exams-passed', '1 / 10'), findsOneWidget);
      expect(stat('exams-average', '96%'), findsOneWidget);
      expect(find.textContaining('28%'), findsNothing);
      await scrollTo(tester, find.byKey(const ValueKey('level-exam-A0-1')));
      expect(stat('level-exam-A0-1', 'ناجح · أحسن نتيجة 96%'), findsOneWidget);
    });

    /// يحلّ شاشة البداية متاع الامتحان الشامل 1 من «تعلّم»، ويرجّع النص
    /// متاع النتيجة السابقة.
    Future<String?> previousResultOnStart(WidgetTester tester) async {
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();
      final row = find.byKey(const ValueKey('level-exam-A0-1'));
      await scrollTo(tester, row);
      await tapVisible(tester, row);
      expect(find.text('ابدأ الامتحان'), findsOneWidget);
      final text = find.byKey(const ValueKey('exam-previous-result'));
      await tester.ensureVisible(text);
      return tester.widget<Text>(text).data;
    }

    testWidgets('شاشة البداية: نجح قبل ← «ناجح · أحسن نتيجة 96%»', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await progress.recordExamResult(a0LevelExam, sections(passed96));
      await progress.recordExamResult(a0LevelExam, sections(failed28));

      expect(await previousResultOnStart(tester), 'ناجح · أحسن نتيجة 96%');
      expect(find.textContaining('28%'), findsNothing);
      expect(find.textContaining('آخر نتيجة'), findsNothing);
      // ناجح: ما فماش «المحاولات المتبقية».
      expect(find.byKey(const ValueKey('exam-attempts-left')), findsNothing);
    });

    testWidgets('شاشة البداية ببيانات الهاتف: ناجح، بلا 28%', (tester) async {
      await pumpApp(tester, {
        'progress.completed_lessons': [for (final l in a0.lessons) l.id],
        'exams.last_result.a0-level-exam': oldJson(failed28),
        'progress.passed_level_exams': ['A0'],
      });
      expect(
        await previousResultOnStart(tester),
        'ناجح (في نسخة سابقة من التطبيق)',
      );
      expect(find.textContaining('28%'), findsNothing);
    });

    testWidgets('شاشة البداية: ما نجحش بعد ← آخر نتيجة والمحاولات', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await progress.recordExamResult(a0LevelExam, sections(failed28));

      expect(
        await previousResultOnStart(tester),
        'آخر نتيجة لك: 28% · غير ناجح',
      );
      expect(find.byKey(const ValueKey('exam-attempts-left')), findsOneWidget);
    });

    testWidgets('البطاقة ببيانات الهاتف: ناجح، بلا نسبة غالطة', (tester) async {
      await pumpApp(tester, {
        'progress.completed_lessons': [for (final l in a0.lessons) l.id],
        'exams.last_result.a0-level-exam': oldJson(failed28),
        'progress.passed_level_exams': ['A0'],
      });
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('level-exam-A0-1')));

      expect(find.text('المستوى ناجح'), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('exams-passed')),
          matching: find.text('1 / 10'),
        ),
        findsOneWidget,
      );
      expect(find.textContaining('28%'), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('level-exam-A0-1')),
          matching: find.text('ناجح (في نسخة سابقة من التطبيق)'),
        ),
        findsOneWidget,
      );
    });
  });

  group('3 محاولات في كل امتحان شامل', () {
    final weak = {
      a0Family.id: const LessonScore(0, 3),
      a0Numbers.id: const LessonScore(3, 3),
    };

    test('كل رسوب ينقص محاولة', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      expect(c.attemptsLeft(a0LevelExam), 3);
      await c.recordExamResult(a0LevelExam, levelResult(50, lessons: weak));
      expect(c.attemptsLeft(a0LevelExam), 2);
      await c.recordExamResult(a0LevelExam, levelResult(60, lessons: weak));
      expect(c.attemptsLeft(a0LevelExam), 1);
      expect(c.canTakeLevelExam(a0LevelExam), isTrue);
    });

    test('3 رسوبات: يرجع للدروس الضعيفة برك، والدروس تقعد مكتملة', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      for (var i = 0; i < 3; i++) {
        await c.recordExamResult(a0LevelExam, levelResult(40, lessons: weak));
      }

      expect(c.attemptsLeft(a0LevelExam), 0);
      expect(c.canTakeLevelExam(a0LevelExam), isFalse);
      expect(c.pendingReview(a0LevelExam).map((l) => l.id), [a0Family.id]);

      // العائلة: ترجع من الأول (شرح وتمارين واختبارين) لكنها مكتملة.
      expect(c.isCompleted(a0Family), isTrue);
      expect(c.needsReview(a0Family), isTrue);
      expect(c.track(a0Family, LessonPart.grammar).studied, isFalse);
      expect(c.track(a0Family, LessonPart.grammar).passed, isFalse);
      expect(c.statusOf(a0Family), LessonStatus.completed);
      expect(c.nextLesson!.lesson.id, a0Family.id);
      expect(c.nextLesson!.isReview, isTrue);

      // الأرقام (100%) ما ترجعش، والدروس الأخرى تقعد مكتملة.
      expect(c.needsReview(a0Numbers), isFalse);
      expect(c.levels.first.progressPercent, 100);

      // يتحفظ.
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.pendingReview(a0LevelExam).map((l) => l.id), [
        a0Family.id,
      ]);
    });

    test('كي يكمّل الدروس الضعيفة ترجعلو 3 محاولات جداد', () async {
      final c = await makeController();
      await c.completeAllLessons('A0');
      for (var i = 0; i < 3; i++) {
        await c.recordExamResult(a0LevelExam, levelResult(40, lessons: weak));
      }
      const grammar = LessonPart.grammar;
      const vocabulary = LessonPart.vocabulary;
      await c.recordStudy(a0Family, grammar);
      await c.recordQuizAttempt(
        a0Family,
        grammar,
        const QuizResult(correct: 5, total: 5),
      );
      expect(c.canTakeLevelExam(a0LevelExam), isFalse);
      await c.recordStudy(a0Family, vocabulary);
      await c.recordQuizAttempt(
        a0Family,
        vocabulary,
        const QuizResult(correct: 10, total: 10, passPercent: 70),
      );

      expect(c.needsReview(a0Family), isFalse);
      expect(c.pendingReview(a0LevelExam), isEmpty);
      expect(c.attemptsLeft(a0LevelExam), 3);
      expect(c.canTakeLevelExam(a0LevelExam), isTrue);
    });

    test('الدرس الضعيف يتحدّد من مجموع المحاولات الراسبة (تحت 70%)', () {
      var a = const LevelExamAttempts();
      for (final s in [
        {'x': const LessonScore(2, 3), 'y': const LessonScore(1, 2)},
        {'x': const LessonScore(3, 3), 'y': const LessonScore(1, 2)},
        {'x': const LessonScore(2, 3), 'y': const LessonScore(2, 2)},
      ]) {
        a = a.afterFailure(levelResult(40, lessons: s));
      }
      // x: 7/9 = 77% ← قوي. y: 4/6 = 66% ← ضعيف.
      expect(a.reviewLessonIds, ['y']);
      expect(a.attemptsLeft, 0);
      expect(LevelExamAttempts.fromJson(a.toJson()).reviewLessonIds, ['y']);
    });
  });

  for (final spec in const [
    (
      code: 'A0',
      counts: [12, 8, 8],
      grammar: (8, 0),
      reading: (8, 0),
      words: 300,
    ),
    (
      code: 'A1',
      counts: [30, 20, 20],
      grammar: (20, 0),
      reading: (13, 20),
      words: 805,
    ),
    (
      code: 'A2',
      counts: [30, 20, 20],
      grammar: (20, 0),
      reading: (13, 20),
      words: 805,
    ),
    (
      code: 'B1',
      counts: [24, 18, 18],
      grammar: (16, 0),
      reading: (12, 0),
      words: 810,
    ),
    (
      code: 'B2',
      counts: [24, 18, 18],
      grammar: (16, 0),
      reading: (12, 0),
      words: 825,
    ),
    (
      code: 'C1',
      counts: [24, 18, 18],
      grammar: (16, 0),
      reading: (12, 0),
      words: 825,
    ),
  ]) {
    group('المحتوى ${spec.code}', () {
      final level = Course.levels.firstWhere((l) => l.code == spec.code);
      final lessonIds = {for (final l in level.lessons) l.id};
      // B1 فيه 45 درس وB2 وC1 55: سؤال على الأقل لكل درس باش الامتحان يقعد 60.
      final perLessonMin = const {'B1', 'B2', 'C1'}.contains(spec.code) ? 1 : 2;
      List<ExamQuestion> questionsOf(LevelExam e) => [
        for (final s in e.sections) ...s.questions,
      ];

      test('الامتحانات العشرة الكل مكتوبين، بالأرقام والمعرّفات', () {
        expect(level.levelExams, hasLength(levelExamsPerLevel));
        final prefix = '${spec.code.toLowerCase()}-level-exam';
        for (final (i, e) in level.levelExams.indexed) {
          expect(e.levelCode, spec.code);
          expect(e.number, i + 1);
          expect(e.id, i == 0 ? prefix : '$prefix-${i + 1}');
        }
      });

      for (final exam in level.levelExams) {
        group(exam.id, () {
          test('نفس الهيكل: ${spec.counts.join('/')} سؤال، والوقت', () {
            expect(exam.sections.map((s) => s.kind), [
              ExamSectionKind.grammar,
              ExamSectionKind.reading,
              ExamSectionKind.listening,
            ]);
            expect(exam.sections.map((s) => s.questions.length), spec.counts);
            // القواعد والقراءة: 8 دقائق لكل 12 سؤال؛ الاستماع على طول
            // التسجيلات.
            expect(
              exam.sections[0].timeLimit,
              Duration(minutes: spec.grammar.$1, seconds: spec.grammar.$2),
            );
            expect(
              exam.sections[1].timeLimit,
              Duration(minutes: spec.reading.$1, seconds: spec.reading.$2),
            );
            final listening = exam.sections[2] as ListeningSection;
            var expected = Duration.zero;
            for (final p in listening.parts) {
              for (final item in p.items) {
                final words = item.lines
                    .expand((l) => l.text.trim().split(RegExp(r'\s+')))
                    .length;
                final audio =
                    const Duration(milliseconds: 500) * words +
                    const Duration(milliseconds: 500) * (item.lines.length - 1);
                expected += audio * 2 + const Duration(seconds: 20);
              }
            }
            expect(
              listening.timeLimit,
              Duration(seconds: (expected.inMilliseconds / 1000).ceil()),
            );
          });

          test('كل سؤال مربوط بدرس من ${spec.code}، والدروس الكل فيها '
              '$perLessonMin سؤال على الأقل', () {
            final qs = questionsOf(exam);
            expect(qs.map((q) => q.id).toSet(), hasLength(qs.length));
            final perLesson = <String, int>{};
            for (final q in qs) {
              expect(lessonIds, contains(q.lessonId), reason: q.id);
              perLesson[q.lessonId!] = (perLesson[q.lessonId!] ?? 0) + 1;
            }
            for (final id in lessonIds) {
              expect(
                perLesson[id] ?? 0,
                greaterThanOrEqualTo(perLessonMin),
                reason: id,
              );
            }
          });

          test('الخيارات ما تتكرّرش، والجواب في بلاصة صحيحة', () {
            for (final q in questionsOf(exam)) {
              if (q is! ChoiceQuestion) continue;
              expect(
                q.options.toSet(),
                hasLength(q.options.length),
                reason: q.id,
              );
              expect(q.answer, inInclusiveRange(0, q.options.length - 1));
            }
          });

          test('الجواب الصحيح موش ديما في نفس البلاصة', () {
            final positions = {
              for (final q in questionsOf(exam).whereType<ChoiceQuestion>())
                q.answer,
            };
            expect(positions.length, greaterThan(1));
            final tf = questionsOf(exam).whereType<TrueFalseQuestion>();
            expect(tf.map((q) => q.answer).toSet(), hasLength(2));
          });
        });
      }

      test('الامتحانات العشرة يغطّيو الـ ${spec.words} كلمة متاع '
          '${spec.code}', () {
        final text = level.levelExams.map(examText).join('\n');
        final missing = [
          for (final w in level.words)
            if (!containsWord(text, w)) w.display,
        ];
        expect(level.words, hasLength(spec.words));
        expect(missing, isEmpty);
      });
    });
  }

  test('كل امتحان مختلف: ما فماش سؤال ولا نص يتعاود، حتى بين المستويات', () {
    final seen = <String, String>{};
    for (final exam in Course.levels.expand((l) => l.levelExams)) {
      final texts = <String>[
        for (final s in exam.sections)
          if (s is ReadingSection)
            for (final p in s.parts)
              for (final t in p.texts) t.body,
        for (final s in exam.sections)
          if (s is ListeningSection)
            for (final p in s.parts)
              for (final i in p.items) i.lines.map((l) => l.text).join(' '),
        for (final s in exam.sections)
          for (final q in s.questions)
            switch (q) {
              ChoiceQuestion(:final question, :final options) =>
                '$question | ${options.join(' ; ')}',
              TrueFalseQuestion(:final statement) => statement,
            },
      ];
      for (final t in texts) {
        // الأسئلة القصيرة العامة (مثلاً «Was macht die Person?») تنجم
        // تتعاود مع خيارات مختلفة؛ النص كامل لازم يكون جديد.
        expect(seen[t], isNull, reason: '«$t» في ${seen[t]} و${exam.id}');
        seen[t] = exam.id;
      }
    }
  });

  test('معرّفات A1Lesson هي دروس A1 نفسها، بالترتيب', () {
    expect(A1Lesson.all, [for (final l in Course.levels[1].lessons) l.id]);
  });

  group('الواجهة', () {
    setUp(() => ExamScreen.createSpeaker = FakeSpeaker.new);
    tearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);

    Future<void> openLearn(WidgetTester tester) async {
      await tester.tap(find.text('تعلّم').last);
      await tester.pumpAndSettle();
    }

    Future<void> runExam(WidgetTester tester, {required int wrong}) async {
      final row = find.byKey(const ValueKey('level-exam-A0-1'));
      await scrollTo(tester, row);
      await tapVisible(tester, row);
      await tapVisible(tester, find.text('ابدأ الامتحان'));
      final sections = a0LevelExam.sections;
      for (var i = 0; i < sections.length; i++) {
        final s = sections[i];
        await tapVisible(tester, find.text('ابدأ القسم'));
        final last = i == sections.length - 1;
        await answerSection(
          tester,
          s,
          correct: last ? s.questions.length - wrong : null,
        );
        await tapVisible(tester, find.text('إنهاء القسم'));
      }
    }

    testWidgets('بطاقة الامتحانات: 10 امتحانات جاهزة', (tester) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await openLearn(tester);
      final card = find.byKey(const ValueKey('level-exams-A0'));
      await scrollTo(tester, card);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('exams-passed')),
          matching: find.text('0 / 10'),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('exams-attempts')),
          matching: find.text('3 / 3'),
        ),
        findsOneWidget,
      );
      await scrollTo(tester, find.byKey(const ValueKey('level-exam-A0-10')));
      expect(find.text('قريباً'), findsNothing);
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('level-exam-A0-10')),
          matching: find.text('جاهز · المحاولات المتبقية 3 من 3'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('آخر امتحان كامل صحيح ← متفوّق ويتفتح A1', (tester) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await passOtherExams(progress, 90);
      await openLearn(tester);
      await runExam(tester, wrong: 0);

      // الاحتفال بالمرحلة الجديدة مرّة وحدة، والنتيجة تحتو.
      await tester.pumpAndSettle();
      expect(find.text('وصلت إلى مرحلة جديدة: السفر'), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('arrival-continue')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('cheer-exam')), findsOneWidget);
      expect(find.text('متفوّق'), findsOneWidget);
      expect(find.byKey(const ValueKey('next-level-unlocked')), findsOneWidget);
      expect(progress.isLevelUnlocked('A1'), isTrue);

      await tapVisible(tester, find.text('رجوع'));
      await scrollTo(tester, find.byKey(const ValueKey('exams-average')));
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('exams-average')),
          // (90×9 + 100) / 10 = 91.
          matching: find.text('91%'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('الامتحان 5: الغلطات تتحسب على درسها', (tester) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await openLearn(tester);
      final exam = a0.levelExams[4];
      final row = find.byKey(const ValueKey('level-exam-A0-5'));
      await scrollTo(tester, row);
      await tapVisible(tester, row);
      await tapVisible(tester, find.text('ابدأ الامتحان'));

      // غلط في أسئلة العائلة برك.
      for (final section in exam.sections) {
        await tapVisible(tester, find.text('ابدأ القسم'));
        for (final q in section.questions) {
          final right = q.lessonId != a0Family.id;
          final key = switch (q) {
            TrueFalseQuestion(:final answer) =>
              '${q.id}-${right ? answer : !answer}',
            ChoiceQuestion(:final answer, :final options) =>
              '${q.id}-${right ? answer : (answer + 1) % options.length}',
          };
          await tapVisible(tester, find.byKey(ValueKey(key)));
        }
        await tapVisible(tester, find.text('إنهاء القسم'));
      }

      final family = [
        for (final s in exam.sections)
          ...s.questions.where((q) => q.lessonId == a0Family.id),
      ];
      final result = progress.examResult(exam.id)!;
      final scores = result.lessonScores;
      expect(scores[a0Family.id]!.correct, 0);
      expect(scores[a0Family.id]!.total, family.length);
      for (final e in scores.entries) {
        if (e.key == a0Family.id) continue;
        expect(e.value.correct, e.value.total, reason: e.key);
      }
      expect(result.weakLessonIds, [a0Family.id]);
      expect(scores.keys.toSet(), {for (final l in a0.lessons) l.id});
    });

    testWidgets('85% مع الاستماع تحت 60% = غير ناجح', (tester) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await openLearn(tester);
      // الاستماع: 4 من 8 = 50%، والمجموع 24/28 = 85%.
      await runExam(tester, wrong: 4);

      expect(find.text('غير ناجح'), findsOneWidget);
      expect(find.text('24 / 28'), findsOneWidget);
      expect(find.byIcon(Icons.cancel), findsOneWidget);
      expect(find.byIcon(Icons.check_circle), findsNWidgets(2));
      expect(
        tester.widget<Text>(find.byKey(const ValueKey('exam-guidance'))).data,
        contains('60% في كل قسم'),
      );
      expect(progress.isLevelUnlocked('A1'), isFalse);
      expect(progress.attemptsLeft(a0LevelExam), 2);
    });

    testWidgets('الرسوب الثالث يعرض الدروس الضعيفة', (tester) async {
      final progress = await pumpApp(tester);
      await progress.completeAllLessons('A0');
      await progress.recordExamResult(a0LevelExam, levelResult(10));
      await progress.recordExamResult(a0LevelExam, levelResult(10));
      await openLearn(tester);
      final row = find.byKey(const ValueKey('level-exam-A0-1'));
      await scrollTo(tester, row);
      await tapVisible(tester, row);
      expect(find.byKey(const ValueKey('exam-attempts-left')), findsOneWidget);
      await tapVisible(tester, find.text('ابدأ الامتحان'));
      for (final s in a0LevelExam.sections) {
        await tapVisible(tester, find.text('ابدأ القسم'));
        await answerSection(tester, s, correct: 0);
        await tapVisible(tester, find.text('إنهاء القسم'));
      }

      expect(find.text('غير ناجح'), findsOneWidget);
      expect(progress.attemptsLeft(a0LevelExam), 0);
      final review = progress.pendingReview(a0LevelExam);
      expect(review, isNotEmpty);
      for (final lesson in review) {
        await scrollTo(tester, find.byKey(ValueKey('review-${lesson.id}')));
        expect(find.byKey(ValueKey('review-${lesson.id}')), findsOneWidget);
      }
    });
  });
}
