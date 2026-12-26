import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/reminder_plan.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/services/reminders.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String key) => find.byKey(ValueKey(key));

StudyPlan _plan(
  int hour, [
  int minute = 0,
  Set<int> days = const {1, 2, 3, 4, 5},
]) => StudyPlan(
  goal: StudyGoal.learning,
  dailyMinutes: 20,
  days: days,
  hour: hour,
  minute: minute,
);

/// الخميس 3/12 الساعة 12.
final _now = DateTime(2026, 12, 3, 12);

List<PlannedReminder> _reminders({
  StudyPlan? plan,
  bool activeToday = false,
  int streak = 0,
  DateTime? now,
  AppLocalizations? l10n,
  ReminderSettings settings = const ReminderSettings(),
}) => planReminders(
  l10n: l10n ?? arL10n,
  plan: plan ?? _plan(18),
  now: now ?? _now,
  activeToday: activeToday,
  streak: streak,
  waitingToday: 'ينتظرك درس «اليوم».',
  waitingLater: 'ينتظرك درس «غداً».',
  settings: settings,
);

List<DateTime> _on(List<PlannedReminder> all, int day) => [
  for (final r in all)
    if (r.at.day == day) r.at,
];

/// كمّل أوّل درس، والهاتف ما يسمحش بالإشعارات.
Future<(ProgressController, NoReminders)> _pumpBlocked(
  WidgetTester tester, {
  bool lesson = true,
  bool grants = true,
}) async {
  final c = await pumpApp(tester, {
    if (lesson) 'progress.completed_lessons': [a0Alphabet.id],
  });
  final phone = c.reminders as NoReminders
    ..allowed = false
    ..grants = grants;
  await c.refreshReminders();
  await tester.pumpAndSettle();
  return (c, phone);
}

