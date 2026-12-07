import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/widgets/pronunciation_sheet.dart';
import 'package:deutsch_master/widgets/word_image.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> pumpHost(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  useFakeSpeakButtons();
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('ar'),
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('ar')],
      home: Scaffold(body: child),
    ),
  );
  await tester.pumpAndSettle();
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
    await pumpHost(tester, PronunciationSheet(word: word));
    expect(
      find.byKey(const ValueKey('pronunciation-unavailable')),
      findsOneWidget,
    );
  });

  testWidgets('الصورة تتعرض كان موجودة برك، وللأسماء برك', (tester) async {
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
    expect(find.byType(Image), findsNothing);

    WordImage.urlFor = (_) => 'https://example.invalid/x.png';
    addTearDown(() => WordImage.urlFor = (_) => null);
    await pumpHost(
      tester,
      Column(
        children: [
          WordImage(word: word),
          const WordImage(word: verb),
        ],
      ),
    );
    expect(find.byKey(ValueKey('word-image-${word.key}')), findsOneWidget);
    expect(find.byType(Image), findsOneWidget);
  });
}
