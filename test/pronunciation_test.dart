import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/widgets/pronunciation_sheet.dart';
import 'package:deutsch_master/widgets/word_image.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> pumpHost(
  WidgetTester tester,
  Widget child, {
  bool settle = true,
}) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  useFakeSpeakButtons();
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('ar'),
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: const [Locale('ar')],
      home: Scaffold(body: child),
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}

void main() {
  final word = Course.levels.first.lessons.first.words.firstWhere(
    (w) => w.isNoun,
  );

  testWidgets('النطق: الكلمة ومن بعد الجملة، بنسبة وتلوين', (tester) async {
    final recognizer = useFakeRecognizer(text: word.display);
    await pumpHost(
      tester,
      Builder(
        builder: (context) => FilledButton(
          onPressed: () => PronunciationSheet.show(context, word),
          child: const Text('open'),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    // الكلمة صحيحة.
    await tapVisible(
      tester,
      find.byKey(const ValueKey('pronunciation-record')),
    );
    await tapVisible(tester, find.byKey(const ValueKey('pronunciation-stop')));
    expect(find.textContaining('ممتاز! النطق 100%'), findsOneWidget);
    expect(find.byKey(const ValueKey('colored-reading')), findsOneWidget);
    await tapVisible(tester, find.byKey(const ValueKey('pronunciation-next')));

    // الجملة ناقصة: نسبة أقل.
    recognizer
      ..transcript = word.example.split(' ').first
      ..starts = 0;
    await tapVisible(
      tester,
      find.byKey(const ValueKey('pronunciation-record')),
    );
    await tapVisible(tester, find.byKey(const ValueKey('pronunciation-stop')));
    expect(
      find.byKey(const ValueKey('pronunciation-result-1')),
      findsOneWidget,
    );
    expect(find.textContaining('سمعتُ'), findsOneWidget);
    await tapVisible(tester, find.byKey(const ValueKey('pronunciation-next')));

    expect(find.byKey(const ValueKey('pronunciation-summary')), findsOneWidget);
    expect(find.textContaining('نطق الكلمة: 100%'), findsOneWidget);
    await tapVisible(tester, find.byKey(const ValueKey('pronunciation-close')));
    expect(find.byType(PronunciationSheet), findsNothing);
  });

  testWidgets('بطاقة الكلمة في الدرس فيها زرّ النطق', (tester) async {
    useFakeRecognizer(text: word.display);
    await pumpHost(tester, ListView(children: [WordCard(word: word)]));
    await tapVisible(tester, find.byKey(ValueKey('pronounce-${word.key}')));
    expect(find.byType(PronunciationSheet), findsOneWidget);
  });

  testWidgets('التعرّف ما يخدمش: يسمع برك', (tester) async {
    useFakeRecognizer(available: false);
    await pumpHost(
      tester,
      PronunciationSheet(targets: [word.display, word.example]),
    );
    expect(
      find.byKey(const ValueKey('pronunciation-unavailable')),
      findsOneWidget,
    );
  });

  group('التعرّف على الكلام ما يجاوبش (Redmi)', () {
    testWidgets('التجهيز يعلق: بعد 10 ثواني رسالة، وينجم يسكّر', (
      tester,
    ) async {
      useSilentRecognizer();
      await pumpHost(
        tester,
        PronunciationSheet(targets: [word.display, word.example]),
        settle: false,
      );
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      await tester.pump(const Duration(seconds: 9));
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(
        find.byKey(const ValueKey('pronunciation-unavailable')),
        findsOneWidget,
      );
      expect(find.textContaining('لا تستجيب'), findsOneWidget);
      expect(find.byKey(const ValueKey('speech-retry')), findsOneWidget);
      expect(find.byKey(const ValueKey('speech-skip')), findsOneWidget);
    });

    testWidgets('الاستماع ما يجيب حتى كلمة: يوقف بعد 10 ثواني برسالة', (
      tester,
    ) async {
      final silent = useSilentRecognizer(setupHangs: false);
      await pumpHost(
        tester,
        PronunciationSheet(targets: [word.display, word.example]),
      );
      await tapVisible(
        tester,
        find.byKey(const ValueKey('pronunciation-record')),
      );
      expect(find.byKey(const ValueKey('pronunciation-stop')), findsOneWidget);

      await tester.pump(const Duration(seconds: 11));
      await tester.pump();
      expect(find.byKey(const ValueKey('pronunciation-stop')), findsNothing);
      expect(
        find.byKey(const ValueKey('pronunciation-no-response')),
        findsOneWidget,
      );
      expect(find.textContaining('10 ثوانٍ'), findsOneWidget);
      expect(silent.stops, greaterThan(0));

      // «حاول مرّة أخرى» يرجّع يسمع.
      await tapVisible(tester, find.byKey(const ValueKey('speech-retry')));
      expect(find.byKey(const ValueKey('pronunciation-stop')), findsOneWidget);
      await tester.pump(const Duration(seconds: 11));
    });

    testWidgets('كل سبب برسالتو، و«حاول مرّة أخرى» يعاود التجهيز', (
      tester,
    ) async {
      final fake = useFakeRecognizer(status: SpeechStatus.noPermission);
      await pumpHost(
        tester,
        PronunciationSheet(targets: [word.display, word.example]),
      );
      expect(find.textContaining('الأذونات'), findsOneWidget);

      fake.status = SpeechStatus.noGerman;
      await tapVisible(tester, find.byKey(const ValueKey('speech-retry')));
      expect(fake.initializations, 2);
      expect(find.textContaining('أضف اللغة الألمانية'), findsOneWidget);

      fake.status = SpeechStatus.noService;
      await tapVisible(tester, find.byKey(const ValueKey('speech-retry')));
      expect(find.textContaining('ثبّت تطبيق'), findsOneWidget);

      fake.status = SpeechStatus.ready;
      await tapVisible(tester, find.byKey(const ValueKey('speech-retry')));
      expect(
        find.byKey(const ValueKey('pronunciation-record')),
        findsOneWidget,
      );
    });
  });

  testWidgets('الخدمة ما تجاوبش (Redmi): نافذة Google، والنسبة من النص', (
    tester,
  ) async {
    final native = useFallbackRecognizer(
      stt: SilentRecognizer.new,
      native: FakeNativeSpeech(dialogText: word.display),
    );
    await pumpHost(
      tester,
      PronunciationSheet(targets: [word.display, word.example]),
      settle: false,
    );
    await tester.pump(const Duration(seconds: 11));
    await tester.pumpAndSettle();
    expect(
      find.byKey(const ValueKey('pronunciation-unavailable')),
      findsNothing,
    );

    await tapVisible(
      tester,
      find.byKey(const ValueKey('pronunciation-record')),
    );
    expect(native.dialogs, 1);
    expect(find.textContaining('ممتاز! النطق 100%'), findsOneWidget);
  });

  test('الكلام يجي قبل 10 ثواني: الحدّ ما يوقّفش الاستماع', () async {
    final ends = <SpeechEnd>[];
    final fake = FakeRecognizer(transcript: 'Hallo');
    final guarded = GuardedRecognizer(fake);
    expect(await guarded.initialize(), SpeechStatus.ready);
    await guarded.start(onText: (_) {}, onDone: ends.add);
    await Future<void>.delayed(Duration.zero);
    expect(ends, isEmpty);
    await guarded.stop();
    expect(ends, [SpeechEnd.finished]);
  });

  testWidgets('الصورة تتعرض كان الكلمة عندها صورة برك', (tester) async {
    // «gehen» ما عندهاش صورة (🚶 لـ «spazieren gehen»).
    const verb = Word('gehen', 'يذهب', 'Ich gehe.', 'أذهب.');
    await pumpHost(
      tester,
      Column(
        children: [
          WordImage(word: word),
          const WordImage(word: verb),
        ],
      ),
    );
    expect(word.key, 'das Buch');
    expect(find.byKey(ValueKey('word-image-${word.key}')), findsOneWidget);
    expect(find.byKey(const ValueKey('word-image-gehen')), findsNothing);
  });
}
