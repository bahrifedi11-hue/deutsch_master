import 'dart:async';
import 'dart:io';

import 'package:deutsch_master/app.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/battle.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/leaderboard.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/lesson/exercise_view.dart';
import 'package:deutsch_master/services/ai_backend.dart';
import 'package:deutsch_master/services/android_speech.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/battle_backend.dart';
import 'package:deutsch_master/services/leaderboard_backend.dart';
import 'package:deutsch_master/services/progress_backend.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/services/subscription_service.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/state/subscription_controller.dart';
import 'package:deutsch_master/widgets/speak_button.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ساعة ثابتة للتستات: الخميس 3 ديسمبر 2026، منتصف النهار.
DateTime testNow = DateTime(2026, 12, 3, 12);

DateTime testClock() => testNow;

/// حسابات وهمية في الذاكرة. [failWith] يخلّي العملية الجاية تفشل.
class FakeAuth implements AuthService {
  FakeAuth({this._user});

  final _controller = StreamController<AuthUser?>.broadcast();
  final passwords = <String, String>{};
  final calls = <String>[];
  AuthUser? _user;
  AuthProblem? failWith;

  /// الحساب اللي يدخل بـ [signIn] (كان uid معيّن يلزم).
  AuthUser? nextUser;

  /// البريد تأكّد في الخادم؛ يبان بعد [reload].
  bool verifiedOnServer = false;

  @override
  AuthUser? get currentUser => _user;

  @override
  Stream<AuthUser?> get changes => _controller.stream;

  void _set(AuthUser? user) => _controller.add(_user = user);

  void _call(String name) {
    calls.add(name);
    final problem = failWith;
    failWith = null;
    if (problem != null) throw AuthFailure(problem);
  }

  @override
  Future<void> signIn(String email, String password) async {
    _call('signIn');
    if (passwords[email] != password) {
      throw const AuthFailure(AuthProblem.wrongCredentials);
    }
    _set(nextUser ?? AuthUser(uid: email, email: email));
  }

  @override
  Future<void> register(String email, String password) async {
    _call('register');
    if (passwords.containsKey(email)) {
      throw const AuthFailure(AuthProblem.emailInUse);
    }
    passwords[email] = password;
    _set(AuthUser(uid: email, email: email));
  }

  @override
  Future<void> signInWithGoogle() async {
    _call('google');
    _set(
      const AuthUser(
        uid: 'g',
        email: 'lina@example.com',
        emailVerified: true,
        usesPassword: false,
      ),
    );
  }

  @override
  Future<void> sendVerification(String language) async =>
      _call('verify:$language');

  @override
  Future<void> sendPasswordReset(String email, String language) async =>
      _call('reset:$email:$language');

  @override
  Future<void> reload() async {
    _call('reload');
    final user = _user;
    if (user == null) return;
    _set(
      AuthUser(
        uid: user.uid,
        email: user.email,
        emailVerified: verifiedOnServer,
        usesPassword: user.usesPassword,
      ),
    );
  }

  @override
  Future<void> signOut() async {
    _call('signOut');
    _set(null);
  }

  @override
  Future<void> deleteAccount({
    String? password,
    Future<void> Function(Future<void> Function() deleteUser)? erase,
  }) async {
    _call('delete');
    final user = _user!;
    if (user.usesPassword && passwords[user.email] != password) {
      throw const AuthFailure(AuthProblem.wrongCredentials);
    }
    Future<void> delete() async {
      passwords.remove(user.email);
      _set(null);
    }

    await (erase == null ? delete() : erase(delete));
  }
}

/// خادم وهمي في الذاكرة. [failWith] يقعد حتى يتنحّى (null).
class FakeBackend implements ProgressBackend {
  final docs = <(String, SyncPart), RemotePart>{};
  SyncProblem? failWith;
  int reads = 0;
  int writes = 0;

  /// يتنادى بعد الكتابة وقبل ما يوصل الجواب (الطالب يجاوب في وسط الرفع).
  Future<void> Function()? beforeReply;

