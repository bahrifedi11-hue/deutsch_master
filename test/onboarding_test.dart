import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/state/progress_controller.dart';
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
      await tapKey(tester, 'onboarding-a0');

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

    testWidgets('إذن الإشعارات يتطلب في الخطوة 5، بعد اختيار الوقت', (
      tester,
    ) async {
      final progress = await pumpApp(tester, const {}, false);
      final reminders = progress.reminders as NoReminders;
      // اللغة، الترحيب، الهدف، الوقت اليومي: ما يتطلبش.
      await tapKey(tester, 'onboarding-next');
      await tapKey(tester, 'onboarding-next');
      expect(reminders.permissionRequests, 0);
      await tapKey(tester, 'goal-travel');
      await tapKey(tester, 'onboarding-next');
      expect(reminders.permissionRequests, 0);
      await tapKey(tester, 'minutes-20');
      await tapKey(tester, 'onboarding-next');
      // الخطوة 5: الأيام والوقت. الإذن ما يتطلبش قبل ما يكمّلها.
      expect(find.byKey(const ValueKey('onboarding-schedule')), findsOneWidget);
      expect(find.textContaining('5 من'), findsOneWidget);
      expect(reminders.permissionRequests, 0);
      await tapKey(tester, 'onboarding-next');
      expect(reminders.permissionRequests, 1);
      expect(find.byKey(const ValueKey('onboarding-start')), findsOneWidget);
      await tapKey(tester, 'onboarding-a0');
      expect(reminders.permissionRequests, 1);
    });

    testWidgets('البداية ← اختبار تحديد المستوى', (tester) async {
      final progress = await pumpApp(tester, const {}, false);
      await fillPlan(tester);
      await tapKey(tester, 'onboarding-placement');
      expect(find.byKey(const ValueKey('placement-start')), findsOneWidget);
      expect(progress.onboardingDone, isTrue);
      expect(progress.placementSkipped, isFalse);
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
