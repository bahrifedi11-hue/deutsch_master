// الاشتراك مشعول (متجر مزيّف): شنوّة مسكّر وشنوّة مجاني. A0 كامل مجاني،
// ومن A1 لـC1 والذكاء الاصطناعي بالاشتراك، وتحديد المستوى مجاني.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:deutsch_master/app_features.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/placement_bank.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/models/conversation.dart';
import 'package:deutsch_master/models/listening.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/models/placement.dart';
import 'package:deutsch_master/models/writing.dart';
import 'package:deutsch_master/screens/ai/ai_correction_screen.dart';
import 'package:deutsch_master/screens/ai/ai_partner_screen.dart';
import 'package:deutsch_master/screens/battle/battle_screen.dart';
import 'package:deutsch_master/screens/battle/battles_screen.dart';
import 'package:deutsch_master/screens/challenge/challenge_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/conversation/conversation_screen.dart';
import 'package:deutsch_master/screens/listening/listening_list_screen.dart';
import 'package:deutsch_master/screens/listening/listening_screen.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/lesson/lesson_screen.dart';
import 'package:deutsch_master/screens/lesson/quiz_screen.dart';
import 'package:deutsch_master/screens/lesson/study_screen.dart';
import 'package:deutsch_master/screens/motivation/mistakes_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/reading/reading_screen.dart';
import 'package:deutsch_master/screens/subscription/paywall_screen.dart';
import 'package:deutsch_master/screens/vocabulary/review_screen.dart';
import 'package:deutsch_master/screens/vocabulary/vocabulary_screen.dart';
import 'package:deutsch_master/screens/vocabulary/word_match_screen.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_screen.dart';
import 'package:deutsch_master/services/ai_backend.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/state/subscription_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/pronunciation_sheet.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'ai_test.dart' show FakeAi;
import 'helpers.dart';
import 'subscription_test.dart' show FakeStore;

typedef _Open = Future<void> Function(BuildContext context, LevelDefinition l);

/// كل باب يحلّ محتوى مستوى، والمستويات اللي فيهم المحتوى هذا.
final _doors = <String, (List<String>?, _Open)>{
  'درس': (null, (c, l) => LessonScreen.open(c, l.lessons.first)),
  'الدرس التالي': (
    null,
    (c, l) async => LessonScreen.replaceWith(c, l.lessons.last),
  ),
  'شرح القواعد': (
    null,
    (c, l) => StudyScreen.openStudy(c, l.lessons.first, LessonPart.grammar),
  ),
  'كلمات الدرس': (
    null,
    (c, l) => StudyScreen.openStudy(c, l.lessons.first, LessonPart.vocabulary),
  ),
  'دعم': (
    null,
    (c, l) => StudyScreen.openSupport(c, l.lessons.first, LessonPart.grammar),
  ),
  'اختبار الدرس': (
    null,
    (c, l) => QuizScreen.open(c, l.lessons.first, LessonPart.grammar),
  ),
  'امتحان شامل': (null, (c, l) => ExamScreen.open(c, l.levelExams.first)),
  'آخر امتحان شامل': (null, (c, l) => ExamScreen.open(c, l.levelExams.last)),
  'ربط الكلمات': (null, (c, l) => WordMatchScreen.open(c, l.lessons.first)),
  'قائمة الكلمات': (null, VocabularyScreen.open),
  'بطاقات المراجعة': (null, ReviewScreen.open),
  'قائمة النصوص': (null, ReadingListScreen.open),
  'نص': (null, (c, l) => ReadingScreen.open(c, l.readings.first)),
  'مواضيع المحادثة': (
    conversationLevels,
    (c, l) => ConversationListScreen.open(c, l.code),
  ),
  'محادثة': (
    conversationLevels,
    (c, l) => ConversationScreen.open(
      c,
      ProgressScope.of(c).conversationsFor(l.code).first,
      l.code,
    ),
  ),
  'تمارين الاستماع': (
    listeningLevels,
    (c, l) => ListeningListScreen.open(c, l.code),
  ),
  'تمرين استماع': (
    listeningLevels,
    (c, l) =>
        ListeningScreen.open(c, ProgressScope.of(c).listeningFor(l.code).first),
  ),
  'تمرين الاستماع التالي': (
    listeningLevels,
    (c, l) async => ListeningScreen.replaceWith(
      c,
      ProgressScope.of(c).listeningFor(l.code).last,
    ),
  ),
  'مهام الكتابة': (writingLevels, (c, l) => WritingListScreen.open(c, l.code)),
  'مهمّة كتابة': (
    writingLevels,
    (c, l) {
      final part = ProgressScope.of(c).writingParts(l.code).last;
      return WritingScreen.open(c, part, part.units.first);
    },
  ),
  'المهمّة التالية': (
    writingLevels,
    (c, l) async {
      final part = ProgressScope.of(c).writingParts(l.code).first;
      WritingScreen.replaceWith(c, part, part.units.last);
    },
  ),
  'تحدّي ضدّ الوقت': (
    challengeLevels,
    (c, l) => ChallengeScreen.open(c, l.code),
  ),
  'المعارك': (challengeLevels, (c, l) => BattlesScreen.open(c, l.code)),
  'معركة': (const ['A1'], (c, l) => BattleScreen.open(c, 'ABCDEFGH')),
};