  @override
  Future<void> update(
    String uid,
    SyncPart part,
    String? Function(RemotePart? remote) merge,
  ) async {
    await Future<void>.value();
    if (failWith case final p?) throw SyncFailure(p);
    reads++;
    final next = merge(docs[(uid, part)]);
    if (next != null) {
      writes++;
      docs[(uid, part)] = RemotePart(schema: progressSchema, data: next);
    }
    final hook = beforeReply;
    beforeReply = null;
    await hook?.call();
  }

  @override
  Future<void> deleteAll(String uid) async {
    await Future<void>.value();
    if (failWith case final p?) throw SyncFailure(p);
    docs.removeWhere((key, _) => key.$1 == uid);
  }
}

/// ترتيب وهمي في الذاكرة، بنفس قواعد `FirestoreLeaderboard`.
class FakeLeaderboard implements LeaderboardBackend {
  /// الأسبوع ← uid ← (الاسم، XP كل يوم).
  final weeks = <String, Map<String, (String, List<int>)>>{};
  final profiles = <String, LeaderboardProfile>{};
  SyncProblem? failWith;
  int loads = 0;
  int publishes = 0;

  Future<void> _call() async {
    await Future<void>.value();
    if (failWith case final p?) throw SyncFailure(p);
  }

  /// يزيد طالب بـ [xp] في الأسبوع متاع [testNow].
  void add(String uid, int xp, {String name = ''}) =>
      (weeks[leaderboardWeek(Day.of(testNow))] ??= {})[uid] = (
        name,
        [xp, 0, 0, 0, 0, 0, 0],
      );

  static int _sum(List<int> days) => days.fold(0, (a, b) => a + b);

  @override
  Future<Leaderboard> load(String week, {String? uid}) async {
    await _call();
    loads++;
    final all = [
      for (final e in (weeks[week] ?? const {}).entries)
        LeaderboardEntry(uid: e.key, name: e.value.$1, xp: _sum(e.value.$2)),
    ]..sort((a, b) => b.xp.compareTo(a.xp));
    final me = all.where((e) => e.uid == uid).firstOrNull;
    return Leaderboard(
      top: all.take(leaderboardSize).toList(),
      me: me,
      myRank: me == null ? null : all.where((e) => e.xp > me.xp).length + 1,
    );
  }

  int peeks = 0;

  @override
  Future<List<LeaderboardEntry>> justAhead(
    String week, {
    required int xp,
    required int limit,
  }) async {
    await _call();
    peeks++;
    final all = [
      for (final e in (weeks[week] ?? const {}).entries)
        if (_sum(e.value.$2) > xp)
          LeaderboardEntry(uid: e.key, name: e.value.$1, xp: _sum(e.value.$2)),
    ]..sort((a, b) => a.xp.compareTo(b.xp));
    return all.take(limit).toList();
  }

  @override
  Future<LeaderboardProfile> loadProfile(String uid) async {
    await _call();
    return profiles[uid] ?? const LeaderboardProfile();
  }

  @override
  Future<LeaderboardProfile> publish(
    String uid,
    String week,
    List<int> days, {
    LeaderboardProfile? profile,
  }) async {
    await _call();
    publishes++;
    final next = profile ?? profiles[uid] ?? const LeaderboardProfile();
    profiles[uid] = next;
    final merged = maxDays(days, weeks[week]?[uid]?.$2 ?? const []);
    for (final entries in weeks.values) {
      entries.remove(uid);
    }
    if (!next.hidden && _sum(merged) > 0) {
      (weeks[week] ??= {})[uid] = (next.nickname, merged);
    }
    return next;
  }

  @override
  Future<void> erase(String uid, String week) async {
    await _call();
    profiles.remove(uid);
    for (final entries in weeks.values) {
      entries.remove(uid);
    }
  }
}

/// معارك وهمية في الذاكرة، بوقت [testNow]. القواعد (التصحيح، الوقت) تستاتها
/// في `test_rules/battles.test.js`؛ هنا حدّ الوقت برك.
class FakeBattles implements BattleBackend {
  final battles = <String, Battle>{};
  final answers = <String, List<int>>{};
  SyncProblem? failWith;

  /// العملية تتسجّل والجواب ما يوصلش (مرّة وحدة).
  bool loseReply = false;
  int loads = 0;

  Future<void> _call() async {
    await Future<void>.value();
    if (failWith case final p?) throw SyncFailure(p);
  }

