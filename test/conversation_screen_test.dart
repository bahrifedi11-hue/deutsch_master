// شاشات المحادثة الفردية: القائمة، الحوار، الجمل، الأسئلة، والحفظ؛ بالثلاث
// لغات وعلى الشاشات الصغار بالخط الحقيقي.
import 'dart:io';

import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/conversation.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/services/read_aloud.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/speak_button.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

final _arabic = RegExp(r'[\u0600-\u06FF]');
final _topic = ConversationCatalog.all.first;
final _unit = _topic.unit('A1');
final _a1 = _topicsOf('A1');

List<ConversationTopic> _topicsOf(String level) => [
  for (final t in ConversationCatalog.all)
    if (t.hasLevel(level)) t,
];

Future<void> _scrollToKey(WidgetTester tester, String key) async {
  await tester.scrollUntilVisible(
    _key(key),
    400,
    scrollable: find.byType(Scrollable).hitTestable().last,
  );
  await tester.drag(
    find.byType(ListView).hitTestable().last,
    const Offset(0, -300),
  );
  await tester.pumpAndSettle();
}

Finder _key(String key) => find.byKey(ValueKey(key));

/// القائمة بالمواضيع الكل مفتوحة (وضع المطوّر): الحدّ اليومي في
/// `daily_tasks_test.dart`.
Future<void> _openList(WidgetTester tester, {String level = 'A1'}) async {
  tester
          .element(find.byType(AppNavBar))
          .getInheritedWidgetOfExactType<ProgressScope>()!
          .notifier!
          .developerMode =
      true;
  await tester.pump();
  ConversationListScreen.open(
    tester.element(find.byType(AppNavBar)),
    level,
  ).ignore();
  await tester.pumpAndSettle();
}

Future<void> _openTopic(WidgetTester tester, [String? id]) async {
  final tile = _key('topic-${id ?? _topic.id}');
  await tester.scrollUntilVisible(
    tile,
    200,
    scrollable: find.byType(Scrollable).hitTestable().last,
  );
  await tapVisible(tester, tile);
}

/// الفوق متاع القائمة (البطاقة تتنحّى كي تخرج من الشاشة).
Future<void> _scrollUp(WidgetTester tester) async {
  await tester.drag(
    find.byType(ListView).hitTestable().last,
    const Offset(0, 3000),
  );
  await tester.pumpAndSettle();
}

Future<void> _next(WidgetTester tester, String label) =>
    tapVisible(tester, find.text(label));

/// قارئ يقعد يقرا حتى يتوقّف، باش نشوفو الشاشة والصوت خدّام.
class _SlowSpeaker extends FakeSpeaker {
  int stops = 0;

  @override
  Future<void> speakLines(List<String> lines, {List<int>? voices}) async {
    await super.speakLines(lines);
    await Future<void>.delayed(const Duration(seconds: 1));
  }

  @override
  Future<void> stop() async => stops++;
}

