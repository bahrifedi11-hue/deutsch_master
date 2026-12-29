import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/exams/goethe_a1_01.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

Future<void> openExamsTab(WidgetTester tester) async {
  await tester.tap(find.text('امتحانات').last);
  await tester.pumpAndSettle();
}

Future<void> unlockAllAndOpenGoetheA1(WidgetTester tester) async {
  await openExamsTab(tester);
  await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
  await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-1')));
  expect(find.text('ابدأ التدريب'), findsOneWidget);
  await tapVisible(tester, find.text('ابدأ التدريب'));
}

/// يجاوب على أسئلة القسم: الصحيحة لأوّل [correct] سؤال، والباقي غالطة.
Future<void> answerSection(
  WidgetTester tester,
  ExamSection section, {
  int? correct,
}) async {
  final qs = section.questions;
  for (var i = 0; i < qs.length; i++) {
    final q = qs[i];
    final right = i < (correct ?? qs.length);
    await answerExamQuestion(tester, q, right: right);
  }
}

void main() {
  late FakeSpeaker speaker;

  setUp(() {
    speaker = FakeSpeaker();
    ExamScreen.createSpeaker = () => speaker;
  });
  tearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);

  final listening = goetheA1Exam01.sections[0] as ListeningSection;
  final reading = goetheA1Exam01.sections[1] as ReadingSection;
  final form = (goetheA1Exam01.sections[2] as WritingSection).tasks.first;

  testWidgets('التبويب: 3 صيغ، والمستويات مقفلة حتى يُفتح وضع المطوّر', (
    tester,
  ) async {
    await pumpApp(tester);
    await openExamsTab(tester);

    for (final f in ExamCatalog.formats) {
      expect(find.byKey(ValueKey('format-${f.name}')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('exam-goethe-A1-1')), findsNothing);

    await scrollTo(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    // كل صيغة: الامتحانات المكتوبة برك، بلا خانات فارغة.
    for (final f in ExamCatalog.formats) {
      final button = find.byKey(ValueKey('format-${f.name}'));
      await scrollTo(tester, button);
      await tapVisible(tester, button);
      for (final code in examLevelCodes) {
        final exams = ExamCatalog.of(f, code);
        if (exams.isEmpty) {
          expect(find.byKey(ValueKey('exam-level-$code')), findsNothing);
          continue;
        }
        for (final e in exams) {
          final tile = find.byKey(ValueKey('exam-${f.name}-$code-${e.number}'));
          await scrollTo(tester, tile);
          expect(tile, findsOneWidget);
        }
        expect(
          find.byKey(ValueKey('exam-${f.name}-$code-${exams.length + 1}')),
          findsNothing,
        );
      }
    }
    expect(find.textContaining('قريباً'), findsNothing);
  });

  test(
    'الامتحان اللي يستعدّ ليه: يتحفظ، والبداية تعطي الاختيار الأوّل',
    () async {
      final c = await makeController();
      expect(c.examFormat, ExamFormat.goethe);
      await c.setExamFormat(ExamFormat.telc);
      expect(c.examFormat, ExamFormat.telc);
      await c.saveStudyPlan(
        const StudyPlan(
          goal: StudyGoal.exam,
          examFormat: ExamFormat.osd,
          dailyMinutes: 20,
          days: {1, 3},
          hour: 18,
          minute: 0,
        ),
      );
      expect(c.examFormat, ExamFormat.osd);
    },
  );

  testWidgets('امتحان كامل: الاستماع مرتين فقط، الكتابة تُحفظ، والنتيجة', (
    tester,
  ) async {
    final progress = await pumpApp(tester);
    await unlockAllAndOpenGoetheA1(tester);

    // Hören
    expect(find.text('Hören'), findsOneWidget);
    await tapVisible(tester, find.text('ابدأ القسم'));
    expect(find.byKey(const ValueKey('exam-timer')), findsOneWidget);
    expect(find.text('20:00'), findsOneWidget);

    final play = find.descendant(
      of: find.byKey(const ValueKey('play-h1')),
      matching: find.byType(FilledButton),
    );
    await tapVisible(tester, play);
    await tapVisible(tester, play);
    expect(speaker.spoken, hasLength(2));
    expect(speaker.spoken.first.first, startsWith('Entschuldigung'));
    expect(tester.widget<FilledButton>(play).onPressed, isNull);
    await tapVisible(tester, play);
    expect(speaker.spoken, hasLength(2));

    await answerSection(tester, listening);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Lesen: 10 من 15 = 66%.
    await tapVisible(tester, find.text('ابدأ القسم'));
    await answerSection(tester, reading, correct: 10);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Schreiben
    await tapVisible(tester, find.text('ابدأ القسم'));
    await tester.enterText(
      find.byKey(const ValueKey('writing-w1')),
      'Liebe Nina, ich mache am Samstag eine Party.',
    );
    await tester.pump();
    expect(find.textContaining('عدد الكلمات: 8'), findsOneWidget);
    // الاستمارة: خانة صحيحة برك.
    await answerExamQuestion(tester, form.fields.first);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Sprechen: ما تمنعش النتيجة.
    await tapVisible(tester, find.text('ابدأ القسم'));
    await tapVisible(tester, find.text('إنهاء القسم'));

    expect(find.text('ناجح'), findsOneWidget);
    expect(find.text('15 / 15'), findsOneWidget);
    expect(find.text('10 / 15'), findsOneWidget);
    expect(find.text('25 / 30'), findsOneWidget);
    expect(find.text('تراجعها بنفسك'), findsOneWidget);
    // الكتابة: نص الطالب جنب النموذج، والاستمارة مصحّحة.
    await scrollTo(tester, find.byKey(const ValueKey('writing-review-form')));
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('writing-review-form')),
        matching: find.byIcon(Icons.check_circle),
      ),
      findsOneWidget,
    );
    await scrollTo(tester, find.byKey(const ValueKey('writing-review-w1')));
    expect(
      find.text('Liebe Nina, ich mache am Samstag eine Party.'),
      findsOneWidget,
    );
    expect(find.text('إجابة نموذجية'), findsOneWidget);

    final result = progress.examResult(goetheA1Exam01.id)!;
    expect(result.passed, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(
      prefs.getString('exams.writing.goethe-a1-01.w1'),
      'Liebe Nina, ich mache am Samstag eine Party.',
    );
    expect(prefs.getString('exams.last_result.goethe-a1-01'), isNotNull);
  });

  testWidgets('أقل من 60% في قسم واحد = غير ناجح حتى لو المجموع عالي', (
    tester,
  ) async {
    final progress = await pumpApp(tester);
    await unlockAllAndOpenGoetheA1(tester);

    await tapVisible(tester, find.text('ابدأ القسم'));
    await answerSection(tester, listening);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Lesen: 8 من 15 = 53%، والباقي بلا إجابة → حوار تأكيد.
    await tapVisible(tester, find.text('ابدأ القسم'));
    await answerSection(tester, reading, correct: 8);
    await tapVisible(tester, find.text('إنهاء القسم'));

    for (var i = 0; i < 2; i++) {
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
    }

    expect(find.text('غير ناجح بعد'), findsOneWidget);
    expect(progress.examResult(goetheA1Exam01.id)!.passed, isFalse);
    expect(progress.examResult(goetheA1Exam01.id)!.percent, 76);
  });

  testWidgets('انتهاء الوقت يسلّم القسم تلقائياً', (tester) async {
    await pumpApp(tester);
    await unlockAllAndOpenGoetheA1(tester);
    await tapVisible(tester, find.text('ابدأ القسم'));

    await tester.pump(const Duration(minutes: 19, seconds: 59));
    expect(find.text('00:01'), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    expect(find.text('Lesen'), findsOneWidget);
    expect(find.text('ابدأ القسم'), findsOneWidget);
  });

  test('النجاح يحتاج 60% في كل قسم', () {
    const pass = SectionScore(
      kind: ExamSectionKind.listening,
      score: 3,
      max: 5,
    );
    const fail = SectionScore(kind: ExamSectionKind.reading, score: 4, max: 8);
    expect(pass.passed, isTrue);
    expect(fail.passed, isFalse);
    expect(
      ExamResult(scores: const [pass], finishedAt: DateTime(2026)).passed,
      isTrue,
    );
    expect(
      ExamResult(scores: const [pass, fail], finishedAt: DateTime(2026)).passed,
      isFalse,
    );
  });

  test('الامتحان التدريبي: الاسم «على شكل»، وأقسامو', () {
    expect(
      arL10n.examTitle(goetheA1Exam01),
      startsWith('امتحان تدريبي على شكل'),
    );
    expect(goetheA1Exam01.sections.map((s) => s.kind), [
      ExamSectionKind.listening,
      ExamSectionKind.reading,
      ExamSectionKind.writing,
      ExamSectionKind.speaking,
    ]);
    final ids = [
      for (final s in goetheA1Exam01.sections) ...s.questions.map((q) => q.id),
    ];
    expect(ids.toSet(), hasLength(ids.length), reason: 'ids لازم فريدة');
  });

  test(
    'المستوى مقفل في الامتحانات حتى يكتمل في «تعلّم» أو وضع المطوّر',
    () async {
      final c = await makeController();
      expect(c.isExamLevelUnlocked('A1'), isFalse);
      c.developerMode = true;
      expect(c.isExamLevelUnlocked('C1'), isTrue);
    },
  );
}