  Battle _save(Battle battle) {
    battles[battle.id] = battle;
    if (loseReply) {
      loseReply = false;
      throw const SyncFailure(SyncProblem.offline);
    }
    return battle;
  }

  Battle _of(String id, String uid) {
    final battle = battles[id];
    if (battle == null || !battle.includes(uid)) {
      throw const SyncFailure(SyncProblem.denied);
    }
    return battle;
  }

  @override
  Future<List<Battle>> mine(String uid) async {
    await _call();
    loads++;
    return [
      for (final b in battles.values)
        if (b.includes(uid)) b,
    ]..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  @override
  Future<Battle?> load(String id) async {
    await _call();
    return battles[id];
  }

  @override
  Future<List<Battle>> pool(String levelCode, int quarter) async {
    await _call();
    return [
      for (final b in battles.values)
        if (b.open && b.levelCode == levelCode && b.quarter == quarter) b,
    ];
  }

  @override
  Future<void> create(Battle battle) async {
    await _call();
    _save(battle);
  }

  @override
  Future<Battle?> join(String id, String uid) async {
    await _call();
    final battle = battles[id];
    if (battle == null || battle.includes(uid)) return battle;
    if (battle.guest.isNotEmpty) return null;
    return _save(battle.copyWith(guest: uid));
  }

  @override
  Future<Battle> start(String id, String uid) async {
    await _call();
    final battle = _of(id, uid);
    if (battle.startedAt(uid) != null) return battle;
    return _save(
      battle.host == uid
          ? battle.copyWith(hostStartedAt: testNow)
          : battle.copyWith(guestStartedAt: testNow),
    );
  }

  @override
  Future<Battle> finish(
    String id,
    String uid,
    List<int> answers,
    BattleScore score,
  ) async {
    await _call();
    final battle = _of(id, uid);
    if (battle.scoreOf(uid) != null) return battle;
    if (testNow.difference(battle.startedAt(uid)!) > battleTimeLimit) {
      throw const SyncFailure(SyncProblem.denied);
    }
    this.answers['$id/$uid'] = answers;
    return _save(
      battle.host == uid
          ? battle.copyWith(hostScore: score)
          : battle.copyWith(guestScore: score),
    );
  }

  @override
  Future<void> cleanUp(String uid, DateTime before) async {
    await _call();
    battles.removeWhere(
      (_, b) => b.includes(uid) && b.createdAt.isBefore(before),
    );
  }

  @override
  Future<void> erase(String uid) async {
    await _call();
    for (final b in [...battles.values]) {
      battles[b.id] = b.copyWith(
        host: b.host == uid ? deletedStudent : null,
        guest: b.guest == uid ? deletedStudent : null,
      );
    }
  }
}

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

/// تعرّف وهمي على الكلام: يرجّع [transcript] كي يبدا يسمع.
class FakeRecognizer implements SpeechRecognizer {
  FakeRecognizer({this.status = SpeechStatus.ready, this.transcript = ''});

  SpeechStatus status;
  String transcript;
  void Function(SpeechEnd end)? _onDone;
  int starts = 0;
  int initializations = 0;

  @override
  Future<SpeechStatus> initialize() async {
    initializations++;
    return status;
  }

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {
    starts++;
    _onDone = onDone;
    onReady?.call();
    // الجلسة الأولى برك تجيب النص؛ اللي بعدها (بعد السكتة) فارغة.
    if (starts == 1) onText(transcript);
  }

  @override
  Future<void> stop() async {
    final done = _onDone;
    _onDone = null;
    done?.call(SpeechEnd.finished);
  }
}

/// يعوّض التعرّف على الكلام بتعرّف وهمي في التست الحالي. [available]
/// false = ما فماش خدمة؛ [status] يحدّد السبب بالضبط.
FakeRecognizer useFakeRecognizer({
  bool available = true,
  SpeechStatus? status,
  String text = '',
}) {
  final fake = FakeRecognizer(
    status: status ?? (available ? SpeechStatus.ready : SpeechStatus.noService),
    transcript: text,
  );
  createSpeechRecognizer = () => fake;
  addTearDown(() => createSpeechRecognizer = defaultSpeechRecognizer);
  return fake;
}

/// خدمة تعرّف ما تجاوبش أبداً (كيف اللي صار في Redmi): التجهيز يقعد
/// يستنّى ولا ([setupHangs] false) الاستماع ما يجيب حتى كلمة.
class SilentRecognizer implements SpeechRecognizer {
  SilentRecognizer({this.setupHangs = true});

