import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/reminder_plan.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> tapKey(WidgetTester tester, String key) =>
    tapVisible(tester, find.byKey(ValueKey(key)));

void main() {
  group('AppLanguage', () {
    test('الرموز ثابتة والعربية متاحة', () {
      expect(AppLanguage.values.map((l) => l.code), ['ar', 'fr', 'en']);
      expect(AppLanguage.fromCode('ar'), AppLanguage.arabic);
      expect(AppLanguage.fromCode('xx'), isNull);
      expect(AppLanguage.selectable, contains(AppLanguage.arabic));
      expect(AppLanguage.arabic.direction, TextDirection.rtl);
      expect(AppLanguage.french.direction, TextDirection.ltr);
      expect(AppLanguage.english.direction, TextDirection.ltr);
    });

    test('الاختيار الأوّل من لغات الهاتف: أوّل لغة متاحة، وإلا العربية', () {
      expect(
        AppLanguage.fromDevice(const [Locale('de'), Locale('ar', 'TN')]),
        AppLanguage.arabic,
      );
      // الفرنسية مازالت ما كملتش: ما تتختارش من الهاتف.
      expect(
        AppLanguage.fromDevice(const [Locale('fr', 'FR')]),
        AppLanguage.french.available ? AppLanguage.french : AppLanguage.arabic,
      );
      expect(AppLanguage.fromDevice(const []), AppLanguage.arabic);
    });
  });

  group('ProgressController', () {
    test('الطالب اللي ما اختارش (والقديم) بالعربية', () async {
      final c = await makeController();
      expect(c.languageChosen, isFalse);
      expect(c.language, AppLanguage.arabic);
    });

    test('الاختيار يتحفظ ويعاود يجدول التذكيرات', () async {
      final c = await makeController();
      final reminders = c.reminders as NoReminders;
      final before = <PlannedReminder>[];
      reminders.last = before;
      await c.setLanguage(AppLanguage.arabic);
      expect(c.languageChosen, isTrue);
      expect(identical(reminders.last, before), isFalse);
      expect(reminders.last, isNotEmpty);
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.languageChosen, isTrue);
      expect(reloaded.language, AppLanguage.arabic);
    });

    test('لغة ترجمتها ما كملتش ما تتختارش، كان في وضع المطوّر', () async {
      final c = await makeController();
      await c.setLanguage(AppLanguage.french);
      expect(c.languageChosen, isFalse);
      expect(c.language, AppLanguage.arabic);

      c.developerMode = true;
      await c.setLanguage(AppLanguage.french);
      expect(c.language, AppLanguage.french);
      // كي يتطفى وضع المطوّر ترجع العربية (والاختيار يقعد محفوظ).
      c.developerMode = false;
      expect(c.language, AppLanguage.arabic);
    }, skip: AppLanguage.french.available);
  });

  group('الواجهة', () {
    testWidgets('البداية تبدا بلغة الشرح، والاختيار يتحفظ', (tester) async {
      final progress = await pumpApp(tester, const {}, false);
      expect(find.byKey(const ValueKey('onboarding-language')), findsOneWidget);
      expect(find.text('بأيّ لغة تريد الشرح؟'), findsOneWidget);
      expect(find.textContaining('الخطوة 1 من 6'), findsOneWidget);
      expect(find.text('العربية'), findsOneWidget);
      expect(find.text('Français'), findsOneWidget);
      if (!AppLanguage.french.available) {
        expect(find.text('Bientôt disponible'), findsOneWidget);
        // مقفولة: الضغط ما يبدّل شي.
        await tester.tap(find.text('Français'));
        await tester.pumpAndSettle();
        expect(progress.language, AppLanguage.arabic);
      }
      expect(find.text('English'), findsOneWidget);
      if (!AppLanguage.english.available) {
        expect(find.text('Coming soon'), findsOneWidget);
        await tester.tap(find.text('English'));
        await tester.pumpAndSettle();
        expect(progress.language, AppLanguage.arabic);
      }
      expect(progress.languageChosen, isFalse);
      await tapKey(tester, 'onboarding-next');
      expect(progress.languageChosen, isTrue);
      expect(progress.language, AppLanguage.arabic);
      expect(find.byKey(const ValueKey('onboarding-welcome')), findsOneWidget);
    });

    testWidgets('التعديل من «حسابي» ما يعاودش لغة الشرح', (tester) async {
      await pumpApp(tester);
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('plan-edit')));
      await tapKey(tester, 'plan-edit');
      expect(find.byKey(const ValueKey('onboarding-language')), findsNothing);
      expect(find.byKey(const ValueKey('onboarding-goal')), findsOneWidget);
    });

    testWidgets('«حسابي»: لغة الشرح الحالية والتبديل', (tester) async {
      final progress = await pumpApp(tester);
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('language-change')));
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('language-tile')),
          matching: find.text('العربية'),
        ),
        findsOneWidget,
      );
      await tapKey(tester, 'language-change');
      expect(find.text('بأيّ لغة تريد الشرح؟'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('language-ar')));
      await tester.pumpAndSettle();
      // يتسكّر بعد الاختيار.
      expect(find.text('بأيّ لغة تريد الشرح؟'), findsNothing);
      expect(progress.languageChosen, isTrue);
    });

    testWidgets('الاتجاه يتبع اللغة: الفرنسية LTR في كل التبويبات', (
      tester,
    ) async {
      final progress = await pumpApp(tester);
      final shell = find.byType(Scaffold).first;
      expect(Directionality.of(tester.element(shell)), TextDirection.rtl);

      // الفرنسية مازالت ما كملتش: تتختار في وضع المطوّر برك.
      progress.developerMode = true;
      progress.setLanguage(AppLanguage.french);
      await tester.pumpAndSettle();
      expect(progress.language, AppLanguage.french);

      final fr = lookupAppLocalizations(const Locale('fr'));
      for (final tab in [fr.navLearn, fr.navExams, fr.navProfile, fr.navHome]) {
        await tester.tap(find.text(tab).last);
        await tester.pumpAndSettle();
        expect(
          Directionality.of(tester.element(find.byType(Scaffold).first)),
          TextDirection.ltr,
          reason: tab,
        );
        // ما فماش overflow ولا غلطة في البناء بالاتجاه الآخر.
        expect(tester.takeException(), isNull, reason: tab);
      }

      // كي يتطفى وضع المطوّر ترجع العربية.
      progress.developerMode = false;
      await tester.pumpAndSettle();
      expect(
        Directionality.of(tester.element(find.byType(Scaffold).first)),
        TextDirection.rtl,
      );
    });
  });
}
