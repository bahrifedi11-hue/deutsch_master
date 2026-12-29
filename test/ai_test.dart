// ميزات الذكاء الاصطناعي بخادم مزيّف: مطفية = ما يظهر شي، والحساب
// والموافقة قبل أيّ طلب، والحدود، والشاشات بالثلاث لغات.
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/conversation.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/writing.dart';
import 'package:deutsch_master/screens/ai/ai_correction_screen.dart';
import 'package:deutsch_master/screens/ai/ai_partner_screen.dart';
import 'package:deutsch_master/screens/ai/ai_tiles.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/services/ai_backend.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/functions_ai.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/services/voice_recorder.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/ai_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/pronunciation_sheet.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';
import 'support/writing_tasks.dart';

const _user = AuthUser(uid: 'u1', email: 'a@example.com', emailVerified: true);

class FakeAi implements AiBackend {
  AiProblem? failWith;
  final calls = <String>[];
  List<AiTurn> lastHistory = const [];
  int remaining = 9;

  void _call(String name) {
    calls.add(name);
    if (failWith case final p?) throw AiFailure(p);
  }

  @override
  Future<AiCorrection> correctSentence(
    String sentence, {
    required String language,
  }) async {
    _call('correct:$language:$sentence');
    if (!sentence.contains('gehen')) {
      return AiCorrection(
        correct: true,
        corrected: sentence,
        errors: const [],
        remaining: --remaining,
      );
    }
    return AiCorrection(
      correct: false,
      corrected: sentence.replaceFirst('gehen', 'gehe'),
      errors: [
        AiError(
          wrong: 'gehen',
          right: 'gehe',
          explanation: 'ich → -e',
          start: sentence.indexOf('gehen'),
        ),
      ],
      remaining: --remaining,
    );
  }

  @override
  Future<AiAssessment> assessWriting({
    required String unitId,
    required String text,
    required String language,
  }) async {
    _call('assess:$unitId:$language:$text');
    return AiAssessment(
      criteria: {
        for (final c in WritingCriterion.values)
          c: (c == WritingCriterion.grammar ? 'C' : 'A', 'Gut: ${c.name}'),
      },
      points: 31.5,
      maxPoints: 40,
      errors: [
        AiError(
          wrong: 'gehen',
          right: 'gehe',
          explanation: 'ich → -e',
          start: text.indexOf('gehen'),
        ),
      ],
      corrected: text.replaceFirst('gehen', 'gehe'),
      remaining: --remaining,
    );
  }

  @override
  Future<AiHeard> checkPronunciation(Uint8List wav) async {
    _call('heard:${wav.length}');
    return AiHeard(text: 'Guten Tag', remaining: --remaining);
  }

  @override
  Future<AiReply> conversationTurn({
    required String topicId,
    required String level,
    required String message,
    required List<AiTurn> history,
    required String language,
    required bool adult,
  }) async {
    lastHistory = history;
    _call('say:$topicId:$level:$adult:$message');
    return AiReply(
      turn: const AiTurn.partner(
        'Guten Tag! Wie geht es dir?',
        correction: 'x',
      ),
      remaining: --remaining,
    );
  }

  @override
  Future<void> report(AiFeature feature, String text) async =>
      _call('report:${feature.name}:$text');
}

class _FakeRecorder implements VoiceRecorder {
  @override
  Future<bool> start() async => true;
  @override
  Future<Uint8List?> stop() async => wavOf(Uint8List(32000));
  @override
  Future<void> dispose() async {}
}

final _arabic = RegExp(r'[\u0600-\u06FF]');

void _check(WidgetTester tester, AppLanguage language, String where) {
  expect(tester.takeException(), isNull, reason: where);
  final paragraphs = tester
      .renderObjectList<RenderParagraph>(find.byType(RichText))
      .where((p) => p.hasSize);
  expect(
    paragraphs
        .where((p) => p.didExceedMaxLines)
        .map((p) => p.text.toPlainText()),
    isEmpty,
    reason: where,
  );
  if (language == AppLanguage.arabic) return;
  expect(
    paragraphs.map((p) => p.text.toPlainText()).where(_arabic.hasMatch),
    isEmpty,
    reason: where,
  );
}