const _user = AuthUser(uid: 'u1', email: 'a@example.com', emailVerified: true);

Finder _key(String k) => find.byKey(ValueKey(k));
final _paywall = find.byType(PaywallScreen);

void main() {
  Future<ProgressController> pump(
    WidgetTester tester,
    FakeStore store, {
    Map<String, Object> saved = const {},
    FakeAi? ai,
  }) => pumpApp(
    tester,
    saved,
    true,
    ai == null ? null : FakeAuth(user: _user),
    null,
    null,
    null,
    ai,
    store,
  );

  BuildContext home(WidgetTester tester) =>
      tester.element(find.byType(AppNavBar, skipOffstage: false));

  /// يحلّ الباب من شاشة فوق الرئيسية (`replaceWith` يعوّضها)، ويرجع.
  Future<void> through(
    WidgetTester tester,
    Future<void> Function(BuildContext context) open,
    void Function() check,
  ) async {
    final nav = Navigator.of(home(tester));
    nav
        .push(
          MaterialPageRoute<void>(
            builder: (_) => const Scaffold(key: ValueKey('from')),
          ),
        )
        .ignore();
    await tester.pumpAndSettle();
    open(tester.element(_key('from'))).ignore();
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    check();
    expect(tester.takeException(), isNull);
    nav.popUntil((r) => r.isFirst);
    await tester.pumpAndSettle();
  }

  setUp(() => ExamScreen.createSpeaker = FakeSpeaker.new);
  tearDown(() => ExamScreen.createSpeaker = TtsSpeaker.new);

  test('المفتاح مطفي، وA0 برك مجاني', () {
    expect(AppFeatures.subscription, isFalse);
    expect(SubscriptionScope.freeLevels, {'A0'});
  });

  test('كل محتوى يحمل رمز مستواه: القفل يقرا منو', () {
    for (final level in Course.levels) {
      for (final code in [
        for (final l in level.lessons) l.levelCode,
        for (final e in level.levelExams) e.levelCode,
        for (final r in level.readings) r.levelCode,
      ]) {
        expect(code, level.code);
      }
    }
    // المحادثة والتحدّي والمعارك ما فيهمش A0.
    expect(conversationLevels, isNot(contains('A0')));
    expect(challengeLevels, isNot(contains('A0')));
    expect(writingLevels, isNot(contains('A0')));
    expect(listeningLevels, isNot(contains('A0')));
    expect(ExamCatalog.all.map((e) => e.levelCode), isNot(contains('A0')));
  });

  test('كل باب في الكود يسأل على الاشتراك (حتى شاشة جديدة)', () {
    final door = RegExp(
      r'static (?:Future<void>|void) (?:open\w*|replaceWith)\(([^)]*)\)',
    );
    final content = RegExp(
      r'\b(Lesson|Exam|LevelDefinition|ReadingPassage|ConversationTopic|'
      r'WritingPart|WritingUnit|ListeningUnit) \w+'
      r'|String (levelCode|level|battleId)\b',
    );
    var found = 0;
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final source = f.readAsStringSync();
      for (final m in door.allMatches(source)) {
        if (!content.hasMatch(m[1]!)) continue;
        found++;
        final body = source.substring(m.end, min(m.end + 220, source.length));
        expect(
          body.contains('ensurePlus(') || source.contains('AiGate('),
          isTrue,
          reason: '${f.path}: ${m[0]}',
        );
      }
    }
    expect(found, greaterThanOrEqualTo(18));
  });

  for (final level in Course.levels.skip(1)) {
    testWidgets('${level.code} بلا اشتراك: كل باب يحلّ شاشة الاشتراك', (
      tester,
    ) async {
      final progress = await pump(tester, FakeStore());
      final l = progress.levelDefinitions.firstWhere(
        (l) => l.code == level.code,
      );
      for (final MapEntry(key: name, value: (levels, open)) in _doors.entries) {
        if (!(levels ?? [l.code]).contains(l.code)) continue;
        await through(
          tester,
          (c) => open(c, l),
          () => expect(_paywall, findsOneWidget, reason: '${l.code}: $name'),
        );
      }
      for (final exam in ExamCatalog.all.where((e) => e.levelCode == l.code)) {
        await through(
          tester,
          (c) => ExamScreen.open(c, exam),
          () => expect(_paywall, findsOneWidget, reason: exam.id),
        );
      }
    });
  }

  testWidgets('بالاشتراك: نفس الأبواب تتحلّ', (tester) async {
    final progress = await pump(tester, FakeStore()..owned = true);
    final a1 = progress.levelDefinitions[1];
    for (final MapEntry(key: name, value: (_, open)) in _doors.entries) {
      await through(tester, (c) => open(c, a1), () {
        expect(_paywall, findsNothing, reason: name);
        expect(_key('from'), findsNothing, reason: name);
      });
    }
  });

  testWidgets('A0 كامل مجاني بلا اشتراك', (tester) async {
    final progress = await pump(tester, FakeStore());
    final a0 = progress.levelDefinitions.first;
    expect(
      (a0.lessons.length, a0.levelExams.length, a0.readings.length),
      (10, 10, 10),
    );
    void open(String name) {
      expect(_paywall, findsNothing, reason: name);
      expect(_key('from'), findsNothing, reason: name);
    }

    for (final l in a0.lessons) {
      await through(tester, (c) => LessonScreen.open(c, l), () => open(l.id));
    }
    for (final e in a0.levelExams) {
      await through(tester, (c) => ExamScreen.open(c, e), () => open(e.id));
    }
    for (final r in a0.readings) {
      await through(tester, (c) => ReadingScreen.open(c, r), () => open(r.id));
    }
    for (final MapEntry(key: name, value: (levels, door)) in _doors.entries) {
      if (levels != null) continue;
      await through(tester, (c) => door(c, a0), () => open(name));
    }
  });

  testWidgets('الذكاء الاصطناعي بالاشتراك برك، حتى في A0', (tester) async {
    final shipped = AppFeatures.aiFeatures;
    AppFeatures.aiFeatures = AiFeature.values.toSet();
    addTearDown(() => AppFeatures.aiFeatures = shipped);
    useFakeRecognizer().status = SpeechStatus.noService;
    final backend = FakeAi();
    final store = FakeStore();
    // وافق قبل: الموافقة وحدها ما تكفيش.
    final progress = await pump(
      tester,
      store,
      ai: backend,
      saved: {
        'ai.consent': jsonEncode({
          'uid': _user.uid,
          'features': [for (final f in AiFeature.values) f.name],
        }),
      },
    );
    expect(progress.currentLevel.code, 'A0');

    // من بطاقة A0 في «تعلّم».
    await tester.tap(find.byIcon(Icons.menu_book_outlined).last);
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('ai-correction'));
    expect(find.byType(AiCorrectionScreen), findsOneWidget);
    expect(_key('plus-needed-ai'), findsOneWidget);
    expect(_key('ai-sentence'), findsNothing);
    await tapVisible(tester, find.text(arL10n.plusSee));
    expect(_paywall, findsOneWidget);
    Navigator.of(home(tester)).popUntil((r) => r.isFirst);
    await tester.pumpAndSettle();

    await through(tester, (c) => AiPartnerScreen.open(c, 'A1'), () {
      expect(_key('plus-needed-ai'), findsOneWidget);
      expect(_key('ai-message'), findsNothing);
    });
    // النطق على الإنترنت في كلمة من A0.
    await through(
      tester,
      (c) => PronunciationSheet.showSentence(c, 'Guten Tag!'),
      () {
        expect(_key('plus-needed-ai'), findsOneWidget);
        expect(_key('ai-record'), findsNothing);
      },
    );
    expect(backend.calls, isEmpty);

    store.push(true);
    await tester.pumpAndSettle();
    await through(tester, AiCorrectionScreen.open, () {
      expect(_key('plus-needed-ai'), findsNothing);
      expect(_key('ai-sentence'), findsOneWidget);
    });
  });

  group('تحديد المستوى مجاني', () {
    setUp(() => PlacementScreen.createRandom = () => Random(5));
    tearDown(() => PlacementScreen.createRandom = Random.new);

    /// يجاوب على الـ40 سؤال من الرئيسية، صحيح ولا غالط الكل.
    Future<ProgressController> take(
      WidgetTester tester,
      FakeStore store, {
      required bool correct,
    }) async {
      final progress = await pump(tester, store, saved: undecidedPlacement);
      // نفس الجلسة بنفس الـRandom: نعرفو الجواب.
      final levels = progress.levelDefinitions;
      final session = PlacementSession(
        levelCodes: [for (final l in placementLevels(levels)) l.code],
        bank: placementBank(arL10n, levels),
        random: Random(5),
      );
      await tapVisible(tester, _key('placement-offer-start'));
      await tapVisible(tester, _key('placement-start'));
      expect(_paywall, findsNothing);
      while (!session.isFinished) {
        final item = session.current!;
        final chosen = correct
            ? item.answer
            : (item.answer + 1) % item.options.length;
        await tapVisible(tester, _key('placement-o$chosen'));
        await tapVisible(tester, _key('placement-next'));
        session.answer(chosen);
        expect(_paywall, findsNothing);
      }
      expect(_key('placement-level'), findsOneWidget);
      await tapVisible(tester, _key('placement-done'));
      return progress;
    }

    testWidgets('نتيجة فوق A0: شاشة الاشتراك', (tester) async {
      final progress = await take(tester, FakeStore(), correct: true);
      expect(progress.placementResult!.levelCode, isNot('A0'));
      expect(_paywall, findsOneWidget);
      expect(find.byType(PlacementScreen), findsNothing);
      // يرجع للرئيسية، وA0 مازال مفتوح.
      Navigator.of(home(tester)).pop();
      await tester.pumpAndSettle();
      await through(
        tester,
        (c) => LessonScreen.open(c, progress.levelDefinitions[0].lessons[0]),
        () => expect(find.byType(LessonScreen), findsOneWidget),
      );
    });

    testWidgets('نتيجة A0: ما تظهرش', (tester) async {
      final progress = await take(tester, FakeStore(), correct: false);
      expect(progress.placementResult!.levelCode, 'A0');
      expect(_paywall, findsNothing);
    });

    testWidgets('نتيجة فوق A0 بالاشتراك: ما تظهرش', (tester) async {
      await take(tester, FakeStore()..owned = true, correct: true);
      expect(_paywall, findsNothing);
      expect(find.byType(PlacementScreen), findsNothing);
    });
  });

  testWidgets('دفتر الأخطاء: تمارين A0 برك، والباقي يستنّى محفوظ', (
    tester,
  ) async {
    Mistake mistake(int level) {
      final lesson = Course.levels[level].lessons.first;
      return Mistake(
        key: '${lesson.id}/exercises/0',
        lessonId: lesson.id,
        grammar: true,
        exercise: lesson.exercises.first,
        addedOn: Day.of(testNow),
      );
    }

    final a0 = mistake(0), a1 = mistake(1);
    final store = FakeStore();
    final progress = await pump(
      tester,
      store,
      saved: {
        'mistakes': jsonEncode({
          for (final m in [a0, a1]) m.key: m.toJson(),
        }),
      },
    );
    expect(progress.mistakes, hasLength(2));
    MistakesScreen.open(home(tester)).ignore();
    await tester.pumpAndSettle();
    expect(_key('mistakes-lesson-${a0.lessonId}'), findsOneWidget);
    expect(_key('mistakes-lesson-${a1.lessonId}'), findsNothing);
    expect(_key('mistakes-closed'), findsOneWidget);
    expect(find.text(arL10n.mistakesPractice(1)), findsOneWidget);
    store.push(true);
    await tester.pumpAndSettle();
    expect(_key('mistakes-lesson-${a1.lessonId}'), findsOneWidget);
    expect(_key('mistakes-closed'), findsNothing);
    expect(find.text(arL10n.mistakesPractice(2)), findsOneWidget);
  });

  testWidgets('المفتاح مطفي (بلا متجر): كل الأبواب مفتوحة', (tester) async {
    final progress = await pumpApp(tester);
    for (final level in progress.levelDefinitions.skip(1)) {
      for (final MapEntry(key: name, value: (levels, open)) in _doors.entries) {
        if (!(levels ?? [level.code]).contains(level.code)) continue;
        await through(
          tester,
          (c) => open(c, level),
          () => expect(_paywall, findsNothing, reason: '${level.code}: $name'),
        );
      }
    }
  });
}
