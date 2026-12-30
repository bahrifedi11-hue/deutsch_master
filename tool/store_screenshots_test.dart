// لقطات الشاشة متاع Google Play (`docs/play_store/listing.md`): شاشات
// التطبيق الحقيقية بخطّو وصورو، مرسومة بلا هاتف، في إطار 1080×1920 مع
// الجملة فوقها. التقدّم مثال (طالب في A1)، وما فماش طلبة وهميين ولا بريد.
//
//   flutter test tool/store_screenshots_test.dart
//   flutter test tool/store_screenshots_test.dart --dart-define=LANG=fr
//
// يكتب: docs/play_store/screenshots/<lang>/01…08.png (ar، ولا fr، ولا en)
import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:deutsch_master/data/word_images.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_screen.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/theme/app_colors.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/journey_art.dart';
import 'package:deutsch_master/widgets/step_layout.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../test/helpers.dart';
import '../test/support/challenge_play.dart';

const _language = String.fromEnvironment('LANG', defaultValue: 'ar');

/// الجملة فوق كل لقطة (نفس الجداول في listing*.md).
const _captions = {
  'ar': {
    '01-home': 'رحلتك إلى ألمانيا تبدأ هنا،\nمن A0 إلى C1',
    '02-learn': 'كل مستوى مرحلة في الرحلة',
    '03-exercise': 'تفسير بالعربية بعد كل إجابة',
    '04-words': 'كل كلمة بالصوت والمثال',
    '05-conversation': 'حوارات من الحياة اليومية، بالصوت',
    '06-exams': '20 امتحاناً تدريبياً\nمن A1 إلى C1',
    '07-challenge': '10 أسئلة، 15 ثانية لكل سؤال',
    '08-progress': 'تقدّمك وتقريرك الأسبوعي',
  },
  'fr': {
    '01-home': 'Ton voyage vers l’Allemagne\ncommence ici, de A0 à C1',
    '02-learn': 'Chaque niveau est une étape',
    '03-exercise': 'Une explication\naprès chaque réponse',
    '04-words': 'Chaque mot avec le son\net un exemple',
    '05-conversation': 'Des dialogues du quotidien,\navec le son',
    '06-exams': '20 examens d’entraînement\nde A1 à C1',
    '07-challenge': '10 questions,\n15 secondes chacune',
    '08-progress': 'Ta progression\net ton bilan de la semaine',
  },
  'en': {
    '01-home': 'Your journey to Germany\nstarts here, from A0 to C1',
    '02-learn': 'Every level is a stage',
    '03-exercise': 'An explanation\nafter every answer',
    '04-words': 'Every word with sound\nand an example',
    '05-conversation': 'Everyday dialogues,\nwith sound',
    '06-exams': '20 practice exams\nfrom A1 to C1',
    '07-challenge': '10 questions,\n15 seconds each',
    '08-progress': 'Your progress\nand weekly report',
  },
};

const _frame = Size(1080, 1920);

/// بلاصة الشاشة في الإطار.
const _screen = Rect.fromLTWH(90, 330, 900, 1530);
const _scale = 2.2;

/// أوّل 9 دروس في A1، بتاريخ إكمالها (اليوم: الخميس 3 ديسمبر 2026).
const _done = {
  'a1-01-numbers': '2026-11-23',
  'a1-02-present-regular': '2026-11-24',
  'a1-03-present-irregular': '2026-11-25',
  'a1-04-word-order': '2026-11-26',
  'a1-05-questions': '2026-11-28',
  'a1-06-articles': '2026-11-30',
  'a1-07-plural': '2026-12-01',
  'a1-08-nominative': '2026-12-02',
  'a1-09-accusative': '2026-12-03',
};