  final bool setupHangs;
  int stops = 0;

  @override
  Future<SpeechStatus> initialize() => setupHangs
      ? Completer<SpeechStatus>().future
      : Future.value(SpeechStatus.ready);

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {}

  @override
  Future<void> stop() async => stops++;
}

/// يحطّ [SilentRecognizer] وراء الحدود الحقيقية متاع [GuardedRecognizer].
SilentRecognizer useSilentRecognizer({bool setupHangs = true}) {
  final silent = SilentRecognizer(setupHangs: setupHangs);
  createSpeechRecognizer = () => GuardedRecognizer(silent);
  addTearDown(() => createSpeechRecognizer = defaultSpeechRecognizer);
  return silent;
}

/// يعوّض القارئ الصوتي متاع أزرار الصوت بقارئ وهمي في التست الحالي.
FakeSpeaker useFakeSpeakButtons() {
  final speaker = FakeSpeaker();
  SpeakButton.createSpeaker = () => speaker;
  addTearDown(() => SpeakButton.createSpeaker = TtsSpeaker.new);
  return speaker;
}

/// نصوص الواجهة بالعربي، للتستات اللي تحسب نص من غير widget.
final AppLocalizations arL10n = lookupAppLocalizations(const Locale('ar'));

/// اختيارات البداية في التستات: الطالب كمّل البداية (Onboarding) إلا كان
/// التست يبدّلها.
const testStudyPlanJson =
    '{"goal":"learning","minutes":20,"days":[1,2,3,4,5],"time":"18:00"}';

/// طالب بدا يتعلّم قبل ما يولّي اختبار تحديد المستوى إجباري: يتعرض عليه في
/// الرئيسية. (الافتراضي في [makeController]: اختار «أنا مبتدئ تماماً».)
const undecidedPlacement = <String, Object>{
  'placement.skipped': false,
  'motivation': '{"active":["2026-12-02"]}',
};

Future<ProgressController> makeController([
  Map<String, Object> saved = const {},
  bool onboarded = true,
]) async {
  testNow = DateTime(2026, 12, 3, 12);
  SharedPreferences.setMockInitialValues({
    if (onboarded) ...{
      'onboarding.plan': testStudyPlanJson,
      'placement.skipped': true,
    },
    ...saved,
  });
  return ProgressController.load(clock: testClock);
}

/// لغات الهاتف في [pumpApp]: العربية، باش الطالب الجديد يبدا بالعربية حتى كي
/// تتفتح الفرنسية والإنجليزية (`openLanguages`).
const testDeviceLocales = [Locale('ar', 'TN')];

/// يحدّد اللغات المفتوحة في التست الحالي، مهما كان القرار في
/// `openLanguages`: التست يتثبّت من القفل ولا من الفتح في الحالتين.
void useOpenLanguages(Set<AppLanguage> open) {
  AppLanguage.openForTesting = open;
  addTearDown(() => AppLanguage.openForTesting = null);
}

/// يشغّل التطبيق على شاشة بحجم هاتف لغاتو [locales].
Future<ProgressController> pumpApp(
  WidgetTester tester, [
  Map<String, Object> saved = const {},
  bool onboarded = true,
  AuthService? auth,
  ProgressBackend? backend,
  LeaderboardBackend? leaderboard,
  BattleBackend? battles,
  AiBackend? ai,
  SubscriptionService? store,
  List<Locale> locales = testDeviceLocales,
]) async {
  tester.platformDispatcher.localesTestValue = locales;
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);
  useFakeSpeakButtons();
  final controller = await makeController(saved, onboarded);
  final account = auth == null
      ? null
      : AccountController(
          auth,
          progress: controller,
          backend: backend,
          leaderboard: leaderboard,
          battles: battles,
          ai: ai,
        );
  if (account != null) addTearDown(account.dispose);
  final subscription = store == null ? null : SubscriptionController(store);
  if (subscription != null) addTearDown(subscription.dispose);
  await tester.pumpWidget(
    DeutschMasterApp(
      progress: controller,
      account: account,
      subscription: subscription,
    ),
  );
  await tester.pumpAndSettle();
  return controller;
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
        maxScrolls: 40,
      );
    } on StateError {
      // ما لقاهش في الاتجاه هذا؛ نجرّبو الآخر.
    }
  }
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  // عنصر بعيد في قائمة: ما يتبناش قبل السكرول.
  if (finder.evaluate().isEmpty) await scrollTo(tester, finder);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// التمرين اللي على الشاشة توّا.
