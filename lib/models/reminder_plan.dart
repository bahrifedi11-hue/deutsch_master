/// تذكيرات الدراسة: الإعدادات، وحساب شنوّة يتبعث ووقتاش. الجدولة على
/// الهاتف في `lib/services/reminders.dart`.
library;

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import 'day.dart';
import 'study_plan.dart';

/// تذكير في وقت معيّن.
class PlannedReminder {
  const PlannedReminder({
    required this.id,
    required this.at,
    required this.title,
    required this.body,
  });

  final int id;
  final DateTime at;
  final String title;
  final String body;

  @override
  String toString() => '$at $title: $body';
}

/// قناة الإشعارات (Android): الاسم والوصف في إعدادات الهاتف، بلغة الشرح.
class ReminderChannel {
  const ReminderChannel({required this.name, required this.description});

  final String name;
  final String description;
}

/// اختيارات الطالب في «حسابي» ← «الإشعارات». على الهاتف هذا برك (الإذن
/// كذلك متاع الهاتف)، فما تتزامنش.
class ReminderSettings {
  const ReminderSettings({
    this.enabled = true,
    this.study = true,
    this.streak = true,
  });

  factory ReminderSettings.fromJson(Map<String, Object?> json) =>
      ReminderSettings(
        enabled: json['enabled'] != false,
        study: json['study'] != false,
        streak: json['streak'] != false,
      );

  /// الإشعارات الكل.
  final bool enabled;

  /// في وقت الدراسة، والتذكير الثاني.
  final bool study;

  /// تنبيه السلسلة في الليل.
  final bool streak;

  ReminderSettings copyWith({bool? enabled, bool? study, bool? streak}) =>
      ReminderSettings(
        enabled: enabled ?? this.enabled,
        study: study ?? this.study,
        streak: streak ?? this.streak,
      );

  Map<String, Object?> toJson() => {
    'enabled': enabled,
    'study': study,
    'streak': streak,
  };
}

/// كم يوم نجدولو التذكيرات قدّام (تتعاود جدولتها كي يحلّ التطبيق): فيهم
/// التذكيرات الأسبوعية للطالب اللي طوّل في الغياب.
const reminderDaysAhead = 35;

/// بعد هالأيام من الغياب التذكيرات تقلّ لواحد في الأسبوع.
const reminderDailyFor = 7;

/// أقصى عدد في النهار.
const reminderMaxPerDay = 3;

/// أقلّ مدّة بين زوز تذكيرات.
const reminderGap = Duration(hours: 1);

/// التذكير الثاني بعد وقت الدراسة كان ما تعلّمش.
const reminderSecondDelay = Duration(hours: 2);

/// ما يوصل حتى إشعار من [reminderQuietStart] حتى [reminderQuietEnd].
const reminderQuietStart = 22;
const reminderQuietEnd = 8;

/// آخر ساعة نجدولو فيها، وهي ساعة تنبيه السلسلة. التوقيت تقريبي
/// (`inexactAllowWhileIdle`) وAndroid ينجم يأخّر حتى ساعة: 21:00 توصل قبل
/// [reminderQuietStart].
const reminderLatestHour = reminderQuietStart - 1;

/// وقت تذكير الدراسة: الوقت اللي اختارو الطالب، ولا أقرب وقت مسموح في نفس
/// اليوم (23:00 ← 21:00، 06:30 ← 08:00).
(int, int) reminderTime(StudyPlan plan) => switch (plan.hour) {
  < reminderQuietEnd => (reminderQuietEnd, 0),
  >= reminderLatestHour => (reminderLatestHour, 0),
  _ => (plan.hour, plan.minute),
};

/// `08:00`.
String reminderTimeLabel(StudyPlan plan) {
  final (h, m) = reminderTime(plan);
  return '${'$h'.padLeft(2, '0')}:${'$m'.padLeft(2, '0')}';
}