final _progress = <String, Object>{
  'placement.level': 'A1',
  'progress.completed_lessons': _done.keys.toList(),
  'progress.completed_on': jsonEncode(_done),
  'progress.level_started': jsonEncode({'A1': '2026-11-23'}),
  'account.offer_dismissed': true,
  'reminders.offer_dismissed': true,
  'motivation': jsonEncode({
    'keys': [for (final id in _done.keys) 'lesson:$id'],
    'xp': {
      '2026-11-23': 120,
      '2026-11-24': 95,
      '2026-11-25': 110,
      '2026-11-26': 130,
      '2026-11-27': 45,
      '2026-11-28': 105,
      '2026-11-29': 60,
      '2026-11-30': 140,
      '2026-12-01': 115,
      '2026-12-02': 125,
      '2026-12-03': 90,
    },
    'active': [
      for (var d = 23; d <= 30; d++) '2026-11-$d',
      for (var d = 1; d <= 3; d++) '2026-12-0$d',
    ],
    'badges': {
      'first-lesson': '2026-11-23',
      'streak-7': '2026-11-29',
      'words-100': '2026-11-28',
    },
    'tallies': {
      '2026-12-01': {
        'grammar': [18, 22],
        'vocabulary': [21, 24],
        'listening': [6, 9],
      },
      '2026-12-02': {
        'grammar': [15, 18],
        'vocabulary': [19, 22],
        'reading': [4, 5],
      },
    },
  }),
};

Future<void> _load(String family, Iterable<Future<ByteData>> fonts) {
  final loader = FontLoader(family);
  fonts.forEach(loader.addFont);
  return loader.load();
}

Future<ProgressController> _pump(WidgetTester tester) async {
  if (_language != 'ar') useOpenLanguages(AppLanguage.values.toSet());
  final c = await pumpApp(tester, _progress);
  if (_language != 'ar') {
    // ملفات الترجمة تتقرا برّا الوقت الوهمي.
    await tester.runAsync(
      () => c.setLanguage(AppLanguage.fromCode(_language)!),
    );
  }
  tester.view.physicalSize = _screen.size;
  tester.view.devicePixelRatio = _scale;
  await tester.pumpAndSettle();
  return c;
}

BuildContext _context(WidgetTester tester) =>
    tester.element(find.byType(AppNavBar));

Future<void> _openTab(
  WidgetTester tester,
  String Function(AppLocalizations l) label,
) async {
  final bar = find.byType(AppNavBar);
  await tester.tap(
    find.descendant(
      of: bar,
      matching: find.text(label(tester.element(bar).l10n)),
    ),
  );
  await tester.pumpAndSettle();
}

/// ينزّل الصفحة حتى يولّي [f] الفوق: بطاقة المطوّر (debug برك) وأسماء
/// مؤسسات الامتحانات ما تدخلش في صور المتجر.
Future<void> _scrollTo(WidgetTester tester, Finder f) async {
  await scrollTo(tester, f);
  await Scrollable.ensureVisible(tester.element(f), alignment: 0.03);
  await tester.pumpAndSettle();
}

Lesson _lesson(ProgressController c, String id) =>
    c.levelDefinitions.expand((l) => l.lessons).firstWhere((l) => l.id == id);

