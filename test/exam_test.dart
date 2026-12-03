import 'package:deutsch_master/data/exams/goethe_a1_01.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

class FakeSpeaker implements Speaker {
  final spoken = <List<String>>[];

  @override
  Future<bool> isGermanAvailable() async => true;

  @override
  Future<void> speakLines(List<String> lines, {List<int>? voices}) async {
    spoken.add(lines);
  }

  @override
  Future<void> stop() async {}
}

/// يسكرول في قائمة التبويب (للفوق ولا للتحت) حتى يتبنى [finder].
Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  final list = find.byType(Scrollable).first;
  for (final delta in [300.0, -300.0]) {
    if (finder.evaluate().isNotEmpty) break;
    try {
      await tester.scrollUntilVisible(
        finder,
        delta,
        scrollable: list,
        maxScrolls: 30,
      );
    } on StateError {
      // ما لقاهش في الاتجاه هذا؛ نجرّبو الآخر.
    }
  }
  await tester.pumpAndSettle();
}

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
    final key = switch (q) {
      TrueFalseQuestion(:final answer) => '${q.id}-${right ? answer : !answer}',
      ChoiceQuestion(:final answer, :final options) =>
        '${q.id}-${right ? answer : (answer + 1) % options.length}',
    };
    await tapVisible(tester, find.byKey(ValueKey(key)));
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

  testWidgets('التبويب: 3 صيغ، والمستويات مقفلة حتى يُفتح وضع المطوّر', (
    tester,
  ) async {
    await pumpApp(tester);
    await openExamsTab(tester);

    for (final f in ExamFormat.values) {
      expect(find.byKey(ValueKey('format-${f.name}')), findsOneWidget);
    }
    for (final code in examLevelCodes) {
      await scrollTo(tester, find.byKey(ValueKey('exam-level-$code')));
      expect(find.byKey(ValueKey('exam-level-$code')), findsOneWidget);
    }
    expect(find.byKey(const ValueKey('exam-goethe-A1-1')), findsNothing);

    await scrollTo(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    for (final code in examLevelCodes) {
      for (var n = 1; n <= examsPerLevel; n++) {
        await scrollTo(tester, find.byKey(ValueKey('exam-goethe-$code-$n')));
        expect(find.byKey(ValueKey('exam-goethe-$code-$n')), findsOneWidget);
      }
    }
    await scrollTo(tester, find.byKey(const ValueKey('exam-goethe-A1-2')));

    // امتحان ما تكتبش بعد: رسالة «قريباً».
    await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-2')));
    expect(
      find.text('هذا التدريب قيد الإعداد، وسيُضاف قريباً.'),
      findsOneWidget,
    );

    // صيغة أخرى: نفس الشبكة.
    await scrollTo(tester, find.byKey(const ValueKey('format-telc')));
    await tapVisible(tester, find.byKey(const ValueKey('format-telc')));
    await scrollTo(tester, find.byKey(const ValueKey('exam-telc-C1-10')));
    expect(find.byKey(const ValueKey('exam-telc-C1-10')), findsOneWidget);
  });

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

    // Lesen: 6 من 8 = 75%.
    await tapVisible(tester, find.text('ابدأ القسم'));
    await answerSection(tester, reading, correct: 6);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Schreiben
    await tapVisible(tester, find.text('ابدأ القسم'));
    await tester.enterText(
      find.byKey(const ValueKey('writing-w1')),
      'Liebe Nina, ich mache am Samstag eine Party.',
    );
    await tester.pump();
    expect(find.textContaining('عدد الكلمات: 8'), findsOneWidget);
    await tapVisible(tester, find.text('إنهاء القسم'));

    // Sprechen: قريباً.
    expect(find.text('قريباً'), findsOneWidget);
    await tapVisible(tester, find.text('عرض النتيجة'));

    expect(find.text('ناجح'), findsOneWidget);
    expect(find.text('8 / 8'), findsOneWidget);
    expect(find.text('6 / 8'), findsOneWidget);
    expect(find.text('14 / 16'), findsOneWidget);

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

    // Lesen: 4 من 8 = 50%، والباقي بلا إجابة → حوار تأكيد.
    await tapVisible(tester, find.text('ابدأ القسم'));
    await answerSection(tester, reading, correct: 4);
    await tapVisible(tester, find.text('إنهاء القسم'));

    await tapVisible(tester, find.text('ابدأ القسم'));
    await tapVisible(tester, find.text('إنهاء القسم'));
    await tapVisible(tester, find.text('عرض النتيجة'));

    expect(find.text('غير ناجح بعد'), findsOneWidget);
    expect(progress.examResult(goetheA1Exam01.id)!.passed, isFalse);
    expect(progress.examResult(goetheA1Exam01.id)!.percent, 75);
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

  test('الامتحان التدريبي: الأسماء «تدريب بصيغة» والأقسام الأربعة', () {
    expect(goetheA1Exam01.title, startsWith('تدريب بصيغة'));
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
      c.unlockAllExams = true;
      expect(c.isExamLevelUnlocked('C1'), isTrue);
    },
  );
}