/// أوقات تذكيرات نهار، [count] على الأكثر: وقت الدراسة، بعدو بساعتين، وفي
/// [reminderLatestHour]. كي وقت الدراسة في الليل وما يبقاش بلاصة بعدو،
/// نكمّلو العدد بأوقات قبلو.
List<DateTime> _reminderTimes(DateTime first, int count) {
  final day = DateTime(first.year, first.month, first.day);
  final earliest = day.add(const Duration(hours: reminderQuietEnd));
  final latest = day.add(const Duration(hours: reminderLatestHour));
  final times = [first];
  for (final t in [
    first.add(reminderSecondDelay),
    latest,
    first.subtract(reminderSecondDelay),
    first.subtract(reminderSecondDelay * 2),
  ]) {
    if (times.length == count) break;
    if (t.isBefore(earliest) || t.isAfter(latest)) continue;
    if (times.any((x) => x.difference(t).abs() < reminderGap)) continue;
    times.add(t);
  }
  return times..sort();
}

/// التذكيرات في الأيام الجاية حسب [plan] و[settings]، كان الطالب ما يرجعش.
/// كي يتعلّم، تتعاود الجدولة من الأوّل.
///
/// أيام الدراسة برك، والعدد يكثر مع الغياب من بعد [lastActive]: أوّل نهار
/// واحد، الثاني زوز، ومن الثالث [reminderMaxPerDay]. بعد [reminderDailyFor]
/// أيام: واحد في الأسبوع. كي عندو سلسلة (يومين على الأقل، [streakOn]) آخر
/// تذكير في النهار عليها.
///
/// كل تذكير يقول شنوّة يستنّاه ([waitingToday] اليوم، [waitingLater] من
/// بعد)، والجملة تتبدّل كل نهار.
List<PlannedReminder> planReminders({
  required AppLocalizations l10n,
  required StudyPlan plan,
  required DateTime now,
  required Day? lastActive,
  required int Function(Day day) streakOn,
  required String waitingToday,
  required String waitingLater,
  ReminderSettings settings = const ReminderSettings(),
}) {
  if (!settings.enabled || (!settings.study && !settings.streak)) {
    return const [];
  }
  final (hour, minute) = reminderTime(plan);
  final today = Day.of(now);
  // ما تعلّم حتى نهار: كأنّو بدا البارح.
  final last = lastActive ?? today.addDays(-1);
  final reminders = <PlannedReminder>[];

  void add(Day day, DateTime at, (String, String) text) => reminders.add(
    PlannedReminder(
      id:
          day.daysSince(today) * reminderMaxPerDay +
          reminders.where((r) => Day.of(r.at) == day).length,
      at: at,
      title: text.$1,
      body: text.$2,
    ),
  );

  var absence = 0;
  int? remindedWeek;
  final end = today.addDays(reminderDaysAhead);
  for (
    var day = last.addDays(1);
    day.compareTo(end) < 0;
    day = day.addDays(1)
  ) {
    if (!plan.days.contains(day.weekday)) continue;
    absence++;
    final daysAway = day.daysSince(last);
    final week = (daysAway - 1) ~/ reminderDailyFor;
    final weekly = week > 0;
    if (weekly && week == remindedWeek) continue;
    remindedWeek = week;
    if (day.compareTo(today) < 0) continue;

    // نفس اليوم = نفس الجملة، مهما تعاودت الجدولة.
    final variant = day.daysSince(Day(2026, 1, 1));
    final waiting = day == today ? waitingToday : waitingLater;
    final date = DateTime(now.year, now.month, now.day + day.daysSince(today));
    final first = DateTime(date.year, date.month, date.day, hour, minute);
    final streak = settings.streak && !weekly ? streakOn(day) : 0;
    final streakText = streak < 2
        ? null
        : l10n.streakReminder(
            variant,
            l10n.countConsecutiveDaysOblique(streak),
            waiting,
          );

    if (!settings.study) {
      if (streakText != null) {
        final night = DateTime(
          date.year,
          date.month,
          date.day,
          reminderLatestHour,
        );
        add(day, night, streakText);
      }
      continue;
    }
    final times = _reminderTimes(
      first,
      weekly ? 1 : absence.clamp(1, reminderMaxPerDay),
    );
    for (final (i, at) in times.indexed) {
      add(day, at, switch (i) {
        _ when weekly => l10n.weeklyReminder(week, waiting),
        _ when i == times.length - 1 && streakText != null => streakText,
        0 when absence == 1 => l10n.studyReminder(variant, waiting),
        0 => l10n.comebackReminder(variant, waiting),
        1 => l10n.laterReminder(variant, waiting),
        _ => l10n.eveningReminder(variant, waiting),
      });
    }
  }
  return [
    for (final r in reminders)
      if (r.at.isAfter(now)) r,
  ];
}
