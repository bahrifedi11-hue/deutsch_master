// «جرّب البداية كطالب جديد» (وضع المطوّر): كل شاشات البداية، والتقدّم
// والحساب الحقيقيين ما يتبدّل فيهم شي.
import 'package:deutsch_master/screens/account/account_screen.dart';
import 'package:deutsch_master/screens/onboarding/onboarding_preview.dart';
import 'package:deutsch_master/screens/onboarding/onboarding_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/screens/splash/splash_screen.dart';
import 'package:deutsch_master/services/auth_service.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

const _saved = <String, Object>{
  'progress.completed_lessons': ['a0-01-alphabet', 'a0-02-greetings'],
  'profile.name': 'Lina',
  'settings.explanationLanguage': 'ar',
};

Finder _key(String key) => find.byKey(ValueKey(key));

void main() {
  late FakeAuth auth;
  late Map<String, Object?> before;

  Future<Map<String, Object?>> stored() async {
    final prefs = await SharedPreferences.getInstance();
    return {for (final k in prefs.getKeys()) k: prefs.get(k)};
  }

  Future<ProgressController> open(WidgetTester tester) async {
    SplashScreen.loadVideo = () async => null;
    auth = FakeAuth(
      user: const AuthUser(uid: 'real', email: 'r@example.com'),
    );
    final real = await pumpApp(tester, _saved, true, auth, FakeBackend());
    await tester.pumpAndSettle();
    before = await stored();
    auth.calls.clear();
    await tester.tap(find.text('تعلّم').last);
    await tester.pumpAndSettle();
    // موش tapVisible: يستنّى الحركة الكل، والمقدّمة توفى.
    await scrollTo(tester, _key('debug-onboarding'));
    await tester.ensureVisible(_key('debug-onboarding'));
    await tester.pumpAndSettle();
    await tester.tap(_key('debug-onboarding'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 500)),
    );
    await tester.pump();
    // المقدّمة الكاملة، كيف طالب جديد.
    expect(_key('intro-skip'), findsOneWidget);
    await tester.tap(_key('intro-skip'));
    await tester.pumpAndSettle();
    expect(find.byType(OnboardingScreen), findsOneWidget);
    return real;
  }

  Future<void> expectUntouched(
    WidgetTester tester,
    ProgressController real,
  ) async {
    expect(find.byType(OnboardingPreview), findsNothing);
    expect(find.byType(AppNavBar), findsOneWidget);
    expect(await stored(), before);
    expect(real.studentName, 'Lina');
    expect(real.placementResult, isNull);
    expect(auth.calls, isEmpty);
    expect(auth.currentUser!.uid, 'real');
    expect(tester.takeException(), isNull);
  }

  Future<void> next(WidgetTester tester) async {
    await tapVisible(tester, _key('onboarding-next'));
    await tester.pumpAndSettle();
  }

  testWidgets('البداية كاملة حتى الاختبار، ومن بعد التطبيق كيف ما كان', (
    tester,
  ) async {
    final real = await open(tester);
    expect(_key('have-account'), findsOneWidget);
    await next(tester);
    // خانة الاسم فارغة: اسم الطالب الحقيقي ما يظهرش.
    expect(find.text('Lina'), findsNothing);
    await tester.enterText(find.byType(TextField), 'Sami');
    await next(tester);
    await tapVisible(tester, _key('goal-travel'));
    await tester.pump();
    await next(tester);
    await tapVisible(tester, _key('minutes-20'));
    await tester.pump();
    await next(tester);
    await next(tester);
    expect(find.byType(PlacementScreen), findsOneWidget);
    expect(_key('have-account'), findsOneWidget);
    await tapVisible(tester, _key('placement-beginner'));
    await tester.pumpAndSettle();
    await expectUntouched(tester, real);
  });

  testWidgets('اختبار تحديد المستوى كامل، والنتيجة ما تتحفظش', (tester) async {
    final real = await open(tester);
    await next(tester);
    await next(tester);
    await tapVisible(tester, _key('goal-learning'));
    await tester.pump();
    await next(tester);
    await tapVisible(tester, _key('minutes-10'));
    await tester.pump();
    await next(tester);
    await next(tester);
    await tapVisible(tester, _key('placement-start'));
    await tester.pumpAndSettle();
    while (_key('placement-next').evaluate().isNotEmpty) {
      await tapVisible(tester, _key('placement-o0'));
      await tester.pump();
      await tester.tap(_key('placement-next'));
      await tester.pumpAndSettle();
    }
    expect(_key('placement-level'), findsOneWidget);
    await tapVisible(tester, _key('placement-done'));
    await tester.pumpAndSettle();
    await expectUntouched(tester, real);
  });

  testWidgets('«عندي حساب»: يرجّع نسخة من التقدّم، بلا الحساب الحقيقي', (
    tester,
  ) async {
    final real = await open(tester);
    await tapVisible(tester, _key('have-account'));
    await tester.pumpAndSettle();
    expect(find.byType(AccountScreen), findsOneWidget);
    expect(find.text('r@example.com'), findsNothing);
    await tester.enterText(_key('account-email'), 'a@example.com');
    await tester.enterText(
      find.descendant(
        of: _key('account-password'),
        matching: find.byType(TextField),
      ),
      'whatever',
    );
    await tapVisible(tester, _key('account-submit'));
    await tester.pumpAndSettle();
    await expectUntouched(tester, real);
  });

  testWidgets('«خروج» وزرّ الرجوع', (tester) async {
    final real = await open(tester);
    await tapVisible(tester, _key('have-account'));
    await tester.pumpAndSettle();
    // الرجوع يسكّر شاشة الحساب برك، والتجربة تقعد.
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(AccountScreen), findsNothing);
    expect(find.byType(OnboardingPreview), findsOneWidget);
    await tester.tap(_key('preview-exit'));
    await tester.pumpAndSettle();
    await expectUntouched(tester, real);
  });
}
