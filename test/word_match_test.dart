// «اربط الكلمات» (بلا نتيجة)، وقوائم المهارات بالشكل الجديد على شاشة صغيرة.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/screens/vocabulary/word_match_screen.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String k) => find.byKey(ValueKey(k));

Future<void> _openMatch(WidgetTester tester, Lesson lesson) async {
  WordMatchScreen.open(tester.element(find.byType(AppNavBar)), lesson).ignore();
  await tester.pumpAndSettle();
}

Future<void> _playRounds(WidgetTester tester, int rounds) async {
  for (var round = 0; round < rounds; round++) {
    for (var i = 0; i < WordMatchScreen.pairsPerRound; i++) {
      await tapVisible(tester, _key('match-word-$i'));
      await tapVisible(tester, _key('match-meaning-$i'));
    }
    await tapVisible(tester, _key('match-next'));
  }
}

Icon? _icon(WidgetTester tester, Finder card) => tester
    .widgetList<Icon>(find.descendant(of: card, matching: find.byType(Icon)))
    .firstOrNull;

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });
  setUp(() => WordMatchScreen.createRandom = () => Random(3));
  tearDown(() => WordMatchScreen.createRandom = Random.new);

  testWidgets('زوج صحيح يثبت، والغالط يبان بالأحمر ويرجع', (tester) async {
    final c = await pumpApp(tester);
    await _openMatch(tester, c.levelDefinitions.first.lessons.first);
    await tapVisible(tester, _key('match-word-0'));
    await tester.tap(_key('match-meaning-1'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(_icon(tester, _key('match-word-0'))?.icon, Icons.cancel);
    expect(_icon(tester, _key('match-meaning-1'))?.icon, Icons.cancel);
    await tester.pump(const Duration(seconds: 1));
    expect(_icon(tester, _key('match-word-0')), isNull);

    // المعنى قبل الكلمة يخدم زادة.
    await tapVisible(tester, _key('match-meaning-0'));
    await tapVisible(tester, _key('match-word-0'));
    expect(_icon(tester, _key('match-word-0'))?.icon, Icons.check_circle);
    expect(_icon(tester, _key('match-meaning-0'))?.icon, Icons.check_circle);
    expect(
      tester
          .widget<FilledButton>(
            find.descendant(
              of: _key('match-next'),
              matching: find.byType(FilledButton),
            ),
          )
          .onPressed,
      isNull,
    );
  });

  testWidgets('الجولات الكل: 5 XP مرّة وحدة للدرس', (tester) async {
    final c = await pumpApp(tester);
    final xp = c.xpToday;
    await _openMatch(tester, c.levelDefinitions.first.lessons.first);
    await _playRounds(tester, WordMatchScreen.maxRounds - 1);
    expect(c.xpToday, xp, reason: 'قبل آخر جولة');
    await _playRounds(tester, 1);
    expect(_key('match-done'), findsOneWidget);
    expect(_key('match-xp'), findsOneWidget);
    expect(c.xpToday, xp + Xp.wordMatch);

    await tapVisible(tester, _key('match-again'));
    await _playRounds(tester, WordMatchScreen.maxRounds);
    expect(_key('match-done'), findsOneWidget);
    expect(_key('match-xp'), findsNothing);
    expect(c.xpToday, xp + Xp.wordMatch);
  });

  testWidgets('وصل لحدّ النهار: ما يزيد شي', (tester) async {
    final c = await pumpApp(tester, {
      'motivation': jsonEncode({
        'xp': {'2026-12-03': Xp.dailyCap},
      }),
    });
    expect(c.xpToday, Xp.dailyCap);
    await _openMatch(tester, c.levelDefinitions.first.lessons.first);
    await _playRounds(tester, WordMatchScreen.maxRounds);
    expect(_key('match-done'), findsOneWidget);
    expect(_key('match-xp'), findsNothing);
    expect(c.xpToday, Xp.dailyCap);
  });

  testWidgets('في الدرس: يظهر بعد تعلّم الكلمات برك', (tester) async {
    final c = await pumpApp(tester);
    final lesson = c.levelDefinitions.first.lessons.first;
    LessonScreen.open(tester.element(find.byType(AppNavBar)), lesson).ignore();
    await tester.pumpAndSettle();
    expect(_key('stage-word-match'), findsNothing);
    await c.recordStudy(lesson, LessonPart.grammar);
    await c.recordQuizAttempt(
      lesson,
      LessonPart.grammar,
      const QuizResult(correct: 5, total: 5, passPercent: 80),
    );
    await tester.pumpAndSettle();
    expect(_key('stage-word-match'), findsNothing);
    await c.recordStudy(lesson, LessonPart.vocabulary);
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('stage-word-match'));
    expect(find.byType(WordMatchScreen), findsOneWidget);
  });

  for (final language in AppLanguage.values) {
    testWidgets('شاشة 320 وخط ×1.3: ${language.name}', (tester) async {
      final c = await pumpApp(tester);
      tester.view.physicalSize = const Size(320 * 3, 640 * 3);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      c.developerMode = true;
      addTearDown(() => c.developerMode = false);
      await tester.runAsync(() => c.setLanguage(language));
      await tester.pumpAndSettle();
      final context = tester.element(find.byType(AppNavBar));

      Future<void> check(String where, Future<void> Function() open) async {
        open().ignore();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: where);
        final cut = tester
            .renderObjectList<RenderParagraph>(find.byType(RichText))
            .where((p) => p.hasSize)
            .where(
              (p) =>
                  p.didExceedMaxLines || p.textSize.width > p.size.width + 0.5,
            )
            .map((p) => p.text.toPlainText());
        expect(cut, isEmpty, reason: where);
        Navigator.of(context).popUntil((r) => r.isFirst);
        await tester.pumpAndSettle();
      }

      int longest(Word w) =>
          w.display.split(' ').fold(0, (n, part) => max(n, part.length));
      for (final level in c.levelDefinitions.skip(1)) {
        final code = level.code;
        // الدرس اللي فيه أطول كلمة: الخط الكبير يلزمو يكفي.
        final lesson = level.lessons.reduce(
          (a, b) =>
              b.words.map(longest).reduce(max) >
                  a.words.map(longest).reduce(max)
              ? b
              : a,
        );
        await check(
          '$code match ${lesson.id}',
          () => WordMatchScreen.open(context, lesson),
        );
        await check('$code words', () => VocabularyScreen.open(context, level));
        await check('$code read', () => ReadingListScreen.open(context, level));
        await check(
          '$code hear',
          () => ListeningListScreen.open(context, code),
        );
        await check(
          '$code talk list',
          () => ConversationListScreen.open(context, code),
        );
        await check(
          '$code talk',
          () => ConversationScreen.open(
            context,
            c.conversationsFor(code).first,
            code,
          ),
        );
        await check(
          '$code write list',
          () => WritingListScreen.open(context, code),
        );
        final part = c.writingParts(code).last;
        await check(
          '$code write',
          () => WritingScreen.open(context, part, part.units.first),
        );
      }
    });
  }
}
