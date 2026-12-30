// الحساب الاختياري: الدخول، التسجيل، Google، التأكيد، الخروج، والحذف؛
// والتطبيق (والتقدّم) يخدم كيف كيف بلا حساب.
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/contact.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/services/firebase_auth_service.dart';
import 'package:deutsch_master/services/firebase_config.dart';
import 'package:deutsch_master/services/progress_backend.dart';
import 'package:deutsch_master/state/account_controller.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

const _email = 'lina@example.com';
const _user = AuthUser(uid: 'u', email: _email, emailVerified: true);
final _firstLesson = Course.levels.first.lessons.first.id;

Finder _key(String key) => find.byKey(ValueKey(key));

Future<ProgressController> _openAccount(
  WidgetTester tester,
  FakeAuth auth, [
  Map<String, Object> saved = const {},
]) async {
  final c = await pumpApp(tester, saved, true, auth);
  await tester.tap(find.text(arL10n.navProfile));
  await tester.pumpAndSettle();
  await scrollTo(tester, _key('account-open'));
  await tapVisible(tester, _key('account-open'));
  expect(find.byType(AccountScreen), findsOneWidget);
  return c;
}

Future<void> _fill(WidgetTester tester, String email, String password) async {
  await tester.enterText(_key('account-email'), email);
  await tester.enterText(_key('account-password'), password);
}

String _message(WidgetTester tester) =>
    tester.widget<Text>(_key('account-message')).data!;

