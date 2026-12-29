import 'dart:async';

import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/screens/reading/reading_screen.dart';
import 'package:deutsch_master/services/read_aloud.dart';
import 'package:deutsch_master/services/sentence_reading.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

/// يفتح [passage] على شاشة بحجم هاتف.
Future<ProgressController> pumpReading(
  WidgetTester tester,
  ReadingPassage passage,
) async {
  final controller = await pumpApp(tester);
  ReadingScreen.open(tester.element(find.byType(Scaffold).first), passage);
  await tester.pumpAndSettle();
  return controller;
}

int _correctOption(ReadingQuestion q) => switch (q) {
  ReadingChoice(:final answer) => answer,
  ReadingTrueFalse(:final answer) => answer ? 0 : 1,
};

Future<void> answerQuiz(
  WidgetTester tester,
  ReadingPassage passage, {
  required int wrong,
}) async {
  for (var i = 0; i < passage.questions.length; i++) {
    final q = passage.questions[i];
    final correct = _correctOption(q);
    final option = i < wrong ? (correct == 0 ? 1 : 0) : correct;
    await tapVisible(tester, find.byKey(ValueKey('reading-q$i-o$option')));
  }
  await tapVisible(tester, find.byKey(const ValueKey('reading-check')));
}

void main() {
  final passage = Course.levels.first.readings.first;

  group('compareReading', () {
    test('قراءة كاملة صحيحة = 100%', () {
      final r = compareReading(
        'Das Haus ist groß. „Wie geht’s?“ – Gut!',
        'das haus ist groß wie gehts gut',
      );
      expect(r.percent, 100);
      expect(r.total, 7, reason: 'الشرطة وحدها ما تتحسبش');
      expect(r.mistakes, isEmpty);
    });

    test('كلمة غالطة وكلمة ناقصة', () {
      final r = compareReading(
        'Ich habe einen roten Apfel',
        'ich hatte einen apfel',
      );
      expect(r.words.map((w) => w.status), [
        ReadWordStatus.correct,
        ReadWordStatus.wrong,
        ReadWordStatus.correct,
        ReadWordStatus.missed,
        ReadWordStatus.correct,
      ]);
      expect(r.words[1].heard, 'hatte');
      expect(r.percent, 60);
    });

    test('الكلمات الزايدة ما تنقّصش، والأرقام تتقبل بالأرقام', () {
      final r = compareReading(
        'Mira ist zwölf Jahre alt.',
        'äh mira ist 12 jahre alt ja',
      );
      expect(r.percent, 100);
    });

    test('حرف واحد مختلف في كلمة طويلة يتقبل، في كلمة قصيرة لا', () {
      expect(compareReading('Kartoffel', 'kartoffeln').percent, 100);
      expect(compareReading('Hund', 'hand').percent, 0);
    });

    test('ما قال شي = 0%', () {
      final r = compareReading(passage.text, '');
      expect(r.percent, 0);
      expect(r.mistakes.length, r.total);
    });
  });

  group('ReadingResult', () {
    test('النجاح: 70% في الفهم و90% بالصوت (ولا التجاوز)', () {
      expect(
        const ReadingResult(quizPercent: 75, readAloudPercent: 90).passed,
        isTrue,
      );
      expect(
        const ReadingResult(quizPercent: 75, readAloudPercent: 89).passed,
        isFalse,
      );
      expect(
        const ReadingResult(quizPercent: 50, readAloudPercent: 100).passed,
        isFalse,
      );
      expect(
        const ReadingResult(quizPercent: 100, readAloudSkipped: true).passed,
        isTrue,
      );
    });

    test('الحفظ والقراءة', () {
      const r = ReadingResult(quizPercent: 75, readAloudPercent: 93);
      final back = ReadingResult.fromJson(r.toJson());
      expect(back.quizPercent, 75);
      expect(back.readAloudPercent, 93);
      expect(back.readAloudSkipped, isFalse);
      const s = ReadingResult(quizPercent: 100, readAloudSkipped: true);
      expect(ReadingResult.fromJson(s.toJson()).readAloudSkipped, isTrue);
    });
  });

  group('ProgressController', () {
    test('النص يتفتح بعد الدرس متاعو', () async {
      final progress = await makeController();
      expect(progress.isReadingUnlocked(passage), isFalse);
      await progress.completeAllLessons('A0');
      expect(progress.isReadingUnlocked(passage), isTrue);
    });

    test('نتيجة أضعف ما تمسحش الأحسن، والنتيجة تتحفظ', () async {
      final progress = await makeController();
      await progress.recordReading(
        passage,
        const ReadingResult(quizPercent: 100, readAloudPercent: 95),
      );
      await progress.recordReading(
        passage,
        const ReadingResult(quizPercent: 50, readAloudPercent: 20),
      );
      expect(progress.readingResult(passage)?.readAloudPercent, 95);
      expect(progress.passedReadings(Course.levels.first), 1);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.isReadingPassed(passage), isTrue);
    });
  });

  group('شاشة القراءة', () {
    testWidgets('الاستماع، الفهم، والقراءة بالصوت جملة بجملة حتى النجاح', (
      tester,
    ) async {
      final recognizer = useFakeRecognizer(text: 'Das Haus');
      final progress = await pumpReading(tester, passage);
      final tokens = readingTokens(passage.text);
      final sentences = splitSentences(tokens).length;

      expect(find.byKey(const ValueKey('reading-text')), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));

      // جوابين غالطين من 4 = 50%: يعاود.
      await answerQuiz(tester, passage, wrong: 2);
      expect(find.byKey(const ValueKey('reading-retry-quiz')), findsOneWidget);
      await tapVisible(
        tester,
        find.byKey(const ValueKey('reading-retry-quiz')),
      );
      await answerQuiz(tester, passage, wrong: 1);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-aloud')));

      // وقف وسط الجملة الأولى: ما فماش نتيجة، يكمّل من وين وقف.
      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(find.text('الجملة 1 من $sentences'), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-stop')));
      expect(find.byKey(const ValueKey('reading-colored')), findsNothing);
      expect(find.byKey(const ValueKey('reading-paused')), findsOneWidget);

      // يكمّل بأغلاط (كلمة من 2): الجملة الأولى ما نجحتش، ما نتعدّاوش.
      recognizer
        ..transcript = [
          for (var i = 2; i < tokens.length; i++)
            i % 2 == 0 && i < tokens.length - 1 ? 'xx' : tokens[i],
        ].join(' ')
        ..starts = 0;
      await tapVisible(tester, find.byKey(const ValueKey('reading-resume')));
      expect(
        find.byKey(const ValueKey('reading-sentence-failed')),
        findsOneWidget,
      );
      expect(find.text('الجملة 1 من $sentences'), findsOneWidget);
      expect(
        find.text('لم تقرأ الجملة قراءة صحيحة. حاول مرّة أخرى.'),
        findsOneWidget,
      );
      expect(find.text('أعد القراءة'), findsOneWidget);
      final redo = find.byKey(const ValueKey('reading-resume'));
      expect(tester.getSize(redo).height, greaterThanOrEqualTo(64));
      expect(find.byKey(const ValueKey('reading-colored')), findsNothing);

      // يتخطّى الجمل الكل: تتحسب خاطئة، والنتيجة راسبة.
      for (var s = 0; s < sentences; s++) {
        await tapVisible(
          tester,
          find.byKey(const ValueKey('reading-skip-sentence')),
        );
      }
      expect(find.byKey(const ValueKey('reading-colored')), findsOneWidget);
      // بلا شرح مربوط: ما فماش بطاقة فارغة.
      expect(find.byKey(const ValueKey('reading-explain')), findsNothing);
      expect(find.byKey(const ValueKey('reading-retry-aloud')), findsOneWidget);

      // قراءة كاملة من الأوّل: ناجح، والنص يكمل وحدو.
      recognizer
        ..transcript = passage.text
        ..starts = 0;
      await tapVisible(
        tester,
        find.byKey(const ValueKey('reading-retry-aloud')),
      );
      await tapVisible(tester, find.byKey(const ValueKey('reading-finish')));

      expect(find.text('نجحت في هذا النص!'), findsOneWidget);
      final result = progress.readingResult(passage)!;
      expect(result.quizPercent, 75);
      expect(result.readAloudPercent, 100);
      expect(result.passed, isTrue);
    });

    testWidgets('الميكروفون ظاهر: تنبيه في الأسئلة، وزرّ البداية بأيقونة', (
      tester,
    ) async {
      useFakeRecognizer();
      await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));

      // قبل النجاح: الطالب يعرف اللي القراءة بالصوت تجي بعد الأسئلة.
      expect(find.byKey(const ValueKey('reading-aloud-hint')), findsOneWidget);
      await answerQuiz(tester, passage, wrong: 0);
      expect(find.byKey(const ValueKey('reading-aloud-hint')), findsNothing);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-aloud')));

      // زرّ البداية فيه الميكروفون قبل ما يبدا الاستماع.
      Finder icon(String key, IconData data) => find.descendant(
        of: find.byKey(ValueKey(key)),
        matching: find.byIcon(data),
      );
      expect(icon('reading-start', Icons.mic), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(icon('reading-stop', Icons.stop), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-stop')));
      expect(icon('reading-resume', Icons.mic), findsOneWidget);
    });

    testWidgets('نافذة Google: الجملة الكاملة تتعدّى وحدها، والمقطوعة تكمّل', (
      tester,
    ) async {
      final tokens = readingTokens(passage.text);
      final sentences = splitSentences(tokens);
      String part(int from, int to) => tokens.sublist(from, to).join(' ');
      final second = sentences[1];
      final native = FakeNativeSpeech();
      native.dialogQueue.addAll([
        part(0, sentences[0].end), // الجملة الأولى كاملة
        part(second.start, second.start + 2), // النافذة تتسكّر وسط الثانية
        part(second.start + 2, tokens.length), // الباقي
      ]);
      useFallbackRecognizer(stt: SilentRecognizer.new, native: native);
      final progress = await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      final toAloud = find.byKey(const ValueKey('reading-to-aloud'));
      await tester.ensureVisible(toAloud);
      await tester.pumpAndSettle();
      await tester.tap(toAloud);
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();

      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(native.dialogs, 2, reason: 'الجملة الأولى كملت: الثانية وحدها');
      expect(find.byKey(const ValueKey('reading-resume')), findsOneWidget);
      expect(find.text('الجملة 2 من ${sentences.length}'), findsOneWidget);

      await tapVisible(tester, find.byKey(const ValueKey('reading-resume')));
      expect(native.dialogs, 3);
      expect(find.byKey(const ValueKey('reading-colored')), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-finish')));
      expect(progress.readingResult(passage)!.readAloudPercent, 100);
    });

    testWidgets('«انتظر…» وهو يتعاود يبدا، ومن بعد «اقرأ الآن»', (
      tester,
    ) async {
      final engine = _ManualRecognizer();
      createSpeechRecognizer = () => engine;
      addTearDown(() => createSpeechRecognizer = defaultSpeechRecognizer);
      await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-aloud')));
      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));

      expect(find.byKey(const ValueKey('reading-wait')), findsOneWidget);
      expect(find.byKey(const ValueKey('reading-now')), findsNothing);
      engine.onReady!();
      await tester.pump();
      expect(find.byKey(const ValueKey('reading-now')), findsOneWidget);
      expect(find.text('اقرأ الآن'), findsOneWidget);

      // الجلسة توفات (سكتة): المحرّك يتعاود يبدا، «انتظر…» من جديد.
      engine.onText!('Das Haus');
      engine.onDone!(SpeechEnd.finished);
      await tester.pump();
      expect(engine.starts, 2);
      expect(find.byKey(const ValueKey('reading-wait')), findsOneWidget);
      // أوّل كلمة مسموعة تكفي كإشارة.
      engine.onText!('ist');
      await tester.pump();
      expect(find.byKey(const ValueKey('reading-now')), findsOneWidget);
    });

    testWidgets('نافذة Google مفتوحة: ما فماش زرّ «توقّف» تحتها', (
      tester,
    ) async {
      final native = _PendingDialogNative();
      useFallbackRecognizer(stt: SilentRecognizer.new, native: native);
      await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      final toAloud = find.byKey(const ValueKey('reading-to-aloud'));
      await tester.ensureVisible(toAloud);
      await tester.pumpAndSettle();
      await tester.tap(toAloud);
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();

      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(native.dialogs, 1);
      expect(find.byKey(const ValueKey('reading-dialog')), findsOneWidget);
      expect(find.byKey(const ValueKey('reading-stop')), findsNothing);

      // النافذة تتسكّر بلا كلام («Didn't catch that»): رسالة، موش تعليق.
      native.pending!.complete(null);
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('reading-no-response')), findsOneWidget);
    });

    testWidgets('التعرّف على الكلام ما يخدمش: يتجاوز', (tester) async {
      useFakeRecognizer(available: false);
      final progress = await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-aloud')));

      expect(
        find.byKey(const ValueKey('reading-stt-unavailable')),
        findsOneWidget,
      );
      await tapVisible(
        tester,
        find.byKey(const ValueKey('reading-skip-aloud')),
      );
      final result = progress.readingResult(passage)!;
      expect(result.readAloudSkipped, isTrue);
      expect(result.passed, isTrue);
    });

    testWidgets('التجهيز يعلق: بعد 10 ثواني رسالة، ويتجاوز', (tester) async {
      useSilentRecognizer();
      final progress = await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      final toAloud = find.byKey(const ValueKey('reading-to-aloud'));
      await tester.ensureVisible(toAloud);
      await tester.pumpAndSettle();
      await tester.tap(toAloud);
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(seconds: 11));
      await tester.pump();
      expect(
        find.byKey(const ValueKey('reading-stt-unavailable')),
        findsOneWidget,
      );
      expect(find.textContaining('لا تستجيب'), findsOneWidget);
      await tapVisible(
        tester,
        find.byKey(const ValueKey('reading-skip-aloud')),
      );
      expect(progress.readingResult(passage)!.readAloudSkipped, isTrue);
    });

    testWidgets('الاستماع ما يجيب حتى كلمة: يوقف بعد 10 ثواني برسالة', (
      tester,
    ) async {
      final silent = useSilentRecognizer(setupHangs: false);
      final progress = await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-aloud')));
      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(find.byKey(const ValueKey('reading-stop')), findsOneWidget);

      await tester.pump(const Duration(seconds: 11));
      await tester.pump();
      expect(find.byKey(const ValueKey('reading-stop')), findsNothing);
      expect(find.byKey(const ValueKey('reading-no-response')), findsOneWidget);
      expect(find.textContaining('10 ثوانٍ'), findsOneWidget);
      expect(silent.stops, greaterThan(0));
      await tapVisible(
        tester,
        find.byKey(const ValueKey('reading-skip-aloud')),
      );
      expect(progress.readingResult(passage)!.readAloudSkipped, isTrue);
    });

    testWidgets('الخدمة ما تجاوبش: نافذة Google بالنص، والنتيجة منو', (
      tester,
    ) async {
      final native = useFallbackRecognizer(
        stt: SilentRecognizer.new,
        native: FakeNativeSpeech(dialogText: passage.text),
      );
      final progress = await pumpReading(tester, passage);
      await tapVisible(tester, find.byKey(const ValueKey('reading-to-quiz')));
      await answerQuiz(tester, passage, wrong: 0);
      final toAloud = find.byKey(const ValueKey('reading-to-aloud'));
      await tester.ensureVisible(toAloud);
      await tester.pumpAndSettle();
      await tester.tap(toAloud);
      await tester.pump(const Duration(seconds: 11));
      await tester.pumpAndSettle();
      expect(
        find.byKey(const ValueKey('reading-stt-unavailable')),
        findsNothing,
      );

      await tapVisible(tester, find.byKey(const ValueKey('reading-start')));
      expect(native.dialogs, 1);
      expect(find.byKey(const ValueKey('reading-colored')), findsOneWidget);
      await tapVisible(tester, find.byKey(const ValueKey('reading-finish')));
      expect(progress.readingResult(passage)!.readAloudPercent, 100);
    });
  });

  testWidgets('كل مرحلة تبدا من فوق، حتى كي اللي قبلها توفات من تحت', (
    tester,
  ) async {
    useFakeRecognizer(text: passage.text);
    await pumpReading(tester, passage);
    tester.view.physicalSize = const Size(1080, 1200);
    await tester.pumpAndSettle();
    ScrollPosition position() => tester
        .state<ScrollableState>(find.byType(Scrollable).hitTestable().last)
        .position;
    Future<void> toEnd() async {
      expect(position().maxScrollExtent, greaterThan(0));
      position().jumpTo(position().maxScrollExtent);
      await tester.pumpAndSettle();
    }

    await toEnd();
    await tester.tap(find.byKey(const ValueKey('reading-to-quiz')));
    await tester.pumpAndSettle();
    expect(position().pixels, 0, reason: 'الأسئلة');
    position().jumpTo(position().maxScrollExtent);
    await tester.pumpAndSettle();
    await answerQuiz(tester, passage, wrong: 0);
    await toEnd();
    await tester.tap(find.byKey(const ValueKey('reading-to-aloud')));
    await tester.pumpAndSettle();
    expect(position().pixels, 0, reason: 'القراءة بالصوت');
    await toEnd();
    await tester.tap(find.byKey(const ValueKey('reading-start')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('reading-aloud-result')), findsOneWidget);
    expect(position().pixels, 0, reason: 'نتيجة القراءة');
  });

  testWidgets('بطاقة القراءة في «تعلّم» تفتح قائمة النصوص', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('تعلّم'));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.byKey(const ValueKey('readings-A0')));
    await tapVisible(tester, find.byKey(const ValueKey('readings-A0')));
    expect(find.byKey(const ValueKey('readings-passed')), findsOneWidget);
    expect(find.byKey(ValueKey('reading-${passage.id}')), findsOneWidget);
  });
}

/// تعرّف التست يتحكّم فيه: يحفظ الـ callbacks متاع آخر جلسة.
class _ManualRecognizer implements SpeechRecognizer {
  int starts = 0;
  void Function(String text)? onText;
  void Function(SpeechEnd end)? onDone;
  void Function()? onReady;

  @override
  Future<SpeechStatus> initialize() async => SpeechStatus.ready;

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {
    starts++;
    this.onText = onText;
    this.onDone = onDone;
    this.onReady = onReady;
  }

  @override
  Future<void> stop() async {}
}

/// نافذة Google تقعد مفتوحة حتى التست يسكّرها.
class _PendingDialogNative extends FakeNativeSpeech {
  Completer<String?>? pending;

  @override
  Future<String?> dialog() {
    dialogs++;
    return (pending = Completer<String?>()).future;
  }
}