Exercise currentExercise(WidgetTester tester) =>
    tester.widget<ExerciseView>(find.byType(ExerciseView)).exercise;

/// يجاوب على التمرين اللي على الشاشة، ويضغط «تحقّق». كان [proceed]، يضغط
/// «متابعة» زادة.
Future<void> answerCurrent(
  WidgetTester tester, {
  required bool correctly,
  bool proceed = true,
}) async {
  switch (currentExercise(tester)) {
    case MultipleChoiceExercise(:final answer, :final distractors):
    case FillBlankExercise(:final answer, :final distractors):
    case ListeningExercise(:final answer, :final distractors):
      final choice = correctly ? answer : distractors.first;
      await tapVisible(tester, find.byKey(ValueKey('option:$choice')));
    case WordOrderExercise(:final words):
      final order = List.generate(words.length, (i) => i);
      for (final i in correctly ? order : order.reversed) {
        await tapVisible(tester, find.byKey(ValueKey('bank-$i')));
      }
    case TypingExercise(:final answer):
      await tester.enterText(
        find.byKey(const ValueKey('typing-field')),
        correctly ? answer : 'xxx',
      );
      await tester.pumpAndSettle();
  }
  await tapVisible(tester, find.text('تحقّق'));
  if (proceed) await tapVisible(tester, find.text('متابعة'));
}

/// يمشي في مرحلة تعلّم (شرح، كلمات، دعم) حتى يرجع لصفحة الدرس، ويجاوب
/// صحيح على التمارين الكل.
Future<void> runStudy(WidgetTester tester) async {
  while (find.byType(ExerciseView).evaluate().isEmpty) {
    final next = [
      'التالي',
      'ابدأ التمارين',
      'ابدأ',
    ].map(find.text).firstWhere((f) => f.evaluate().isNotEmpty);
    await tapVisible(tester, next);
  }
  while (find.byType(ExerciseView).evaluate().isNotEmpty) {
    await answerCurrent(tester, correctly: true);
  }
}

/// يعمل الاختبار من صفحة البداية، ويجاوب صحيح على أوّل [correct] سؤال.
Future<void> runQuiz(WidgetTester tester, {required int correct}) async {
  await tapVisible(tester, find.text('ابدأ الاختبار'));
  var i = 0;
  while (find.byType(ExerciseView).evaluate().isNotEmpty) {
    await answerCurrent(tester, correctly: i < correct);
    i++;
  }
}

Future<void> tapStage(WidgetTester tester, String key) async {
  final stage = find.byKey(ValueKey(key));
  await scrollTo(tester, stage);
  await tapVisible(tester, stage);
}

/// من صفحة الدرس: القواعد (شرح، تمارين، اختبار) ثم المفردات، والنجاح في
/// الزوز. يرجع لصفحة الدرس.
Future<void> completeLessonFromHub(WidgetTester tester) async {
  await tapStage(tester, 'stage-grammar-study');
  await runStudy(tester);
  await tapStage(tester, 'stage-grammar-quiz');
  await runQuiz(tester, correct: 99);
  await tapVisible(tester, find.text('رجوع إلى الدرس'));
  await tapStage(tester, 'stage-vocabulary-study');
  await runStudy(tester);
  await tapStage(tester, 'stage-vocabulary-quiz');
  await runQuiz(tester, correct: 99);
  await tapVisible(tester, find.text('رجوع إلى الدرس'));
}

/// [NativeSpeech] وهمي: [dialogText] هو اللي ترجّعو نافذة Google.
class FakeNativeSpeech implements NativeSpeech {
  FakeNativeSpeech({
    this.defaultService = 'com.google.android.tts/com.google.android.apps.speech.tts.googletts.service.GoogleTTSRecognitionService',
    this.googleService = false,
    this.dialogAvailable = true,
    this.dialogText,
    this.googleText = '',
  });