/// يصوّر الشاشة كيف ما هي، ويحطّها في الإطار مع [caption].
Future<void> _shoot(WidgetTester tester, String name) async {
  final caption = _captions[_language]![name]!;
  // صور الكلمات (SVG) تتحمّل برّا الوقت الوهمي.
  await tester.runAsync(
    () => Future<void>.delayed(const Duration(milliseconds: 300)),
  );
  await tester.pump();
  expect(tester.takeException(), isNull);
  // ignore: invalid_use_of_protected_member
  final layer = tester.binding.renderViews.first.layer! as OffsetLayer;
  await tester.runAsync(() async {
    final app = await layer.toImage(Offset.zero & _screen.size);
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder)
      ..drawRect(Offset.zero & _frame, Paint()..color = AppColors.black);
    final text = TextPainter(
      text: TextSpan(
        text: caption,
        style: const TextStyle(
          fontFamily: 'Tajawal',
          fontSize: 60,
          fontWeight: FontWeight.w700,
          height: 1.3,
          color: AppColors.white,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: _language == 'ar' ? TextDirection.rtl : TextDirection.ltr,
      maxLines: 2,
    )..layout(maxWidth: _frame.width - 140);
    expect(text.didExceedMaxLines, isFalse, reason: caption);
    text.paint(
      canvas,
      Offset((_frame.width - text.width) / 2, 145 - text.height / 2),
    );
    for (final (x, color) in [
      (440.0, AppColors.red),
      (540.0, AppColors.gold),
    ]) {
      canvas.drawRect(Rect.fromLTWH(x, 262, 100, 8), Paint()..color = color);
    }
    canvas
      ..clipRRect(RRect.fromRectAndRadius(_screen, const Radius.circular(36)))
      ..drawImage(app, _screen.topLeft, Paint());
    final image = await recorder.endRecording().toImage(1080, 1920);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File('docs/play_store/screenshots/$_language/$name.png');
    file.parent.createSync(recursive: true);
    file.writeAsBytesSync(bytes!.buffer.asUint8List());
  });
}

/// الظلال في التستات مستطيلات سوداء؛ نرجّعوها حقيقية وقت التصوير برك.
void _shot(String name, Future<void> Function(WidgetTester tester) body) =>
    testWidgets(name, (tester) async {
      debugDisableShadows = false;
      try {
        await body(tester);
      } finally {
        debugDisableShadows = true;
      }
    });

void main() {
  setUpAll(() async {
    await _load('Tajawal', [
      for (final f in Directory('assets/fonts').listSync().whereType<File>())
        if (f.path.endsWith('.ttf'))
          Future.value(ByteData.sublistView(f.readAsBytesSync())),
    ]);
    await _load('MaterialIcons', [
      rootBundle.load('fonts/MaterialIcons-Regular.otf'),
    ]);
  });
  setUp(() => ChallengeScreen.createRandom = () => Random(3));
  tearDown(() => ChallengeScreen.createRandom = Random.new);

  _shot('01-home', (tester) async {
    await _pump(tester);
    await _shoot(tester, '01-home');
  });

  _shot('02-learn', (tester) async {
    await _pump(tester);
    await _openTab(tester, (l) => l.navLearn);
    await _scrollTo(tester, find.byType(JourneyStageBanner).first);
    await _shoot(tester, '02-learn');
  });

  _shot('03-exercise', (tester) async {
    final c = await _pump(tester);
    StudyScreen.openStudy(
      _context(tester),
      _lesson(c, 'a1-09-accusative'),
      LessonPart.grammar,
    ).ignore();
    await tester.pumpAndSettle();
    while (find.byType(ExerciseView).evaluate().isEmpty) {
      await tapVisible(tester, find.byType(StepButton));
    }
    final exercise = currentExercise(tester) as FillBlankExercise;
    await tapVisible(tester, byKey('option:${exercise.answer}'));
    await tapVisible(tester, find.byType(StepButton));
    await _shoot(tester, '03-exercise');
  });

  _shot('04-words', (tester) async {
    final c = await _pump(tester);
    // أوّل ثلاث أسماء متتالية في A1 عندهم صور.
    final (lesson, i) = [
      for (final l in c.levelDefinitions[1].lessons)
        for (var i = 0; i + 2 < l.words.length; i++)
          if (l.words
              .skip(i)
              .take(3)
              .every((w) => w.article != null && wordImages[w.key] != null))
            (l, i),
    ].first;
    StudyScreen.openStudy(
      _context(tester),
      lesson,
      LessonPart.vocabulary,
    ).ignore();
    await tester.pumpAndSettle();
    final card = byKey('word-${lesson.words[i].key}');
    await tester.scrollUntilVisible(
      card,
      150,
      scrollable: find.byType(Scrollable).hitTestable().last,
    );
    await Scrollable.ensureVisible(tester.element(card), alignment: 0.03);
    await tester.pumpAndSettle();
    await _shoot(tester, '04-words');
  });

  _shot('05-conversation', (tester) async {
    final c = await _pump(tester);
    ConversationScreen.open(
      _context(tester),
      c.conversations.firstWhere((t) => t.id == 'conv-restaurant'),
      'A2',
    ).ignore();
    await tester.pumpAndSettle();
    await _shoot(tester, '05-conversation');
  });

  _shot('06-exams', (tester) async {
    await _pump(tester);
    await _openTab(tester, (l) => l.navExams);
    await _scrollTo(tester, byKey('exam-level-A1'));
    await _shoot(tester, '06-exams');
  });

  _shot('07-challenge', (tester) async {
    final c = await _pump(tester);
    await openChallenge(tester);
    await startChallenge(tester);
    for (var i = 0; i < 3; i++) {
      await answerChallenge(tester, c, correctly: true);
    }
    await tester.pump(const Duration(seconds: 4));
    await _shoot(tester, '07-challenge');
  });

  _shot('08-progress', (tester) async {
    await _pump(tester);
    await _openTab(tester, (l) => l.navProgress);
    await _shoot(tester, '08-progress');
  });
}
