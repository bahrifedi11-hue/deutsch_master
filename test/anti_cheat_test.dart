import 'dart:math';

import 'package:deutsch_master/data/exams/a0_level_exam.dart';
import 'package:deutsch_master/data/exams/goethe_a1_01.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/exams/exam_widgets.dart';
import 'package:deutsch_master/screens/lesson/quiz_screen.dart';
import 'package:deutsch_master/services/screen_guard.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'exam_test.dart' show openExamsTab, unlockAllAndOpenGoetheA1;
import 'helpers.dart';
import 'lesson_flow_test.dart' show openFirstLesson;

/// يسجّل النداءات للكود الأصلي متاع حماية الشاشة. الحماية تتفعّل كيف
/// release، إلا كان [release] `false`.
List<String> mockScreenGuard({bool release = true}) {
  final calls = <String>[];
  ScreenGuard.enabled = release;
  addTearDown(() => ScreenGuard.enabled = kReleaseMode);
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(ScreenGuard.channel, (call) async {
    calls.add(call.method);
    return null;
  });
  addTearDown(
    () => messenger.setMockMethodCallHandler(ScreenGuard.channel, null),
  );
  return calls;
}

/// ترتيب الأسئلة كيف يتعرضو على الشاشة (من الفوق للتحت).
List<String> visibleOrder(WidgetTester tester, List<String> keys) {
  final shown = [
    for (final k in keys)
      if (find.byKey(ValueKey(k)).evaluate().isNotEmpty) k,
  ];
  shown.sort(
    (a, b) => tester
        .getTopLeft(find.byKey(ValueKey(a)))
        .dy
        .compareTo(tester.getTopLeft(find.byKey(ValueKey(b))).dy),
  );
  return shown;
}