void main() {
  /// «تعلّم»، حتى بطاقة المحادثة (بطاقات الذكاء الاصطناعي بعدها).
  Future<void> openLearn(WidgetTester tester) async {
    await tester.tap(find.byIcon(Icons.menu_book_outlined).last);
    await tester.pumpAndSettle();
    final card = find.byKey(const ValueKey('conversation-A1'));
    await tester.scrollUntilVisible(
      card,
      200,
      scrollable: find.byType(Scrollable).hitTestable().first,
    );
    await tester.pumpAndSettle();
    expect(card, findsOneWidget);
  }

  // الشاشات الكل تتجرّب؛ النسخة اللي تتنشر تبدا بالتصحيح وحدو (تحت).
  final shipped = AppFeatures.aiFeatures;
  setUp(() => AppFeatures.aiFeatures = AiFeature.values.toSet());
  tearDown(() => AppFeatures.aiFeatures = shipped);

  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  test('المفتاح مطفي في النسخة اللي تتنشر', () {
    expect(AppFeatures.ai, isFalse);
    expect(shipped, {AiFeature.sentence, AiFeature.writing});
  });

  testWidgets('نبداو بالتصحيح وحدو: لا شريك ولا نطق', (tester) async {
    AppFeatures.aiFeatures = shipped;
    useFakeRecognizer().status = SpeechStatus.noService;
    final backend = FakeAi();
    await pumpApp(
      tester,
      {
        'placement.level': 'A1',
        'ai.consent': jsonEncode({
          'uid': 'u1',
          'features': ['sentence', 'conversation'],
        }),
      },
      true,
      FakeAuth(user: _user),
      null,
      null,
      null,
      backend,
    );
    await openLearn(tester);
    expect(find.byKey(const ValueKey('ai-correction')), findsOneWidget);
    expect(find.byKey(const ValueKey('ai-partner')), findsNothing);
    final context = tester.element(find.byType(AppNavBar));
    final ai = AccountScope.maybeOf(context)!.ai!;
    await expectLater(
      ai.say(
        topicId: 'conv-family',
        level: 'A1',
        message: 'Hallo',
        turns: const [],
        language: 'ar',
      ),
      throwsA(
        isA<AiFailure>().having((e) => e.problem, 'problem', AiProblem.off),
      ),
    );
    expect(backend.calls, isEmpty);
    PronunciationSheet.showSentence(context, 'Hallo').ignore();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ai-agree')), findsNothing);
    expect(find.byKey(const ValueKey('ai-pronunciation')), findsNothing);
  });

  test('مواقف الخادم هي مواضيع المحادثة', () {
    final source = File('functions/src/scenarios.ts').readAsStringSync();
    final ids = RegExp(r'"(conv-[a-z0-9-]+)":')
        .allMatches(source)
        .map((m) => m[1]);
    expect(ids.toSet(), {for (final t in ConversationCatalog.all) t.id});
    for (final l in conversationLevels) {
      expect(source, contains('"$l"'));
    }
  });

  test('الحدود في التطبيق هي حدود الخادم', () {
    final source = File('functions/src/validate.ts').readAsStringSync();
    expect(source, contains('maxText = ${AiBackend.maxText};'));
    expect(source, contains('maxHistory = ${AiBackend.maxHistory};'));
    expect(source, contains('maxWriting = $writingMaxText;'));
    expect(
      source.replaceAll('_', ''),
      contains('maxAudioMs = ${AiBackend.maxRecording.inMilliseconds};'),
    );
  });

  test('WAV: رأس صحيح وعدد زوجي', () {
    final wav = wavOf(Uint8List(3201));
    final d = ByteData.sublistView(wav);
    expect(latin1.decode(wav.sublist(0, 16)), startsWith('RIFF'));
    expect(latin1.decode(wav.sublist(8, 16)), 'WAVEfmt ');
    expect(wav.length, 44 + 3200);
    expect(d.getUint32(40, Endian.little), 3200);
    expect(d.getUint32(24, Endian.little), 16000);
    // 15 ثانية كاملة تدخل في حدّ الخادم (500 KB).
    expect(44 + AiBackend.maxRecording.inSeconds * 32000, lessThan(500000));
  });

  test('مهام الكتابة في الخادم هي مهام التطبيق', () {
    expect(
      File('functions/src/writing_tasks.ts')
          .readAsStringSync()
          .replaceAll('\r\n', '\n'),
      writingTasksSource(),
      reason: 'flutter test tool/writing_tasks_test.dart',
    );
  });

  test('تقييم الكتابة: ناقص ما يتعرضش', () {
    Map<String, Object?> json() => {
      'criteria': {
        for (final c in WritingCriterion.values)
          c.name: {'grade': 'B', 'comment': 'x'},
      },
      'points': 30,
      'maxPoints': 40,
      'corrected': 'a',
      'remaining': 2,
    };
    final a = assessmentFromJson(json());
    expect(a.points, 30);
    expect(a.criteria[WritingCriterion.grammar], ('B', 'x'));
    expect(a.errors, isEmpty);
    for (final broken in [
      json()..remove('points'),
      json()..['maxPoints'] = 0,
      json()..['criteria'] = {'task': 'A'},
    ]) {
      expect(() => assessmentFromJson(broken), throwsA(isA<AiFailure>()));
    }
  });

  test('أسباب الرفض من الخادم', () {
    expect(
      aiProblemOf('resource-exhausted', {'reason': 'daily'}),
      AiProblem.daily,
    );
    expect(
      aiProblemOf('permission-denied', {'reason': 'email'}),
      AiProblem.account,
    );
    expect(aiProblemOf('unavailable', {'reason': 'off'}), AiProblem.off);
    expect(aiProblemOf('unavailable', null), AiProblem.offline);
    expect(aiProblemOf('internal', 'x'), AiProblem.unknown);
    final c = correctionFromJson({
      'correct': false,
      'corrected': 'a',
      'remaining': 3.0,
      'errors': [
        {'wrong': 'b', 'right': 'a', 'explanation': 'e', 'start': 0},
        5,
      ],
    });
    expect((c.errors.length, c.remaining), (1, 3));
  });

  test('الموافقة: لكل ميزة ولكل حساب، وبلاها ما يخرج شي', () async {
    SharedPreferences.setMockInitialValues({});
    final backend = FakeAi();
    final ai = AiController(backend: backend, user: _user);
    await pumpEventQueue();
    await expectLater(ai.correct('Hallo', 'ar'), throwsA(isA<AiFailure>()));
    expect(backend.calls, isEmpty);
    await ai.setConsent(AiFeature.sentence, true);
    await ai.correct('Hallo', 'ar');
    expect(ai.remaining(AiFeature.sentence), 8);
    expect(ai.hasConsent(AiFeature.conversation), isFalse);

    // تتحفظ لنفس الحساب، وحساب آخر يتسأل من جديد.
    final again = AiController(backend: backend, user: _user);
    await pumpEventQueue();
    expect(again.consents, [AiFeature.sentence]);
    again.userChanged(
      const AuthUser(uid: 'u2', email: 'b@example.com', emailVerified: true),
    );
    expect(again.consents, isEmpty);

    // بريد ما تأكّدش.
    ai.userChanged(const AuthUser(uid: 'u1', email: 'a@example.com'));
    await expectLater(ai.correct('Hallo', 'ar'), throwsA(isA<AiFailure>()));
    ai.userChanged(_user);
    await ai.setConsent(AiFeature.sentence, false);
    await expectLater(ai.correct('Hallo', 'ar'), throwsA(isA<AiFailure>()));
    expect(backend.calls, hasLength(1));
  });

  testWidgets('مطفي: ما يظهر شي في «تعلّم» ولا «حسابي»', (tester) async {
    await pumpApp(
      tester,
      {'placement.level': 'A1'},
      true,
      FakeAuth(user: _user),
    );
    await openLearn(tester);
    expect(find.byKey(const ValueKey('ai-correction')), findsNothing);
    expect(find.byKey(const ValueKey('ai-partner')), findsNothing);
    final context = tester.element(find.byType(AppNavBar));
    PronunciationSheet.showSentence(context, 'Hallo').ignore();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ai-pronunciation')), findsNothing);
    expect(find.byKey(const ValueKey('ai-account')), findsNothing);
  });

  testWidgets('مشعول: بطاقتين في «تعلّم»', (tester) async {
    await pumpApp(
      tester,
      {'placement.level': 'A1'},
      true,
      FakeAuth(user: _user),
      null,
      null,
      null,
      FakeAi(),
    );
    await openLearn(tester);
    expect(find.byKey(const ValueKey('ai-correction')), findsOneWidget);
    await tapVisible(tester, find.byKey(const ValueKey('ai-partner')));
    expect(find.byType(AiPartnerScreen), findsOneWidget);
  });

  for (final language in AppLanguage.values) {
    testWidgets('${language.name}: الشاشات من الموافقة للجواب', (tester) async {
      final backend = FakeAi();
      final c = await pumpApp(
        tester,
        {'placement.level': 'B1'},
        true,
        FakeAuth(user: _user),
        null,
        null,
        null,
        backend,
      );
      tester.view.physicalSize = const Size(320 * 3, 640 * 3);
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      c.developerMode = true;
      addTearDown(() => c.developerMode = false);
      await tester.runAsync(() => c.setLanguage(language));
      await tester.pumpAndSettle();
      final l10n = lookupAppLocalizations(language.locale);
      final nav = Navigator.of(tester.element(find.byType(AppNavBar)));
      void check(String where) => _check(tester, language, where);

      // التصحيح.
      AiCorrectionScreen.open(nav.context).ignore();
      await tester.pumpAndSettle();
      check('consent');
      expect(find.byKey(const ValueKey('ai-sentence')), findsNothing);
      await tapVisible(tester, find.byKey(const ValueKey('ai-agree')));
      await tester.enterText(
        find.byKey(const ValueKey('ai-sentence')),
        'Ich gehen nach Hause.',
      );
      await tester.pumpAndSettle();
      await tapVisible(tester, find.byKey(const ValueKey('ai-correct')));
      check('corrected');
      expect(backend.calls, ['correct:${language.code}:Ich gehen nach Hause.']);
      await tester.dragUntilVisible(
        find.text(l10n.aiReport),
        find.byType(ListView).last,
        const Offset(0, -150),
      );
      check('corrected end');
      await tapVisible(tester, find.text(l10n.aiReport));
      check('report');
      await tapVisible(tester, find.byKey(const ValueKey('ai-report-send')));
      expect(backend.calls.last, startsWith('report:sentence:Ich gehe nach'));
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      for (final p in AiProblem.values) {
        expect(l10n.aiProblem(p), isNotEmpty);
      }
      nav.pop();
      await tester.pumpAndSettle();

      // الكتابة: الموافقة وحدها، ومن بعد التقييم في آخر المهمّة.
      final part = c.writingParts('B1').first;
      final unit = part.units.first;
      final text = 'Hallo Lena, ich gehen. ${'Wort ' * 60}'.trim();
      WritingScreen.open(nav.context, part, unit).ignore();
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('writing-step-write')));
      await tester.pumpAndSettle();
      final field = find.byKey(const ValueKey('writing-text'));
      await tester.ensureVisible(field);
      await tester.enterText(field, text);
      await tester.pump();
      await tester.tap(find.byKey(const ValueKey('writing-finish')));
      await tester.pumpAndSettle();
      Future<void> show(Finder f) async {
        await tester.ensureVisible(f);
        await tester.pumpAndSettle();
      }

      expect(find.byKey(const ValueKey('writing-assess')), findsNothing);
      await show(find.byKey(const ValueKey('ai-agree')));
      check('writing consent');
      await tapVisible(tester, find.byKey(const ValueKey('ai-agree')));
      expect(backend.calls.last, isNot(startsWith('assess')));
      backend.failWith = AiProblem.offline;
      final assess = find.byKey(const ValueKey('writing-assess'));
      await show(assess);
      await tapVisible(tester, assess);
      expect(find.byKey(const ValueKey('ai-problem-offline')), findsOneWidget);
      backend.failWith = null;
      await tapVisible(tester, assess);
      expect(backend.calls.last, 'assess:${unit.id}:${language.code}:$text');
      await show(find.byKey(const ValueKey('writing-points')));
      expect(find.text(l10n.writingEstimate('31.5', '40')), findsOneWidget);
      check('writing points');
      await show(find.byKey(const ValueKey('writing-corrected')));
      check('writing corrected');
      await show(find.text(l10n.aiReport));
      check('writing end');
      // هبّط وطلّع: النتيجة تقعد.
      await show(find.byKey(const ValueKey('writing-back-to-list')));
      expect(find.byKey(const ValueKey('writing-points')), findsOneWidget);
      await tapVisible(tester, find.text(l10n.aiReport));
      await tapVisible(tester, find.byKey(const ValueKey('ai-report-send')));
      expect(backend.calls.last, startsWith('report:writing:A: Gut: task'));
      expect(backend.calls.last, isNot(contains('Wort')));
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();
      nav.pop();
      await tester.pumpAndSettle();
      // الـXP متاع الكتابة نفسها، موش متاع التصحيح.
      expect(c.xpToday, Xp.writing);

      // الشريك: العمر إجباري.
      AiPartnerScreen.open(nav.context, 'B1').ignore();
      await tester.pumpAndSettle();
      check('partner consent');
      final agree = find.byKey(const ValueKey('ai-agree'));
      await tester.ensureVisible(agree);
      expect(tester.widget<FilledButton>(agree).onPressed, isNull);
      await tapVisible(tester, find.byKey(const ValueKey('ai-adult')));
      await tapVisible(tester, agree);
      check('topics');
      await tapVisible(tester, find.byIcon(Icons.chevron_right).first);
      for (var i = 0; i < 6; i++) {
        await tester.enterText(
          find.byKey(const ValueKey('ai-message')),
          'Hallo $i',
        );
        await tester.tap(find.byKey(const ValueKey('ai-send')));
        await tester.pumpAndSettle();
        check('chat $i');
      }
      expect(backend.lastHistory, hasLength(10));
      expect(backend.lastHistory.first.text, 'Hallo 0');
      expect(backend.calls.last, contains(':B1:true:Hallo 5'));

      // الحدّ: الرسالة تقعد في الخانة.
      backend.failWith = AiProblem.daily;
      await tester.enterText(
        find.byKey(const ValueKey('ai-message')),
        'Noch etwas',
      );
      await tester.tap(find.byKey(const ValueKey('ai-send')));
      await tester.pumpAndSettle();
      check('limit');
      expect(find.byKey(const ValueKey('ai-problem-daily')), findsOneWidget);
      expect(find.text('Noch etwas'), findsOneWidget);
      nav.pop();
      await tester.pumpAndSettle();
      expect(c.xpToday, Xp.writing);
    });
  }

  testWidgets('النطق: كي تعرّف الهاتف ما يخدمش برك', (tester) async {
    final backend = FakeAi();
    createVoiceRecorder = (_) => _FakeRecorder();
    addTearDown(() => createVoiceRecorder = MicRecorder.new);
    final recognizer = useFakeRecognizer();
    await pumpApp(
      tester,
      const {},
      true,
      FakeAuth(user: _user),
      null,
      null,
      null,
      backend,
    );
    final context = tester.element(find.byType(AppNavBar));
    PronunciationSheet.showSentence(context, 'Guten Tag!').ignore();
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ai-agree')), findsNothing);
    Navigator.of(context).pop();
    await tester.pumpAndSettle();

    recognizer.status = SpeechStatus.noService;
    PronunciationSheet.showSentence(context, 'Guten Tag!').ignore();
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const ValueKey('ai-agree')));
    await tapVisible(tester, find.byKey(const ValueKey('ai-record')));
    await tapVisible(tester, find.byKey(const ValueKey('ai-record')));
    expect(backend.calls, ['heard:32044']);
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
  });

  testWidgets('«حسابي»: إيقاف الموافقة', (tester) async {
    final backend = FakeAi();
    await pumpApp(
      tester,
      {
        'ai.consent': jsonEncode({
          'uid': 'u1',
          'features': ['sentence'],
        }),
      },
      true,
      FakeAuth(user: _user),
      null,
      null,
      null,
      backend,
    );
    await tester.tap(find.byIcon(Icons.person_outline).last);
    await tester.pumpAndSettle();
    await scrollTo(tester, find.byType(AiConsentTile));
    final toggle = find.byKey(const ValueKey('ai-consent-switch-sentence'));
    await tapVisible(tester, toggle);
    expect(toggle, findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString('ai.consent')!), {
      'uid': 'u1',
      'features': <Object?>[],
    });
  });
}