  String? defaultService;
  bool googleService;
  bool dialogAvailable;
  String? dialogText;
  String googleText;
  int dialogs = 0;

  /// النصوص اللي ترجّعها النافذة بالترتيب؛ كي تفرغ، [dialogText].
  final List<String?> dialogQueue = [];
  int googleStarts = 0;

  @override
  Future<SpeechInfo> info() async => SpeechInfo(
    defaultService: defaultService,
    googleService: googleService,
    dialog: dialogAvailable,
  );

  @override
  Future<bool> startGoogle({
    required void Function(String text) onText,
    required void Function() onEnd,
    void Function()? onReady,
  }) async {
    if (!googleService) return false;
    googleStarts++;
    onReady?.call();
    onText(googleText);
    onEnd();
    return true;
  }

  @override
  Future<void> stopGoogle() async {}

  @override
  Future<String?> dialog() async {
    dialogs++;
    return dialogQueue.isNotEmpty ? dialogQueue.removeAt(0) : dialogText;
  }
}

/// يحطّ [FallbackRecognizer] بخدمة [stt] و[native] وهميين.
FakeNativeSpeech useFallbackRecognizer({
  required SpeechRecognizer Function() stt,
  FakeNativeSpeech? native,
}) {
  final fake = native ?? FakeNativeSpeech();
  createSpeechRecognizer = () => FallbackRecognizer(native: fake, stt: stt);
  addTearDown(() => createSpeechRecognizer = defaultSpeechRecognizer);
  return fake;
}

/// ترجمة فرنسية فيها الدرس الأوّل (`a0-01-alphabet`) برك: الدروس الأخرى
/// «ما تترجمتش»، مهما تقدّمت الترجمة في `assets/content/fr/`.
ContentTranslations alphabetOnlyFrench() => ContentTranslations.parse([
  File('assets/content/fr/a0-01-alphabet.json').readAsStringSync(),
]);

/// `ProgressController.loadContent` يرجّع [alphabetOnlyFrench] في التست هذا.
void useAlphabetOnlyFrench() {
  final old = ProgressController.loadContent;
  ProgressController.loadContent = (_) async => alphabetOnlyFrench();
  addTearDown(() => ProgressController.loadContent = old);
}

/// الترجمة الحقيقية، أمّا محتوى A2 (الدروس والامتحانات) «ما تترجمش»: تقعد
/// العناوين برك. باش التستات ما تتبدّلش كي الترجمة تتقدّم.
void useUntranslatedA2() {
  final old = ProgressController.loadContent;
  ProgressController.loadContent = (language) async {
    final all = (await old(language)).entries;
    return ContentTranslations({
      for (final e in all.entries)
        if (!e.key.startsWith('a2-') || _isTitle(e.key)) e.key: e.value,
    });
  };
  addTearDown(() => ProgressController.loadContent = old);
}

/// `<id>/title` متاع درس، ولا عنوان نص قراءة.
bool _isTitle(String key) =>
    key.split('/').length == 2 &&
    (key.endsWith('/title') || key.endsWith('/titleTranslation'));

/// يجاوب على سؤال امتحان: الجواب الصحيح، ولا واحد غالط.
Future<void> answerExamQuestion(
  WidgetTester tester,
  ExamQuestion q, {
  bool right = true,
}) async {
  if (q is TextQuestion) {
    final field = find.byKey(ValueKey('${q.id}-field'));
    await tester.ensureVisible(field);
    await tester.enterText(field, right ? q.accepted.first : 'falsch?');
    await tester.pump();
    return;
  }
  final key = switch (q) {
    TrueFalseQuestion(:final answer) => '${q.id}-${right ? answer : !answer}',
    ChoiceQuestion(:final answer, :final options) =>
      '${q.id}-${right ? answer : (answer + 1) % options.length}',
    LetterQuestion(:final answer, :final letters) =>
      '${q.id}-${right ? answer : letters.replaceAll(answer, '')[0]}',
    TextQuestion() => '',
  };
  await tapVisible(tester, find.byKey(ValueKey(key)));
}
