// مهمّة جديدة في النهار لكل مهارة: العدد، الغياب، تبديل الساعة، المزامنة،
// وضع المطوّر، والشاشات.
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/daily_tasks.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/progress_merge.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/models/study_plan.dart';
import 'package:deutsch_master/models/writing.dart';
import 'package:deutsch_master/screens/conversation/conversation_list_screen.dart';
import 'package:deutsch_master/screens/reading/reading_list_screen.dart';
import 'package:deutsch_master/screens/writing/writing_list_screen.dart';
import 'package:deutsch_master/services/device_clock.dart';
import 'package:deutsch_master/widgets/app_nav_bar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers.dart';

Finder _key(String key) => find.byKey(ValueKey(key));

class _Device implements DeviceClock {
  DeviceTime? time;

  @override
  Future<DeviceTime?> read() async => time;
}

void _days(int n) => testNow = testNow.add(Duration(days: n));

const _placed = {'placement.level': 'A1'};
final _a1 = [
  for (final t in ConversationCatalog.all)
    if (t.hasLevel('A1')) t,
];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('dailyAvailable', () {
    final d = Day(2026, 12, 3);
    int open(int today, [List<int> done = const []]) => dailyAvailable(
      today: d.addDays(today),
      start: d,
      done: [for (final n in done) d.addDays(n)],
    );

    test('وحدة في النهار، وزوز على الأكثر مهما طال الغياب', () {
      expect(open(0), 1);
      expect(open(0, [0]), 0);
      expect(open(1, [0]), 1);
      expect(open(1), 2);
      expect(open(60), 2);
      expect(open(60, [60]), 1);
      expect(open(60, [60, 60]), 0);
      expect(open(61, [60, 60]), 1);
    });

    test('كل نهار: ما ينجمش يكمّل أكثر من الأيام + 1', () {
      final done = <int>[];
      for (var day = 0; day < 30; day++) {
        for (var i = open(day, done); i > 0; i--) {
          done.add(day);
        }
      }
      expect(done, hasLength(30));
    });

    test('إكمال قديم بلا حدّ في نفس النهار: غدوة وحدة جديدة', () {
      expect(open(0, [0, 0, 0, 0]), 0);
      expect(open(1, [0, 0, 0, 0]), 1);
    });

    test('ساعة تقدّمت ورجعت: تستنّى حتى يفوت اليوم هاذاك', () {
      expect(open(1, [0, 5, 5]), 0);
      expect(open(5, [0, 5, 5]), 0);
      expect(open(6, [0, 5, 5]), 1);
    });
  });

  group('clockAhead', () {
    final wall = DateTime(2026, 12, 3, 12);
    final anchor = ClockAnchor(
      wall: wall,
      elapsed: const Duration(hours: 10),
      boot: 4,
    );
    DeviceTime device(int hours, {int boot = 4, DateTime? network}) =>
        DeviceTime(
          network: network,
          elapsed: Duration(hours: hours),
          boot: boot,
        );

    test('الوقت الداخلي يكشف التقديم، والأيام الحقيقية تتعدّى', () {
      expect(
        clockAhead(wall.add(const Duration(days: 2)), device(11), anchor),
        const Duration(hours: 47),
      );
      expect(
        clockAhead(wall.add(const Duration(days: 2)), device(58), anchor),
        Duration.zero,
      );
      expect(clockAhead(wall, device(12), anchor), Duration.zero);
    });

    test('بعد إعادة التشغيل ما نعرفوش؛ وقت الشبكة يكفي وحدو', () {
      final later = wall.add(const Duration(days: 3));
      expect(clockAhead(later, device(1, boot: 5), anchor), Duration.zero);
      expect(
        clockAhead(later, device(1, boot: 5, network: wall), null),
        const Duration(days: 3),
      );
    });

    test('الحفظ والقراءة', () {
      expect('${ClockAnchor.tryParse('$anchor')}', '$anchor');
      expect(ClockAnchor.tryParse(null), isNull);
      expect(ClockAnchor.tryParse('x|1'), isNull);
    });
  });

  group('ProgressController', () {
    test('المحادثة: وحدة، ومن بعد غدوة؛ المكتمل يتعاود', () async {
      final c = await makeController(_placed);
      expect(c.dailyConversations('A1').today, [_a1.first]);
      await c.completeConversation(_a1.first, 'A1');
      var tasks = c.dailyConversations('A1');
      expect(tasks.today, isEmpty);
      expect(tasks.done, [_a1.first]);
      expect(tasks.remaining, _a1.length - 1);
      // المعاودة ما تاكلش من الحصّة.
      _days(1);
      await c.completeConversation(_a1.first, 'A1');
      expect(c.dailyConversations('A1').today, [_a1[1]]);
      _days(10);
      tasks = c.dailyConversations('A1');
      expect(tasks.today, [_a1[1], _a1[2]]);
    });

    test('كل مهارة وحدها، والمستويات مع بعضهم', () async {
      final c = await makeController({'placement.level': 'A2'});
      await c.completeConversation(_a1.first, 'A1');
      expect(c.dailyConversations('A2').today, isEmpty);
      expect(c.dailyWriting('A2').today, hasLength(1));
      expect(c.dailyWriting('A1').today, hasLength(1));
    });

    test('الكتابة: A1 استمارة ورسالة، ومن A2 وحدة والأجزاء تتداول', () async {
      final c = await makeController(_placed);
      final set = c.dailyWriting('A1').today.single;
      expect(
        [for (final (p, _) in set) p.kind],
        [WritingKind.form, WritingKind.message],
      );
      await c.completeWriting(set.first.$2);
      expect(c.dailyWriting('A1').today, hasLength(1), reason: 'نصف النهار');
      await c.completeWriting(set.last.$2);
      expect(c.dailyWriting('A1').today, isEmpty);
      for (final code in writingLevels.skip(1)) {
        final parts = c.writingParts(code);
        final sets = dailyWritingSets(parts);
        expect(sets.every((s) => s.length == 1), isTrue);
        expect(
          [for (final s in sets.take(parts.length)) s.single.$1.number],
          [for (final p in parts) p.number],
        );
        expect(
          sets,
          hasLength(parts.fold<int>(0, (n, p) => n + p.units.length)),
        );
      }
    });

    test('القراءة: الدرس والنهار الزوز، والنص المجرَّب يقعد مفتوح', () async {
      final c = await makeController();
      final level = Course.levels.first;
      final [first, second, ...] = level.readings;
      expect(c.dailyReadings(level).today, isEmpty);
      await c.completeAllLessons('A0');
      expect(c.dailyReadings(level).today, [first]);
      expect(c.isReadingOpen(second), isFalse);
      // رسب: النص يقعد مفتوح، والجديد غدوة.
      await c.recordReading(first, const ReadingResult(quizPercent: 20));
      expect(c.isReadingOpen(first), isTrue);
      expect(c.isReadingOpen(second), isFalse);
      _days(1);
      expect(c.isReadingOpen(second), isTrue);
    });

    test('وضع المطوّر: الكل مفتوح، وكي يتطفى يرجع الحدّ', () async {
      final c = await makeController(_placed);
      c.developerMode = true;
      expect(c.dailyConversations('A1').today, hasLength(_a1.length));
      expect(c.dailyWriting('B1').upcoming, isEmpty);
      expect(c.isReadingOpen(Course.levels[2].readings.last), isTrue);
      c.developerMode = false;
      expect(c.dailyConversations('A1').today, hasLength(1));
    });

    test('تقديم ساعة الهاتف ما يفتح شي', () async {
      final c = await makeController(_placed);
      final device = _Device()
        ..time = const DeviceTime(elapsed: Duration(hours: 1), boot: 1);
      c.deviceClock = device;
      await c.refreshClock();
      await c.completeConversation(_a1.first, 'A1');
      _days(3);
      device.time = const DeviceTime(elapsed: Duration(hours: 2), boot: 1);
      await c.refreshClock();
      expect(c.dailyConversations('A1').today, isEmpty);
      // نفس الأيام فاتت بالحق.
      device.time = const DeviceTime(elapsed: Duration(hours: 73), boot: 1);
      await c.refreshClock();
      expect(c.dailyConversations('A1').today, hasLength(2));
    });

    test('أيام القراءة وأيام الدراسة تتزامن', () async {
      final c = await makeController();
      await c.recordReading(
        Course.levels.first.readings.first,
        const ReadingResult(quizPercent: 100, readAloudSkipped: true),
      );
      await c.saveStudyPlan(
        const StudyPlan(
          goal: StudyGoal.learning,
          dailyMinutes: 20,
          days: {1, 2},
          hour: 18,
          minute: 0,
        ),
      );
      final core = c.store.exportPart(SyncPart.core);
      expect(core['readingDone'], {'a0-reading-01': '2026-12-03'});
      final merged = mergeProgress(
        SyncPart.core,
        base: null,
        local: const {},
        remote: core,
      );
      final other = await makeController();
      await other.applySynced(SyncPart.core, merged);
      expect(other.store.loadReadingDone(), core['readingDone']);
      expect(other.store.loadMotivation().studyDays, {
        '2026-12-02': [1, 2, 3, 4, 5],
        '2026-12-03': [1, 2],
      });
    });
  });

  group('الشاشات', () {
    testWidgets('المحادثة: مهمّة اليوم، القادمة مقفولة، ومن بعد غداً', (
      tester,
    ) async {
      final c = await pumpApp(tester, _placed);
      final context = tester.element(find.byType(AppNavBar));
      ConversationListScreen.open(context, 'A1').ignore();
      await tester.pumpAndSettle();
      expect(find.text('مهمّة اليوم'), findsOneWidget);
      expect(find.text('المتبقّي: ${_a1.length}'), findsOneWidget);
      expect(find.text(arL10n.dailyOpensTomorrow), findsOneWidget);
      await tapVisible(tester, _key('topic-${_a1[1].id}'));
      expect(_key('conversation-dialogue'), findsNothing);

      await c.completeConversation(_a1.first, 'A1');
      await tester.pumpAndSettle();
      expect(_key('daily-today'), findsNothing);
      expect(_key('daily-tomorrow'), findsOneWidget);
      expect(find.text('المتبقّي: ${_a1.length - 1}'), findsOneWidget);
    });

    testWidgets('الكتابة والقراءة بنفس الشكل', (tester) async {
      final c = await pumpApp(tester, _placed);
      final context = tester.element(find.byType(AppNavBar));
      WritingListScreen.open(context, 'A1').ignore();
      await tester.pumpAndSettle();
      expect(_key('daily-today'), findsOneWidget);
      expect(_key('writing-schreiben-a1-1-01'), findsOneWidget);
      expect(_key('writing-schreiben-a1-2-01'), findsOneWidget);
      Navigator.of(context).pop();
      await tester.pumpAndSettle();

      final a1 = c.levelDefinitions[1];
      ReadingListScreen.open(context, a1).ignore();
      await tester.pumpAndSettle();
      expect(_key('daily-today'), findsNothing);
      expect(_key('daily-tomorrow'), findsNothing, reason: 'يستنّى الدرس');
      expect(find.text(arL10n.readingAfterLesson(2)), findsWidgets);
      await c.completeAllLessons('A1');
      await tester.pumpAndSettle();
      expect(_key('daily-today'), findsOneWidget);
    });
  });
}
