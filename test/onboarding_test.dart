import 'dart:math';

import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/placement.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/screens/placement/placement_screen.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:deutsch_master/widgets/step_layout.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Future<void> tapKey(WidgetTester tester, String key) =>
    tapVisible(tester, find.byKey(ValueKey(key)));

/// لغة الشرح ← الترحيب ← الهدف (الدراسة في النمسا) ← 30 دقيقة ← الأيام.
Future<void> fillPlan(WidgetTester tester) async {
  await tapKey(tester, 'onboarding-next'); // اللغة
  await tapKey(tester, 'onboarding-next'); // الترحيب
  await tapKey(tester, 'goal-study');
  // الدراسة تحتاج البلاد.
  expect(
    tester
        .widget<StepButton>(find.byKey(const ValueKey('onboarding-next')))
        .onPressed,
    isNull,
  );
  await tapKey(tester, 'country-austria');
  await tapKey(tester, 'onboarding-next');
  await tapKey(tester, 'minutes-30');
  await tapKey(tester, 'onboarding-next');
  await tapKey(tester, 'day-6');
  await tapKey(tester, 'onboarding-next');
}

void main() {
  group('StudyPlan', () {
    test('يتحفظ ويتقرا', () {
      const plan = StudyPlan(
        goal: StudyGoal.exam,
        examFormat: ExamFormat.goethe,
        dailyMinutes: 20,
        days: {3, 1},
        hour: 7,
        minute: 5,
      );
      final back = StudyPlan.fromJson(plan.toJson());
      expect(back.goal, StudyGoal.exam);
      expect(back.examFormat, ExamFormat.goethe);
      expect(back.country, isNull);
      expect(back.days, {1, 3});
      expect(back.timeLabel, '07:05');
      expect(arL10n.planGoal(back), 'امتحان Goethe');
      expect(arL10n.planDays(back), 'الاثنين، الأربعاء');
    });

    test('الطالب القديم (عندو دروس) ما يتعاودش عليه', () async {
      final progress = await makeController({
        'progress.completed_lessons': ['a0-01-alphabet'],
      }, false);
      expect(progress.studyPlan, isNull);
      expect(progress.onboardingDone, isTrue);
      final fresh = await makeController(const {}, false);
      expect(fresh.onboardingDone, isFalse);
    });
  });

  group('الواجهة', () {
    testWidgets('البداية ← A0: الاختيارات تتحفظ والتبويبات تظهر', (
      tester,
    ) async {
      final progress = await pumpApp(tester, const {}, false);
      expect(find.byKey(const ValueKey('onboarding-language')), findsOneWidget);
      await fillPlan(tester);
      await tapKey(tester, 'placement-beginner');

      final plan = progress.studyPlan!;
      expect(plan.goal, StudyGoal.study);
      expect(plan.country, StudyCountry.austria);
      expect(plan.dailyMinutes, 30);
      expect(plan.days, {1, 2, 3, 4, 5, 6});
      expect(progress.placementSkipped, isTrue);
      expect(find.text('تعلّم'), findsOneWidget);
      // ما يتعرضش عليه الاختبار في الرئيسية، خاطر قرّر.
      expect(find.byKey(const ValueKey('placement-offer')), findsNothing);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(arL10n.planGoal(reloaded.studyPlan!), 'الدراسة في النمسا');
    });

    testWidgets('الاسم اختياري: يتحفظ على الهاتف وما يتزامنش', (tester) async {
      final progress = await pumpApp(tester, const {}, false);
      await tapKey(tester, 'onboarding-next'); // اللغة
      final field = find.byKey(const ValueKey('student-name'));
      await tester.ensureVisible(field);
      await tester.enterText(field, '  Lina   B ');
      await tester.pumpAndSettle();
      await tapKey(tester, 'onboarding-next');
      expect(progress.studentName, 'Lina B');
      for (final part in SyncPart.values) {
        expect('${progress.store.exportPart(part)}', isNot(contains('Lina')));
      }
    });

    testWidgets('بلا اسم: البداية تكمّل عادي، والاسم يتزاد من «حسابي»', (
      tester,
    ) async {
      final progress = await pumpApp(tester, const {}, false);
      await fillPlan(tester);
      await tapKey(tester, 'placement-beginner');
      expect(progress.studentName, isNull);

      await tester.tap(find.text(arL10n.navProfile));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('name-tile')));
      await tapKey(tester, 'name-tile');
      await tester.enterText(
        find.byKey(const ValueKey('student-name')),
        'لينا',
      );
      await tapKey(tester, 'name-save');
      expect(progress.studentName, 'لينا');
      expect(find.text('لينا'), findsOneWidget);

      await tapKey(tester, 'name-tile');
      await tester.enterText(find.byKey(const ValueKey('student-name')), ' ');
      await tapKey(tester, 'name-save');
      expect(progress.studentName, isNull);
    });

    testWidgets('إذن الإشعارات ما يتطلبش في البداية (أوّل فتحة)', (
      tester,
    ) async {
      final progress = await pumpApp(tester, const {}, false);
      final reminders = progress.reminders as NoReminders;
      // اللغة، الترحيب، الهدف، الوقت اليومي: ما يتطلبش.
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'goal-travel');
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'minutes-20');
      await tapKey(tester, 'onboarding-next');
      expect(find.byKey(const ValueKey('onboarding-schedule')), findsOneWidget);
      expect(find.textContaining('5 من'), findsOneWidget);
      await tapKey(tester, 'onboarding-next');
      expect(find.byKey(const ValueKey('placement-start')), findsOneWidget);
      await tapKey(tester, 'placement-beginner');
      expect(reminders.permissionRequests, 0);
    });

    testWidgets('البداية ← اختبار تحديد المستوى إجباري حتى النتيجة', (
      tester,
    ) async {
      PlacementScreen.createRandom = () => Random(5);
      ExamScreen.createSpeaker = FakeSpeaker.new;
      addTearDown(() {
        PlacementScreen.createRandom = Random.new;
        ExamScreen.createSpeaker = TtsSpeaker.new;
      });
      final progress = await pumpApp(tester, const {}, false);
      await fillPlan(tester);
      expect(find.byKey(const ValueKey('placement-start')), findsOneWidget);
      expect(progress.onboardingDone, isTrue);
      expect(progress.placementSkipped, isFalse);
      // ما فماش رجوع ولا تبويبات: الاختبار ولا «أنا مبتدئ تماماً».
      expect(find.byType(AppNavBar), findsNothing);
      expect(find.byType(BackButton), findsNothing);
      expect(find.text('أنا مبتدئ تماماً'), findsOneWidget);

      // سكّر التطبيق وعاود حلّو: مازال يلزمو.
      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.placementRequired, isTrue);

      await tapKey(tester, 'placement-start');
      for (var i = 0; i < placementQuestionCount; i++) {
        await tapKey(tester, 'placement-o0');
        await tapKey(tester, 'placement-next');
      }
      // النتيجة تتعرض قبل ما يدخل.
      expect(find.byKey(const ValueKey('placement-level')), findsOneWidget);
      expect(find.byType(AppNavBar), findsNothing);
      await tapKey(tester, 'placement-done');
      expect(find.byType(AppNavBar), findsOneWidget);
      expect(progress.currentLevel.code, progress.placementResult!.levelCode);
    });

    test('طالب بدا يتعلّم قبل: الاختبار ما يوقّفوش', () async {
      final c = await makeController(undecidedPlacement);
      expect(c.placementRequired, isFalse);
    });

    testWidgets('التعديل من «حسابي»', (tester) async {
      final progress = await pumpApp(tester);
      await tester.tap(find.text('حسابي'));
      await tester.pumpAndSettle();
      await scrollTo(tester, find.byKey(const ValueKey('plan-edit')));
      expect(find.byKey(const ValueKey('plan-tile')), findsOneWidget);
      await tapKey(tester, 'plan-edit');
      await tapKey(tester, 'goal-travel');
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'minutes-60');
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'onboarding-next'); // حفظ
      expect(progress.studyPlan!.goal, StudyGoal.travel);
      expect(progress.studyPlan!.dailyMinutes, 60);
      await scrollTo(tester, find.byKey(const ValueKey('plan-tile')));
      expect(find.byKey(const ValueKey('plan-tile')), findsOneWidget);
      expect(find.textContaining('60 دقيقة'), findsOneWidget);
    });
  });
}
