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

/// [away]: قدّاش من نهار فات من آخر نهار تعلّم فيه (1 = البارح).
List<PlannedReminder> _reminders({
  StudyPlan? plan,
  int away = 1,
  int streak = 0,
  DateTime? now,
  AppLocalizations? l10n,
  ReminderSettings settings = const ReminderSettings(),
}) => planReminders(
  l10n: l10n ?? arL10n,
  plan: plan ?? _plan(18),
  now: now ?? _now,
  lastActive: Day.of(now ?? _now).addDays(-away),
  // السلسلة تعيش أوّل نهار غياب برك.
  streakOn: (day) =>
      day.daysSince(Day.of(now ?? _now).addDays(-away)) == 1 ? streak : 0,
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
    test('يكثرو مع الغياب: 1، 2، 3، ومن بعد أسبوع واحد في الجمعة', () {
      // الخميس 3/12؛ آخر نهار تعلّم فيه البارح، وكل الأيام دراسة.
      final r = _reminders(plan: _plan(14, 0, {...weekdays}));
      List<int> hours(int d) => [for (final t in _on(r, d)) t.hour];
      expect(hours(3), [14]);
      expect(hours(4), [14, 16]);
      expect(hours(5), [14, 16, 21]);
      expect(hours(9), [14, 16, 21]);
      // 8 أيام بعد 2/12: واحد كل أسبوع.
      final weekly = [
        for (final x in r)
          if (x.at.isAfter(DateTime(2026, 12, 10))) x.at,
      ];
      expect(weekly, [
        DateTime(2026, 12, 10, 14),
        DateTime(2026, 12, 17, 14),
        DateTime(2026, 12, 24, 14),
        DateTime(2026, 12, 31, 14),
      ]);
      expect(r.first.body, contains('«اليوم»'));
      expect(r[1].body, contains('«غداً»'));
    });

    test('أيام الدراسة برك، والعدد يتحسب عليهم', () {
      final r = _reminders();
      expect(r.where((x) => x.at.weekday >= 6), isEmpty);
      // الخميس 1، الجمعة 2، الاثنين 3.
      expect(_on(r, 3), hasLength(1));
      expect(_on(r, 4), hasLength(2));
      expect(_on(r, 7), hasLength(3));
    });

    test('تعلّم اليوم: الجاي غدوة، والوقت اللي فات ما يتجدولش', () {
      expect(_on(_reminders(away: 0), 3), isEmpty);
      expect(_on(_reminders(away: 0), 4), hasLength(1));
      expect(_on(_reminders(now: DateTime(2026, 12, 3, 19)), 3), isEmpty);
      // ثالث نهار غياب في 19:00: يبقاو زوز.
      expect(
        _on(
          _reminders(
            away: 3,
            now: DateTime(2026, 12, 3, 17),
            plan: _plan(16, 0, {...weekdays}),
          ),
          3,
        ),
        [DateTime(2026, 12, 3, 18), DateTime(2026, 12, 3, 21)],
      );
    });

    test('طوّل في الغياب وحلّ التطبيق: يقعد واحد في الجمعة', () {
      final r = _reminders(away: 20, plan: _plan(18, 0, {...weekdays}));
      expect(r.length, inInclusiveRange(4, 5));
      for (var i = 1; i < r.length; i++) {
        expect(r[i].at.difference(r[i - 1].at).inDays, 7);
      }
    });

    test('السلسلة: آخر تذكير في النهار عليها', () {
      final today = _reminders(streak: 5).where((r) => r.at.day == 3);
      expect(today.single.body, contains('5'));
    });

    test('أي وقت: 3 في النهار، ساعة بيناتهم، وحتى شي بين 22:00 و08:00', () {
      for (var h = 0; h < 24; h++) {
        for (final m in [0, 1, 30, 59]) {
          for (final away in [0, 1, 2, 5, 30]) {
            final r = _reminders(
              plan: _plan(h, m, {...weekdays}),
              streak: 5,
              away: away,
              now: DateTime(2026, 12, 3),
            );
            final reason = '$h:$m، غياب $away';
            expect(r, isNotEmpty);
            expect(r.map((x) => x.id).toSet(), hasLength(r.length));
            for (final (i, x) in r.indexed) {
              expect(x.at.hour, greaterThanOrEqualTo(reminderQuietEnd));
              // Android ينجم يأخّر ساعة: حتى معاها قبل 22:00.
              expect(
                x.at.hour * 60 + x.at.minute,
                lessThanOrEqualTo(reminderLatestHour * 60),
                reason: reason,
              );
              if (i > 0) {
                expect(
                  x.at.difference(r[i - 1].at),
                  greaterThanOrEqualTo(reminderGap),
                  reason: reason,
                );
              }
            }
            for (var d = 0; d < reminderDaysAhead; d++) {
              final date = DateTime(2026, 12, 3 + d);
              final count = r.where((x) => Day.of(x.at) == Day.of(date)).length;
              final n = away + d;
              if (n == 0) {
                expect(count, 0, reason: reason);
              } else if (n <= reminderDailyFor) {
                expect(count, n.clamp(1, 3), reason: '$reason، نهار $n');
              } else {
                expect(count, lessThanOrEqualTo(1), reason: reason);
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
    });

    test('الإعدادات: الكل، الدراسة، السلسلة', () {
      List<DateTime> today(ReminderSettings s) =>
          _on(_reminders(streak: 5, settings: s), 3);
      expect(
        _reminders(streak: 5, settings: const ReminderSettings(enabled: false)),
        isEmpty,
      );
      // السلسلة وحدها: في الليل، وما فماش كي ما فماش سلسلة.
      const streakOnly = ReminderSettings(study: false);
      expect(today(streakOnly), [DateTime(2026, 12, 3, 21)]);
      expect(_reminders(settings: streakOnly), isEmpty);
      final studyOnly = _reminders(
        streak: 5,
        settings: const ReminderSettings(streak: false),
      );
      expect(studyOnly.first.body, isNot(contains('5')));
    });

    test('الجمل تتبدّل بين الأيام، بالثلاث لغات، وبلا تخويف', () {
      final threats = RegExp(
        r'خطر|تفقد|تخسر|أنقذ|danger|perds|casse|sauve ta|\blose|break your|last chance',
        caseSensitive: false,
      );
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(locale);
        for (final (count, text) in [
          (7, l10n.studyReminder),
          (5, l10n.laterReminder),
          (5, l10n.comebackReminder),
          (5, l10n.eveningReminder),
          (4, l10n.weeklyReminder),
          (5, (int i, String w) => l10n.streakReminder(i, 'D', w)),
        ]) {
          final all = {for (var i = 0; i < count; i++) text(i, 'W')};
          expect(all, hasLength(count));
          for (final (title, body) in all) {
            expect(title, isNotEmpty);
            expect(body, contains('W'));
            expect('$title $body', isNot(contains(threats)));
          }
        }
        final r = _reminders(l10n: l10n, plan: _plan(18, 0, {...weekdays}));
        for (var i = 1; i < r.length; i++) {
          expect(r[i].title, isNot(r[i - 1].title));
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