Future<void> _openTile(WidgetTester tester) async {
  await tester.tap(find.text(arL10n.navProfile));
  await tester.pumpAndSettle();
  await scrollTo(tester, _key('notifications-tile'));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('planReminders', () {
    test('في وقت الدراسة وبعد ساعتين، أيام الدراسة برك', () {
      final r = _reminders();
      expect(r[0].at, DateTime(2026, 12, 3, 18));
      expect(r[1].at, DateTime(2026, 12, 3, 20));
      expect(r[0].body, contains('«اليوم»'));
      expect(r[2].body, contains('«غداً»'));
      expect(r.where((x) => x.at.weekday >= 6), isEmpty);
      expect(r, hasLength(10));
    });

    test('النشاط اليوم يلغي تذكيرات اليوم، والوقت اللي فات ما يتجدولش', () {
      expect(_on(_reminders(activeToday: true), 3), isEmpty);
      final evening = _reminders(now: DateTime(2026, 12, 3, 19));
      expect(evening.first.at, DateTime(2026, 12, 3, 20));
    });

    test('السلسلة في الليل: اليوم كان ما تعلّمش، وإلا غدوة', () {
      final today = _reminders(streak: 5).where((r) => r.at.day == 3);
      expect(today.last.at, DateTime(2026, 12, 3, 21));
      expect(today.last.body, contains('5'));
      final tomorrow = _reminders(activeToday: true, streak: 5);
      expect(_on(tomorrow, 3), isEmpty);
      expect(_on(tomorrow, 4).last, DateTime(2026, 12, 4, 21));
      // نهار بلا دراسة: السلسلة برك.
      final weekend = _reminders(streak: 5, now: DateTime(2026, 12, 5, 12));
      expect(_on(weekend, 5), [DateTime(2026, 12, 5, 21)]);
    });

    test('أي وقت: 3 في النهار، ساعة بيناتهم، وحتى شي بين 22:00 و08:00', () {
      for (var h = 0; h < 24; h++) {
        for (final m in [0, 1, 30, 59]) {
          for (final active in [false, true]) {
            final r = _reminders(
              plan: _plan(h, m, {...weekdays}),
              streak: 5,
              activeToday: active,
              now: DateTime(2026, 12, 3),
            );
            final reason = '$h:$m';
            expect(r.map((x) => x.id).toSet(), hasLength(r.length));
            for (var day = active ? 4 : 3; day < 10; day++) {
              final times = _on(r, day);
              expect(times.length, inInclusiveRange(1, 3), reason: reason);
              for (final (i, t) in times.indexed) {
                expect(t.hour, greaterThanOrEqualTo(reminderQuietEnd));
                // Android ينجم يأخّر ساعة: حتى معاها قبل 22:00.
                final latest = t.add(const Duration(hours: 1));
                expect(
                  latest.isAfter(DateTime(2026, 12, day, reminderQuietStart)),
                  isFalse,
                  reason: reason,
                );
                if (i > 0) {
                  expect(
                    t.difference(times[i - 1]),
                    greaterThanOrEqualTo(const Duration(hours: 1)),
                    reason: reason,
                  );
                }
              }
            }
          }
        }
      }
    });

    test('وقت دراسة في الليل يتحوّل لأقرب وقت مسموح', () {
      expect(reminderTimeLabel(_plan(23)), '21:00');
      expect(reminderTimeLabel(_plan(6, 30)), '08:00');
      expect(reminderTimeLabel(_plan(0, 15)), '08:00');
      expect(reminderTimeLabel(_plan(20, 45)), '20:45');
      // قريب من تنبيه السلسلة: تنبيه واحد برك.
      expect(_on(_reminders(plan: _plan(20, 45), streak: 3), 3), [
        DateTime(2026, 12, 3, 20, 45),
      ]);
    });

    test('الإعدادات: الكل، الدراسة، السلسلة', () {
      List<DateTime> today(ReminderSettings s) =>
          _on(_reminders(streak: 5, settings: s), 3);
      expect(
        _reminders(streak: 5, settings: const ReminderSettings(enabled: false)),
        isEmpty,
      );
      expect(today(const ReminderSettings(study: false)), [
        DateTime(2026, 12, 3, 21),
      ]);
      expect(today(const ReminderSettings(streak: false)), [
        DateTime(2026, 12, 3, 18),
        DateTime(2026, 12, 3, 20),
      ]);
    });

    test('الجملة تتبدّل كل نهار، بالثلاث لغات، وثابتة لنفس النهار', () {
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(locale);
        final r = _reminders(l10n: l10n, plan: _plan(18, 0, {...weekdays}));
        String text(PlannedReminder x) => '${x.title} ${x.body}';
        final study = [
          for (final x in r)
            if (x.at.hour == 18) text(x),
        ];
        final later = [
          for (final x in r)
            if (x.at.hour == 20) text(x),
        ];
        expect(study.toSet(), hasLength(7));
        for (var i = 1; i < later.length; i++) {
          expect(later[i], isNot(later[i - 1]));
        }
        final streak = {
          for (var i = 0; i < 5; i++) l10n.streakReminder(i, 'D', 'W'),
        };
        expect(streak, hasLength(5));
        for (final (title, body) in streak) {
          expect(title, isNotEmpty);
          expect(body, allOf(contains('D'), contains('W')));
        }
      }
      expect(
        _reminders().first.title,
        _reminders(now: DateTime(2026, 12, 3, 9)).first.title,
      );
    });
  });

  group('ProgressController', () {
    test('الإعدادات تتحفظ وتعاود الجدولة، وما تتزامنش', () async {
      final c = await makeController();
      final phone = c.reminders as NoReminders;
      var saved = 0;
      c.addListener(() => saved++);
      await c.setReminderSettings(const ReminderSettings(enabled: false));
      expect(saved, greaterThan(0));
      expect(phone.last, isEmpty);
      final again = await ProgressController.load(clock: testClock);
      expect(again.reminderSettings.enabled, isFalse);
      expect(again.reminderSettings.streak, isTrue);
      await c.setReminderSettings(const ReminderSettings());
      expect(phone.last, isNotEmpty);
      expect(Day.of(phone.last.first.at), Day.of(testNow));
    });
  });

  group('الواجهة', () {
    testWidgets('الاقتراح: موش قبل أوّل درس، والنافذة بعد «نعم» برك', (
      tester,
    ) async {
      final (_, before) = await _pumpBlocked(tester, lesson: false);
      expect(_key('notifications-offer'), findsNothing);
      expect(before.permissionRequests, 0);

      final (c, phone) = await _pumpBlocked(tester);
      await scrollTo(tester, _key('notifications-offer'));
      expect(phone.permissionRequests, 0);
      await tapVisible(tester, _key('notifications-offer-accept'));
      expect(phone.permissionRequests, 1);
      expect(c.remindersAllowed, isTrue);
      expect(_key('notifications-offer'), findsNothing);
    });

    testWidgets('«لاحقاً»: بلا نافذة، وما يتعاودش', (tester) async {
      final (_, phone) = await _pumpBlocked(tester);
      await tapVisible(tester, _key('notifications-offer-later'));
      expect(_key('notifications-offer'), findsNothing);
      expect(phone.permissionRequests, 0);
      final again = await ProgressController.load(clock: testClock);
      (again.reminders as NoReminders).allowed = false;
      await again.refreshReminders();
      expect(again.remindersAllowed, isFalse);
      expect(again.offersReminders, isFalse);
    });

    testWidgets('«حسابي»: الإطفاء، والنوع', (tester) async {
      final c = await pumpApp(tester);
      final phone = c.reminders as NoReminders;
      await _openTile(tester);
      expect(_key('notifications-shifted'), findsNothing);
      await tapVisible(tester, _key('notifications-study'));
      expect(c.reminderSettings.study, isFalse);
      await tapVisible(tester, _key('notifications-enabled'));
      expect(c.reminderSettings.enabled, isFalse);
      expect(phone.last, isEmpty);
      expect(_key('notifications-streak'), findsNothing);
      await tapVisible(tester, _key('notifications-enabled'));
      expect(c.reminderSettings.enabled, isTrue);
      expect(phone.permissionRequests, 0, reason: 'مسموحة من قبل');
    });

    testWidgets('«حسابي»: الإذن مرفوض، والحلّ في إعدادات الهاتف', (
      tester,
    ) async {
      final (c, phone) = await _pumpBlocked(tester, grants: false);
      await _openTile(tester);
      expect(_key('notifications-blocked'), findsOneWidget);
      await tapVisible(tester, _key('notifications-allow'));
      expect(phone.permissionRequests, 1);
      expect(find.text(arL10n.notificationsOpenSettings), findsOneWidget);
      await tapVisible(tester, _key('notifications-allow'));
      expect(phone.settingsOpened, 1);
      // سمح بيها في الإعدادات ورجع للتطبيق.
      phone.allowed = true;
      for (final s in [
        AppLifecycleState.inactive,
        AppLifecycleState.hidden,
        AppLifecycleState.paused,
        AppLifecycleState.hidden,
        AppLifecycleState.inactive,
        AppLifecycleState.resumed,
      ]) {
        tester.binding.handleAppLifecycleStateChanged(s);
      }
      await tester.pumpAndSettle();
      expect(c.remindersAllowed, isTrue);
      expect(_key('notifications-blocked'), findsNothing);
    });

    testWidgets('تبديل الوقت: صفحة وحدة، والوقت المتأخّر يتفسّر', (
      tester,
    ) async {
      final c = await pumpApp(tester, {
        'onboarding.plan':
            '{"goal":"travel","minutes":30,"days":[1,2],"time":"23:00"}',
      });
      await _openTile(tester);
      expect(_key('notifications-shifted'), findsOneWidget);
      await tapVisible(tester, _key('notifications-time'));
      expect(_key('onboarding-schedule'), findsOneWidget);
      await tapVisible(tester, _key('day-6'));
      await tapVisible(tester, _key('onboarding-next'));
      expect(c.studyPlan!.days, {1, 2, 6});
      expect(c.studyPlan!.goal, StudyGoal.travel);
      expect(c.studyPlan!.dailyMinutes, 30);
      expect(_key('notifications-tile'), findsOneWidget);
    });
  });
}