void main() {
  setUp(() => ExamScreen.createSpeaker = FakeSpeaker.new);
  tearDown(() {
    ExamScreen.createSpeaker = TtsSpeaker.new;
    ExamScreen.createRandom = Random.new;
    QuizScreen.createRandom = Random.new;
  });

  group('حماية الشاشة', () {
    test('تتفعّل مع أول شاشة وتتنحّى مع آخر وحدة', () async {
      final calls = mockScreenGuard();
      await ScreenGuard.acquire();
      await ScreenGuard.acquire();
      expect(calls, ['enable']);
      await ScreenGuard.release();
      expect(calls, ['enable']);
      expect(ScreenGuard.isActive, isTrue);
      await ScreenGuard.release();
      expect(calls, ['enable', 'disable']);
      expect(ScreenGuard.isActive, isFalse);
      // release زايد ما يكسّرش العدّ.
      await ScreenGuard.release();
      expect(ScreenGuard.holders, 0);
    });

    testWidgets('في الدرس وفي الاختبار، وتتنحّى كي يرجع للرئيسية', (
      tester,
    ) async {
      final calls = mockScreenGuard();
      await pumpApp(tester);
      expect(ScreenGuard.isActive, isFalse);

      await openFirstLesson(tester);
      expect(ScreenGuard.holders, 1);
      expect(calls, ['enable']);

      await tapStage(tester, 'stage-grammar-study');
      expect(ScreenGuard.holders, 2);

      await tester.tap(find.byTooltip('إغلاق').last);
      await tester.pumpAndSettle();
      expect(ScreenGuard.holders, 1);

      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(ScreenGuard.holders, 0);
      expect(calls, ['enable', 'disable']);
    });

    test('في debug ما تتفعّلش (الـ screenshots مسموحة)، والعدّ يقعد', () async {
      // التستات تخدم في debug: القيمة الافتراضية مطفية.
      expect(kReleaseMode, isFalse);
      expect(ScreenGuard.enabled, isFalse);
      final calls = mockScreenGuard(release: false);
      await ScreenGuard.acquire();
      expect(ScreenGuard.holders, 1);
      await ScreenGuard.release();
      expect(ScreenGuard.holders, 0);
      expect(calls, isEmpty);
    });

    testWidgets('في debug: الدرس يتفتح بلا ما يطلب الحماية', (tester) async {
      final calls = mockScreenGuard(release: false);
      await pumpApp(tester);
      await openFirstLesson(tester);
      expect(ScreenGuard.holders, 1);
      expect(calls, isEmpty);
    });

    testWidgets('في الامتحان', (tester) async {
      final calls = mockScreenGuard();
      await pumpApp(tester);
      await unlockAllAndOpenGoetheA1(tester);
      expect(ScreenGuard.isActive, isTrue);
      expect(calls, ['enable']);
    });
  });

  testWidgets('النص في الامتحان ما يتنسخش، والكتابة بلا نسخ ولصق', (
    tester,
  ) async {
    await pumpApp(tester);
    await unlockAllAndOpenGoetheA1(tester);
    expect(find.byType(SelectableText), findsNothing);
    expect(find.byType(SelectionArea), findsNothing);

    // نمشيو للكتابة: الاستماع والقراءة بلا أجوبة.
    for (var i = 0; i < 2; i++) {
      await tapVisible(tester, find.text('ابدأ القسم'));
      expect(find.byType(SelectableText), findsNothing);
      await tapVisible(tester, find.text('إنهاء القسم'));
      await tapVisible(tester, find.text('إنهاء القسم').last);
    }
    await tapVisible(tester, find.text('ابدأ القسم'));
    final fields = tester.widgetList<TextField>(find.byType(TextField));
    expect(fields, isNotEmpty);
    for (final f in fields) {
      expect(f.enableInteractiveSelection, isFalse);
    }
  });

  testWidgets('جملة الأدوات الخارجية قبل الامتحان', (tester) async {
    await pumpApp(tester);
    await openExamsTab(tester);
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-1')));
    expect(find.byKey(const ValueKey('exam-honesty-note')), findsOneWidget);
    expect(find.text(arL10n.examHonestyNote), findsOneWidget);
  });

  testWidgets('الخروج من التطبيق: تنبيه أول مرّة، والثانية القسم يتسلّم', (
    tester,
  ) async {
    await pumpApp(tester);
    await unlockAllAndOpenGoetheA1(tester);

    // الخروج قبل ما يبدا القسم ما يتحسبش.
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('exam-leave-notice')), findsNothing);

    await tapVisible(tester, find.text('ابدأ القسم'));
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('exam-leave-notice')), findsOneWidget);
    expect(find.text('خرجت من التطبيق أثناء القسم'), findsOneWidget);
    await tapVisible(tester, find.text('حسناً'));
    // القسم مازال مفتوح.
    expect(find.byKey(const ValueKey('exam-timer')), findsOneWidget);
    expect(find.text('إنهاء القسم'), findsOneWidget);

    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    await tester.pump();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(find.text('تم تسليم القسم'), findsOneWidget);
    await tapVisible(tester, find.text('حسناً'));
    // القسم الجاي (Lesen) في المقدّمة.
    expect(find.byKey(const ValueKey('exam-timer')), findsNothing);
    expect(find.text('Lesen'), findsOneWidget);
    expect(find.text('ابدأ القسم'), findsOneWidget);
  });

  testWidgets('ترتيب الأسئلة والخيارات يتبدّل من محاولة لأخرى', (tester) async {
    final reading = goetheA1Exam01.sections[1] as ReadingSection;
    final questionKeys = [
      for (final q in reading.questions)
        switch (q) {
          TrueFalseQuestion() => '${q.id}-true',
          ChoiceQuestion() => '${q.id}-0',
          _ => throw StateError(q.id),
        },
    ];
    final optionKeys = [
      for (final q in reading.questions.whereType<ChoiceQuestion>())
        for (var i = 0; i < q.options.length; i++) '${q.id}-$i',
    ];

    // ترتيب ثابت: يقارن السؤال برك، والخيارات تقعد كيف ظهرت.
    int byQuestion(String a, String b) =>
        a.split('-').first.compareTo(b.split('-').first);

    Future<(List<String>, List<String>)> attempt(int seed) async {
      ExamScreen.createRandom = () => Random(seed);
      await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-1')));
      await tapVisible(tester, find.text('ابدأ التدريب'));
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
      await tapVisible(tester, find.text('إنهاء القسم').last);
      await tapVisible(tester, find.text('ابدأ القسم'));
      // نجمعو الترتيب من كل الصفحة (نسكرولو للتحت).
      final questions = <String>[];
      final options = <String>[];
      for (var i = 0; i < 30; i++) {
        for (final k in visibleOrder(tester, questionKeys)) {
          if (!questions.contains(k)) questions.add(k);
        }
        for (final k in visibleOrder(tester, optionKeys)) {
          if (!options.contains(k)) options.add(k);
        }
        await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byTooltip('إغلاق'));
      await tester.pumpAndSettle();
      await tapVisible(tester, find.text('خروج'));
      return (questions, options);
    }

    await pumpApp(tester);
    await openExamsTab(tester);
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    final (q1, o1) = await attempt(1);
    final (q2, o2) = await attempt(2);
    expect(q1.toSet(), questionKeys.toSet());
    expect(q2.toSet(), questionKeys.toSet());
    expect(o1.toSet(), optionKeys.toSet());
    expect(o2.toSet(), optionKeys.toSet());
    // الزوز يتبدّلو: الأسئلة والخيارات.
    expect(q1, isNot(q2));
    // الخيارات داخل كل سؤال، موش ترتيب الأسئلة برك.
    expect(o1..sort(byQuestion), isNot(o2..sort(byQuestion)));
  });

  testWidgets('الامتحان الشامل: الأسئلة والخيارات يتبدّلو في الأقسام الثلاثة، '
      'وكذلك مع «أعد الامتحان»', (tester) async {
    /// الأسئلة المعروضة بالترتيب، وكل واحد بخياراتو كيف يظهرو.
    List<ExamQuestionView> shown() => tester
        .widgetList<ExamQuestionView>(find.byType(ExamQuestionView))
        .toList();
    List<String> ids() => [for (final v in shown()) v.question.id];
    List<String> options() => [
      for (final q in [
        for (final v in shown())
          if (v.question case final ChoiceQuestion q) q,
      ]..sort((a, b) => a.id.compareTo(b.id)))
        visibleOrder(tester, [
          for (var i = 0; i < q.options.length; i++) '${q.id}-$i',
        ]).join(' '),
    ];

    /// أسئلة كل جزء في القسم، بالترتيب الأصلي.
    List<List<String>> parts(ExamSection s) => [
      ...switch (s) {
        GrammarSection(:final parts) => [
          for (final p in parts) [for (final q in p.questions) q.id],
        ],
        ReadingSection(:final parts) => [
          for (final p in parts) [for (final q in p.questions) q.id],
        ],
        ListeningSection(:final parts) => [
          for (final p in parts) [for (final i in p.items) i.question.id],
        ],
        _ => const <List<String>>[],
      },
    ];

    var created = 0;
    ExamScreen.createRandom = () => Random(++created);

    Future<List<(List<String>, List<String>)>> attempt() async {
      final orders = <(List<String>, List<String>)>[];
      await tapVisible(tester, find.text('ابدأ الامتحان'));
      for (final s in a0LevelExam.sections) {
        await tapVisible(tester, find.text('ابدأ القسم'));
        final order = ids();
        final opts = options();
        // نفس الأسئلة، وكل جزء يقعد مع بعضو تحت عنوانو ونصوصو.
        var at = 0;
        for (final part in parts(s)) {
          expect(
            order.sublist(at, at + part.length).toSet(),
            part.toSet(),
            reason: s.kind.name,
          );
          at += part.length;
        }
        expect(order, hasLength(at));
        // الترتيب يقعد ثابت وسط المحاولة، بعد ما يجاوب.
        final first = shown().first.question;
        await tapVisible(
          tester,
          find.byKey(
            ValueKey(
              first is ChoiceQuestion ? '${first.id}-0' : '${first.id}-true',
            ),
          ),
        );
        expect(ids(), order);
        expect(options(), opts);
        orders.add((order, opts));
        await tapVisible(tester, find.text('إنهاء القسم'));
        await tapVisible(tester, find.text('إنهاء القسم').last);
      }
      return orders;
    }

    final progress = await pumpApp(tester);
    await progress.completeAllLessons('A0');
    await tester.tap(find.text('تعلّم').last);
    await tester.pumpAndSettle();
    final row = find.byKey(const ValueKey('level-exam-A0-1'));
    await scrollTo(tester, row);
    await tapVisible(tester, row);

    final first = await attempt();
    await tapVisible(tester, find.text('أعد الامتحان'));
    final second = await attempt();
    expect(created, 2, reason: 'ترتيب جديد مرّة في كل محاولة');

    for (final (i, s) in a0LevelExam.sections.indexed) {
      final original = [for (final p in parts(s)) ...p];
      expect(first[i].$1, isNot(original), reason: s.kind.name);
      expect(first[i].$1, isNot(second[i].$1), reason: s.kind.name);
      expect(first[i].$2, isNotEmpty, reason: s.kind.name);
      expect(first[i].$2, isNot(second[i].$2), reason: s.kind.name);
    }
  });

  testWidgets('الجواب الصحيح يتحسب صحيح مهما كانت بلاصتو (a/b/c)', (
    tester,
  ) async {
    final reading = goetheA1Exam01.sections[1] as ReadingSection;
    final choices = reading.questions.whereType<ChoiceQuestion>().toList();

    /// الحرف (a، b، c…) اللي قدّام الخيار الصحيح متاع كل سؤال اختيار
    /// (الأجزاء في Column: الأسئلة الكل مبنية حتى اللي برّا الشاشة).
    List<String> correctLetters() => [
      for (final q in choices)
        tester
            .widget<Text>(
              find.descendant(
                of: find.byKey(ValueKey('${q.id}-${q.answer}')),
                matching: find.byWidgetPredicate(
                  (w) => w is Text && RegExp(r'^[a-f]$').hasMatch(w.data ?? ''),
                ),
              ),
            )
            .data!,
    ];

    Future<List<String>> attempt(int seed, {required int wrong}) async {
      ExamScreen.createRandom = () => Random(seed);
      await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-1')));
      await tapVisible(tester, find.text('ابدأ التدريب'));
      // Hören بلا أجوبة.
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
      await tapVisible(tester, find.text('إنهاء القسم').last);
      // Lesen: الصحيح بالرقم الأصلي، وين ما كان على الشاشة.
      await tapVisible(tester, find.text('ابدأ القسم'));
      final letters = <String>[];
      for (final (i, q) in reading.questions.indexed) {
        final right = i >= wrong;
        await answerExamQuestion(tester, q, right: right);
      }
      letters.addAll(correctLetters());
      await tapVisible(tester, find.text('إنهاء القسم'));
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
      final max = reading.questions.length;
      expect(
        find.text('${max - wrong} / $max'),
        findsOneWidget,
        reason: 'seed $seed',
      );
      await tapVisible(tester, find.text('رجوع إلى الامتحانات'));
      return letters;
    }

    await pumpApp(tester);
    await openExamsTab(tester);
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    final first = await attempt(1, wrong: 0);
    // نلقاو بذرة الجواب الصحيح فيها بحرف آخر في سؤال واحد على الأقل.
    var seed = 2;
    var other = await attempt(seed, wrong: 1);
    while (other.join() == first.join() && seed < 6) {
      other = await attempt(++seed, wrong: 1);
    }
    expect(other, isNot(first));
  });

  testWidgets('ترتيب أسئلة اختبار الدرس يتبدّل في كل محاولة', (tester) async {
    // بذرتين يعطيو أول سؤال مختلف.
    List<Object> order(int seed) => [...a0Alphabet.quiz]..shuffle(Random(seed));
    final seeds = [1, for (var s = 2; s < 50; s++) s];
    final other = seeds.firstWhere((s) => order(s).first != order(1).first);

    await pumpApp(tester);
    await openFirstLesson(tester);
    await tapStage(tester, 'stage-grammar-study');
    await runStudy(tester);

    for (final seed in [1, other]) {
      var created = 0;
      QuizScreen.createRandom = () {
        created++;
        return Random(seed);
      };
      await tapStage(tester, 'stage-grammar-quiz');
      await tapVisible(tester, find.text('ابدأ الاختبار'));
      expect(created, 1);
      expect(currentExercise(tester), same(order(seed).first));
      await tester.tap(find.byTooltip('إغلاق'));
      await tester.pumpAndSettle();
    }
  });

  group('مدّة الامتحانات', () {
    test('التدريب بالوقت الرسمي', () {
      expect(goetheA1Exam01.sections.map((s) => s.timeLimit).take(3), [
        const Duration(minutes: 20),
        const Duration(minutes: 25),
        const Duration(minutes: 20),
      ]);
    });

    test('الاستماع: التسجيلات مرتين و20 ثانية لكل سؤال', () {
      const section = ListeningSection(
        parts: [
          ListeningPart(
            title: 'Teil 1',
            instruction: '',
            items: [
              ListeningItem(
                // 6 كلمات وسطرين: 3 ثواني + نص ثانية سكتة.
                lines: [
                  ListeningLine('Wie heißt du?'),
                  ListeningLine('Ich heiße Mia.', voice: 1),
                ],
                question: TrueFalseQuestion(
                  id: 'x',
                  statement: 'Sie heißt Mia.',
                  answer: true,
                ),
              ),
            ],
          ),
        ],
      );
      expect(
        section.parts.single.items.single.estimatedDuration,
        const Duration(milliseconds: 3500),
      );
      // 2 × 3.5 + 20 = 27 ثانية.
      expect(section.timeLimit, const Duration(seconds: 27));
    });

    test('عرض المدّة', () {
      expect(examDurationLabel(arL10n, const Duration(minutes: 8)), '8 دقائق');
      expect(
        examDurationLabel(arL10n, const Duration(minutes: 5, seconds: 7)),
        '5 دقائق و7 ثوانٍ',
      );
      expect(
        examDurationLabel(arL10n, const Duration(seconds: 40)),
        '40 ثانية',
      );
    });
  });
}