void main() {
  // الخط الحقيقي: خط التستات أعرض برشا، والقصّ يتحسب بيه غالط.
  setUpAll(() async {
    final loader = FontLoader('Tajawal');
    for (final f in Directory('assets/fonts').listSync().whereType<File>()) {
      if (!f.path.endsWith('.ttf')) continue;
      loader.addFont(Future.value(ByteData.sublistView(f.readAsBytesSync())));
    }
    await loader.load();
  });

  testWidgets('بلا Firebase: ما تظهر حتى بطاقة، و«حسابي» يخدم', (tester) async {
    await pumpApp(tester);
    await tester.tap(find.text(arL10n.navProfile));
    await tester.pumpAndSettle();
    await scrollTo(tester, _key('about-tile'));
    expect(_key('about-tile'), findsOneWidget);
    expect(_key('account-tile'), findsNothing);
    expect(await FirebaseAuthService.start(null), isNull);
  });

  testWidgets('«حول التطبيق»: بريد التواصل يتنسخ', (tester) async {
    String? copied;
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
      if (call.method == 'Clipboard.setData') {
        copied = (call.arguments as Map)['text'] as String;
      }
      return null;
    });
    addTearDown(
      () => messenger.setMockMethodCallHandler(SystemChannels.platform, null),
    );
    await pumpApp(tester);
    await tester.tap(find.text(arL10n.navProfile));
    await tester.pumpAndSettle();
    await scrollTo(tester, _key('about-tile'));
    await tapVisible(tester, _key('about-tile'));
    expect(find.text(contactEmail), findsOneWidget);
    await tapVisible(tester, _key('about-contact-copy'));
    expect(copied, contactEmail);
    expect(find.text(arL10n.aboutContactCopied), findsOneWidget);
  });

  testWidgets('بلا حساب: الدروس مفتوحة وما فماش طلب دخول', (tester) async {
    final auth = FakeAuth();
    final c = await pumpApp(tester, const {}, true, auth);
    expect(c.nextLesson?.lesson.id, _firstLesson);
    expect(find.byType(AccountScreen), findsNothing);
    expect(auth.calls, isEmpty);
  });

  testWidgets('إنشاء حساب: رسالة تأكيد بلغة الشرح، ومن بعد التأكيد', (
    tester,
  ) async {
    final auth = FakeAuth();
    await _openAccount(tester, auth);
    await tapVisible(tester, _key('account-switch'));
    await _fill(tester, ' $_email ', 'geheim123');
    await tapVisible(tester, _key('account-submit'));
    expect(auth.calls, ['register', 'verify:ar']);
    expect(find.text(_email), findsOneWidget);
    expect(_key('account-verify'), findsOneWidget);

    await tapVisible(tester, _key('account-verified'));
    expect(_message(tester), arL10n.accountNotVerifiedYet);
    auth.verifiedOnServer = true;
    await tapVisible(tester, _key('account-verified'));
    expect(_key('account-verify'), findsNothing);
    expect(_key('account-message'), findsNothing);
  });

  testWidgets('كلمة سر قصيرة وبريد مستعمل: رسالة واضحة', (tester) async {
    final auth = FakeAuth()..passwords[_email] = 'geheim123';
    await _openAccount(tester, auth);
    await tapVisible(tester, _key('account-submit'));
    expect(_message(tester), arL10n.accountFillBoth);
    await tapVisible(tester, _key('account-switch'));
    await _fill(tester, _email, 'kurz');
    await tapVisible(tester, _key('account-submit'));
    expect(_message(tester), arL10n.authWeakPassword);
    expect(auth.calls, isEmpty);
    await _fill(tester, _email, 'anders123');
    await tapVisible(tester, _key('account-submit'));
    expect(_message(tester), arL10n.authEmailInUse);
  });

  testWidgets('الدخول: غالط، بلا شبكة، ومن بعد صحيح', (tester) async {
    final auth = FakeAuth()..passwords[_email] = 'geheim123';
    await _openAccount(tester, auth);
    await _fill(tester, _email, 'falsch123');
    await tapVisible(tester, _key('account-submit'));
    expect(_message(tester), arL10n.authWrongCredentials);
    auth.failWith = AuthProblem.network;
    await tapVisible(tester, _key('account-submit'));
    expect(_message(tester), arL10n.authNetwork);
    await _fill(tester, _email, 'geheim123');
    await tapVisible(tester, _key('account-submit'));
    expect(_key('account-user-email'), findsOneWidget);
  });

  testWidgets('نسيت كلمة السر: يحتاج البريد، والجواب ما يكشفش الحساب', (
    tester,
  ) async {
    final auth = FakeAuth();
    await _openAccount(tester, auth);
    await tapVisible(tester, _key('account-forgot'));
    expect(_message(tester), arL10n.accountEmailFirst);
    await tester.enterText(_key('account-email'), _email);
    await tapVisible(tester, _key('account-forgot'));
    expect(auth.calls, ['reset:$_email:ar']);
    expect(_message(tester), arL10n.accountResetSent);
  });

  testWidgets('Google: الإلغاء بلا رسالة، ومن بعد الدخول والحذف', (
    tester,
  ) async {
    final auth = FakeAuth()..failWith = AuthProblem.cancelled;
    await _openAccount(tester, auth);
    await tapVisible(tester, _key('account-google'));
    expect(_key('account-message'), findsNothing);
    await tapVisible(tester, _key('account-google'));
    expect(_key('account-user-email'), findsOneWidget);
    expect(_key('account-verify'), findsNothing);
    // حساب Google ما عندوش كلمة سر يكتبها.
    await tapVisible(tester, _key('account-delete'));
    expect(_key('account-delete-password'), findsNothing);
    await tapVisible(tester, _key('account-delete-confirm'));
    expect(auth.currentUser, isNull);
  });

  testWidgets('الخروج والحذف ما يمسّوش التقدّم على الهاتف', (tester) async {
    final auth = FakeAuth(user: _user)..passwords[_email] = 'geheim123';
    final c = await _openAccount(tester, auth, {
      'progress.completed_lessons': [_firstLesson],
    });
    final prefs = await SharedPreferences.getInstance();
    Map<String, Object?> stored() => {
      for (final k in prefs.getKeys()) k: prefs.get(k),
    };
    final before = stored();

    await tapVisible(tester, _key('account-sign-out'));
    expect(_key('account-submit'), findsOneWidget);
    expect(stored(), before);

    await _fill(tester, _email, 'geheim123');
    await tapVisible(tester, _key('account-submit'));
    // الإلغاء ما يحذف شي.
    await tapVisible(tester, _key('account-delete'));
    await tapVisible(tester, find.text(arL10n.cancel));
    expect(auth.calls, isNot(contains('delete')));
    // كلمة سر غالطة: الحساب يقعد.
    await tapVisible(tester, _key('account-delete'));
    await tester.enterText(_key('account-delete-password'), 'falsch');
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('account-delete-confirm'));
    expect(_message(tester), arL10n.authWrongCredentials);
    expect(auth.currentUser, isNotNull);

    await tapVisible(tester, _key('account-delete'));
    await tester.enterText(_key('account-delete-password'), 'geheim123');
    await tester.pumpAndSettle();
    await tapVisible(tester, _key('account-delete-confirm'));
    expect(auth.currentUser, isNull);
    expect(_message(tester), arL10n.accountDeleted);
    expect(stored(), before);
    expect(c.isCompleted(Course.levels.first.lessons.first), isTrue);
  });

  test('الحساب يتعمل حتى كان رسالة التأكيد ما مشاتش', () async {
    final auth = _NoMail();
    final account = AccountController(auth);
    addTearDown(account.dispose);
    await account.register(_email, 'geheim123', 'ar');
    expect(auth.currentUser?.email, _email);
  });

  for (final language in [AppLanguage.french, AppLanguage.english]) {
    for (final user in [null, const AuthUser(uid: 'u', email: _email)]) {
      testWidgets('${language.code}: الشاشة بلا قصّ، '
          '${user == null ? 'برّا' : 'داخل'}', (tester) async {
        final auth = FakeAuth(user: user);
        final c = await pumpApp(tester, const {}, true, auth);
        tester.view.physicalSize = const Size(320 * 3, 2400);
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        c.developerMode = true;
        addTearDown(() => c.developerMode = false);
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        AccountScreen.open(tester.element(find.byType(Scaffold).first))
            .ignore();
        await tester.pumpAndSettle();
        final arabic = RegExp(r'[\u0600-\u06FF]');
        final texts = tester
            .renderObjectList<RenderParagraph>(
              find.descendant(
                of: find.byType(AccountScreen),
                matching: find.byType(RichText),
              ),
            )
            .where((p) => p.hasSize);
        expect(texts, isNotEmpty);
        for (final p in texts) {
          expect(p.text.toPlainText(), isNot(matches(arabic)));
          expect(p.didExceedMaxLines, isFalse, reason: p.text.toPlainText());
        }
        expect(tester.takeException(), isNull);
      });
    }
  }

  test('نسخة التجربة مربوطة بـ deutsch-master-dev، موش بالإنتاج', () {
    // في release `FirebaseConfig.current` = null حتى يتعمل مشروع الإنتاج.
    final config = FirebaseConfig.current!;
    expect(config.options.projectId, 'deutsch-master-dev');
    expect(config.googleClientId, startsWith(config.options.messagingSenderId));
  });

  test('أخطاء Firebase وGoogle تتحوّل لرسائل', () {
    expect(authProblemOf('invalid-credential'), AuthProblem.wrongCredentials);
    expect(authProblemOf('user-not-found'), AuthProblem.wrongCredentials);
    expect(authProblemOf('email-already-in-use'), AuthProblem.emailInUse);
    expect(authProblemOf('network-request-failed'), AuthProblem.network);
    expect(authProblemOf('شيء جديد'), AuthProblem.unknown);
    expect(
      googleProblemOf(GoogleSignInExceptionCode.canceled),
      AuthProblem.cancelled,
    );
    expect(
      googleProblemOf(GoogleSignInExceptionCode.clientConfigurationError),
      AuthProblem.googleUnavailable,
    );
    for (final p in AuthProblem.values) {
      expect(
        arL10n.authProblem(p) == null,
        p == AuthProblem.cancelled,
        reason: p.name,
      );
    }
  });

  group('«عندي حساب» في البداية', () {
    /// حساب فيه تقدّم من هاتف آخر: درس كامل وخطة.
    Future<FakeBackend> account() async {
      final backend = FakeBackend();
      final old = await makeController({
        'progress.completed_lessons': [_firstLesson],
        'motivation': '{"active":["2026-12-02"]}',
      });
      for (final part in SyncPart.values) {
        backend.docs[('u', part)] = RemotePart(
          schema: progressSchema,
          data: jsonEncode(old.store.exportPart(part)),
        );
      }
      return backend;
    }

    FakeAuth auth() => FakeAuth()
      ..passwords[_email] = 'geheim123'
      ..nextUser = _user;

    Future<void> signIn(WidgetTester tester) async {
      await tapVisible(tester, _key('have-account'));
      expect(find.byType(AccountScreen), findsOneWidget);
      await _fill(tester, _email, 'geheim123');
      await tapVisible(tester, _key('account-submit'));
      await tester.pumpAndSettle();
    }

    testWidgets('أوّل شاشة: يدخل ويرجعلو تقدّمو بلا أسئلة وبلا اختبار', (
      tester,
    ) async {
      final c = await pumpApp(tester, const {}, false, auth(), await account());
      await signIn(tester);
      expect(find.byType(AccountScreen), findsNothing);
      expect(find.byType(AppNavBar), findsOneWidget);
      expect(find.text(arL10n.accountRestored), findsOneWidget);
      expect(c.onboardingDone, isTrue);
      expect(c.placementRequired, isFalse);
      expect(c.levels.first.completedLessons, 1);
    });

    testWidgets('من شاشة الاختبار الإجباري كذلك', (tester) async {
      final c = await pumpApp(
        tester,
        const {'placement.skipped': false},
        true,
        auth(),
        await account(),
      );
      expect(c.placementRequired, isTrue);
      await signIn(tester);
      expect(find.byType(AppNavBar), findsOneWidget);
      expect(c.levels.first.completedLessons, 1);
    });

    testWidgets('حساب فارغ: يقولو، ويرجع يكمّل البداية', (tester) async {
      await pumpApp(tester, const {}, false, auth(), FakeBackend());
      await signIn(tester);
      expect(_message(tester), arL10n.accountNoProgress);
      await tester.tap(find.byType(BackButton));
      await tester.pumpAndSettle();
      expect(_key('onboarding-next'), findsOneWidget);
    });

    testWidgets('بلا شبكة: يستنّى، وكي ترجع يدخل وحدو', (tester) async {
      final backend = await account()
        ..failWith = SyncProblem.offline;
      await pumpApp(tester, const {}, false, auth(), backend);
      await signIn(tester);
      expect(find.byType(AccountScreen), findsOneWidget);
      expect(_key('account-message'), findsNothing);
      backend.failWith = null;
      await tester.pump(const Duration(minutes: 1));
      await tester.pumpAndSettle();
      expect(find.byType(AppNavBar), findsOneWidget);
    });

    testWidgets('الزرّ في أوّل خطوتين برك، وما يظهرش بلا حسابات', (
      tester,
    ) async {
      await pumpApp(tester, const {}, false, auth(), FakeBackend());
      for (final shown in [true, true, false]) {
        expect(_key('have-account'), shown ? findsOneWidget : findsNothing);
        await tapVisible(tester, _key('onboarding-next'));
      }
    });

    testWidgets('نسخة بلا حسابات: ما فماش زرّ', (tester) async {
      await pumpApp(tester, const {}, false);
      expect(_key('have-account'), findsNothing);
    });

    for (final language in AppLanguage.values) {
      testWidgets('شاشة صغيرة وخط كبير (${language.name})', (tester) async {
        useOpenLanguages({...AppLanguage.values});
        tester.platformDispatcher.textScaleFactorTestValue = 1.3;
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        final c = await pumpApp(
          tester,
          const {'placement.skipped': false},
          true,
          auth(),
          FakeBackend(),
        );
        tester.view.physicalSize = const Size(960, 1920); // 320×640
        await tester.runAsync(() => c.setLanguage(language));
        await tester.pumpAndSettle();
        // الاختبار، المبتدئ، والحساب: الثلاثة ظاهرين بلا تمرير.
        for (final key in [
          'placement-start',
          'placement-beginner',
          'have-account',
        ]) {
          expect(_key(key).hitTestable(), findsOneWidget, reason: key);
        }
        expect(tester.takeException(), isNull);
      });
    }
  });
}

/// الحساب يتعمل أما الرسالة ما تمشيش.
class _NoMail extends FakeAuth {
  @override
  Future<void> sendVerification(String language) async =>
      throw const AuthFailure(AuthProblem.network);
}