void main() {
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  testWidgets('«تعلّم»: البطاقة في A1 المفتوح، وما فماش في A0', (tester) async {
    await pumpApp(tester, {'placement.level': 'A1'});
    await tester.tap(
      find.descendant(
        of: find.byType(AppNavBar),
        matching: find.text(arL10n.navLearn),
      ),
    );
    await tester.pumpAndSettle();
    await scrollTo(tester, _key('conversation-A1'));
    expect(
      find.text('أكملت 0 من ${arL10n.countTopicsOblique(_a1.length)}'),
      findsOneWidget,
    );
    expect(find.text('مهمّة اليوم: ${_topic.title}'), findsOneWidget);
    expect(_key('conversation-A0'), findsNothing);
    await tapVisible(tester, _key('conversation-A1'));
    expect(_key('conversations-done'), findsOneWidget);
  });

  testWidgets('مواضيع كل مستوى تتفتح', (tester) async {
    await pumpApp(tester);
    for (final level in conversationLevels) {
      await _openList(tester, level: level);
      // عيّنة: الـ12 الأوائل، ومن بعد واحد من كل عشرة.
      for (final (i, t) in _topicsOf(level).indexed) {
        if (i >= 12 && i % 10 != 0) continue;
        await _openTopic(tester, t.id);
        expect(
          find.text(t.unit(level).dialogue.first.german),
          findsOneWidget,
          reason: '${t.id} $level',
        );
        await tester.tap(find.byType(BackButton));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
    }
  });

  testWidgets('الموضوع كامل: حوار، جمل، أسئلة، والإكمال يتحفظ', (tester) async {
    final recognizer = useFakeRecognizer(text: 'ich heiße Lina');
    final c = await pumpApp(tester);
    await _openList(tester);
    await _openTopic(tester);

    for (final line in _unit.dialogue) {
      expect(find.text(line.german), findsOneWidget);
      expect(find.text(line.translation), findsOneWidget);
    }
    await tapVisible(tester, _key('dialogue-translation'));
    expect(find.text(_unit.dialogue.first.translation), findsNothing);

    await _next(tester, arL10n.conversationToPhrases);
    for (final p in _unit.phrases) {
      expect(find.text(p.german), findsOneWidget);
      expect(find.text(p.translation), findsOneWidget);
    }
    await _next(tester, arL10n.conversationToQuestions);
    // الميكروفون ما يتطلبش قبل ما يضغط الطالب.
    expect(recognizer.initializations, 0);

    final last = _unit.questions.length - 1;
    for (final (i, q) in _unit.questions.indexed) {
      expect(find.text(q.german), findsOneWidget);
      expect(find.text(q.translation), findsOneWidget);
      if (i == 0) {
        await tapVisible(tester, _key('question-record'));
        expect(_key('question-listening'), findsOneWidget);
        await tapVisible(tester, _key('question-stop'));
        expect(find.text('ich heiße Lina'), findsOneWidget);
      }
      expect(c.isConversationDone(_topic, 'A1'), isFalse);
      await _next(tester, i == last ? arL10n.finish : arL10n.next);
    }
    expect(_key('conversation-finished'), findsOneWidget);
    expect(find.text('+20 XP'), findsOneWidget);
    expect(c.isConversationDone(_topic, 'A1'), isTrue);
    expect(c.isConversationDone(_topic, 'A2'), isFalse);
    expect(c.store.loadConversationsDone(), {
      'conv-introductions/a1': '2026-12-03',
    });

    await _next(tester, arL10n.conversationBack);
    await _scrollUp(tester);
    expect(
      find.text('أكملت 1 من ${arL10n.countTopicsOblique(_a1.length)}'),
      findsOneWidget,
    );
    await _scrollToKey(tester, 'daily-done');
    expect(find.text(arL10n.conversationDone), findsOneWidget);
  });

  Future<void> finishTopic(WidgetTester tester) async {
    await tapVisible(tester, _key('conversation-step-questions'));
    for (var i = 1; i < _unit.questions.length; i++) {
      await _next(tester, arL10n.next);
    }
    await _next(tester, arL10n.finish);
  }

  testWidgets('النهاية: «الموضوع التالي» يفتحو، و«رجوع» للقائمة', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    // الثاني مكتمل: الجاي هو الثالث.
    await c.completeConversation(ConversationCatalog.all[1], 'A1');
    await _openList(tester);
    await _openTopic(tester);
    await finishTopic(tester);
    final third = ConversationCatalog.all[2];
    expect(find.text(arL10n.conversationNext(third.title)), findsOneWidget);
    await tapVisible(tester, _key('conversation-next-topic'));
    expect(_key('conversation-finished'), findsNothing);
    expect(_key('conversation-dialogue'), findsOneWidget);
    expect(find.text(third.unit('A1').dialogue.first.german), findsOneWidget);
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(ConversationListScreen), findsOneWidget);
  });

  testWidgets('النهاية: آخر موضوع يرجع لأوّل واحد ناقص', (tester) async {
    await pumpApp(tester);
    await _openList(tester);
    await _openTopic(tester, _a1.last.id);
    await finishTopic(tester);
    expect(find.text(arL10n.conversationNext(_topic.title)), findsOneWidget);
  });

  testWidgets('النهاية: الكل مكتمل ومعاودة، بلا XP وبلا موضوع جاي', (
    tester,
  ) async {
    final c = await pumpApp(tester);
    for (final t in _a1) {
      await c.completeConversation(t, 'A1');
    }
    await _openList(tester);
    await _openTopic(tester);
    await finishTopic(tester);
    expect(_key('conversation-xp'), findsNothing);
    expect(_key('conversation-next-topic'), findsNothing);
    expect(find.text(arL10n.conversationAllDone), findsOneWidget);
    await _next(tester, arL10n.conversationBack);
    expect(find.byType(ConversationListScreen), findsOneWidget);
  });

  testWidgets('جواب السؤال يقعد كي يرجع ليه', (tester) async {
    useFakeRecognizer(text: 'guten Tag');
    await pumpApp(tester);
    await _openList(tester);
    await _openTopic(tester);
    await tapVisible(tester, _key('conversation-step-questions'));
    await tapVisible(tester, _key('question-record'));
    await tapVisible(tester, _key('question-stop'));
    await _next(tester, arL10n.next);
    expect(find.text('guten Tag'), findsNothing);
    await tapVisible(tester, _key('conversation-previous'));
    expect(find.text('guten Tag'), findsOneWidget);
  });

  testWidgets('بلا ميكروفون: السبب يظهر، والطالب يكمّل', (tester) async {
    useFakeRecognizer(status: SpeechStatus.noPermission);
    final c = await pumpApp(tester);
    await _openList(tester);
    await _openTopic(tester);
    await tapVisible(tester, _key('conversation-step-questions'));
    await tapVisible(tester, _key('question-record'));
    expect(_key('speech-problem'), findsOneWidget);
    expect(find.text(arL10n.conversationNoMic), findsOneWidget);
    for (var i = 1; i < _unit.questions.length; i++) {
      await _next(tester, arL10n.next);
    }
    await _next(tester, arL10n.finish);
    expect(c.isConversationDone(_topic, 'A1'), isTrue);
  });

  testWidgets('الجملة المفيدة: التدرّب على نطقها وحدها', (tester) async {
    useFakeRecognizer(text: _unit.phrases.first.german);
    await pumpApp(tester);
    await _openList(tester);
    await _openTopic(tester);
    await tapVisible(tester, _key('conversation-step-phrases'));
    await tapVisible(tester, _key('phrase-mic-0'));
    expect(find.text(arL10n.pronunciationSentenceOnly), findsOneWidget);
    await tapVisible(tester, _key('pronunciation-record'));
    await tapVisible(tester, _key('pronunciation-stop'));
    expect(find.textContaining('100%'), findsOneWidget);
    await tapVisible(tester, _key('pronunciation-next'));
    expect(_key('pronunciation-sheet'), findsNothing);
  });

  testWidgets('الحوار كامل بالصوت، ويوقف كي يضغط ولا يخرج', (tester) async {
    await pumpApp(tester);
    final speaker = _SlowSpeaker();
    SpeakButton.createSpeaker = () => speaker;
    addTearDown(() => SpeakButton.createSpeaker = TtsSpeaker.new);
    await _openList(tester);
    await _openTopic(tester);

    await tester.tap(_key('dialogue-play'));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(speaker.spoken, [
      for (final l in _unit.dialogue) [l.german],
    ]);

    // «توقّف» بعد الجملة الأولى: ما يقراش البقية.
    speaker.spoken.clear();
    await tester.tap(_key('dialogue-play'));
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text(arL10n.stop), findsOneWidget);
    await tester.tap(_key('dialogue-play'));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(speaker.spoken, hasLength(1));

    // جملة وحدة.
    speaker.spoken.clear();
    await tapVisible(tester, _key('dialogue-line-1'));
    await tester.pumpAndSettle(const Duration(seconds: 1));
    expect(speaker.spoken, [
      [_unit.dialogue[1].german],
    ]);

    // يخرج وسط الحوار: الصوت يوقف.
    speaker.spoken.clear();
    await _scrollUp(tester);
    await tester.tap(_key('dialogue-play'));
    await tester.pump(const Duration(milliseconds: 100));
    final stops = speaker.stops;
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    expect(speaker.stops, greaterThan(stops));
    expect(speaker.spoken, hasLength(1));
  });

  testWidgets('موضوع ما تترجمش: «قيد الترجمة» وما يتفتحش', (tester) async {
    final old = ProgressController.loadContent;
    ProgressController.loadContent = (_) async => ContentTranslations.empty;
    addTearDown(() => ProgressController.loadContent = old);
    final c = await pumpApp(tester);
    c.developerMode = true;
    addTearDown(() => c.developerMode = false);
    await c.setLanguage(AppLanguage.french);
    await tester.pumpAndSettle();
    await _openList(tester);
    await _openTopic(tester);
    expect(_key('conversation-dialogue'), findsNothing);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  for (final language in AppLanguage.values) {
    for (final (width, scale) in [(320.0, 1.0), (360.0, 1.3)]) {
      testWidgets('${language.name}: ما يتقصّ شي، عرض $width، خط ×$scale', (
        tester,
      ) async {
        useFakeRecognizer(status: SpeechStatus.noService);
        final l10n = lookupAppLocalizations(language.locale);
        final c = await pumpApp(tester);
        tester.view.physicalSize = Size(width * 3, 2400);
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        addTearDown(() => c.developerMode = false);
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();

        void check(String where) {
          final texts = tester.renderObjectList<RenderParagraph>(
            find.byType(RichText),
          );
          expect(
            texts
                .where((p) => p.hasSize && p.didExceedMaxLines)
                .map((p) => p.text.toPlainText()),
            isEmpty,
            reason: where,
          );
          if (language != AppLanguage.arabic) {
            expect(
              texts
                  .map((p) => p.text.toPlainText())
                  .where((t) => _arabic.hasMatch(t)),
              isEmpty,
              reason: where,
            );
          }
        }

        await _openList(tester, level: 'B2');
        check('القائمة');
        // أطول عنوان وأطول جمل: مقابلة العمل في B2.
        await _openTopic(tester, 'conv-job-interview');
        check('الحوار');
        await _next(tester, l10n.conversationToPhrases);
        check('الجمل');
        await _next(tester, l10n.conversationToQuestions);
        await tapVisible(tester, _key('question-record'));
        check('الأسئلة');
        final unit = _topic.unit('B2');
        for (var i = 1; i < unit.questions.length; i++) {
          await _next(tester, l10n.next);
        }
        await _next(tester, l10n.finish);
        check('النهاية');
      });
    }
  }

  test('نطق الجمل: النقاط والأرقام والترقيم ما ينقّصوش النسبة', () {
    for (final t in ConversationCatalog.all) {
      for (final u in t.units) {
        for (final p in u.phrases) {
          final said = p.german.replaceAll(RegExp(r'[….,!?–]'), ' ');
          expect(
            compareReading(p.german, said).percent,
            100,
            reason: '${t.id} ${u.levelCode}: ${p.german}',
          );
        }
      }
    }
  });

  test('الإكمال يعطي 20 XP مرّة وحدة لكل مستوى، في الحدّ اليومي', () async {
    final c = await makeController();
    await c.completeConversation(_topic, 'A1');
    expect(c.xpToday, 20);
    await c.completeConversation(_topic, 'A1');
    expect(c.xpToday, 20);
    await c.completeConversation(_topic, 'A2');
    expect(c.xpToday, 40);
    for (final t in _topicsOf('B1')) {
      await c.completeConversation(t, 'B1');
    }
    for (final t in _topicsOf('B2')) {
      await c.completeConversation(t, 'B2');
    }
    expect(c.xpToday, Xp.dailyCap);
  });

  test('XP المحادثة: نفس الموضوع على هاتفين يتحسب مرّة وحدة', () async {
    final c = await makeController();
    await c.completeConversation(_topic, 'A1');
    final core = c.store.exportPart(SyncPart.core);
    final merged = mergeProgress(
      SyncPart.core,
      base: null,
      local: core,
      remote: core,
    );
    await c.applySynced(SyncPart.core, merged);
    expect(c.xpToday, 20);
  });

  test('الإكمال نشاط في السلسلة، ويتزامن', () async {
    final c = await makeController();
    await c.completeConversation(_topic, 'A1');
    expect(c.streak, 1);

    final local = c.store.exportPart(SyncPart.core);
    expect(local['conversations'], {'conv-introductions/a1': '2026-12-03'});
    final merged = mergeProgress(
      SyncPart.core,
      base: null,
      local: local,
      remote: {
        'conversations': {
          'conv-introductions/a1': '2026-12-01',
          'conv-family/b1': '2026-12-02',
        },
      },
    );
    expect(merged['conversations'], {
      'conv-introductions/a1': '2026-12-01',
      'conv-family/b1': '2026-12-02',
    });
    await c.applySynced(SyncPart.core, merged);
    expect(c.isConversationDone(ConversationCatalog.all[1], 'B1'), isTrue);
    expect(c.conversationsDone('A1'), 1);
  });
}
