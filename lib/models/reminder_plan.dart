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

/// كم يوم نجدولو التذكيرات قدّام (تتعاود جدولتها كي يحلّ التطبيق).
const reminderDaysAhead = 7;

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

/// التذكيرات في الأيام الجاية حسب [plan] و[settings]: 3 في النهار على
/// الأكثر، وبين كل اثنين ساعة على الأقل:
/// 1. في وقت الدراسة (أيام الدراسة برك).
/// 2. بعد ساعتين كان ما تعلّمش (أيام الدراسة برك).
/// 3. في [reminderLatestHour] كي السلسلة (يومين على الأقل) قريبة تنقطع:
///    اليوم كان ما تعلّمش، ولا غدوة كان تعلّم اليوم. كان وقت الدراسة قريب
///    منها، يتبعث تنبيه السلسلة وحدو في وقت الدراسة.
/// كل تذكير يقول شنوّة يستنّاه ([waitingToday] اليوم، [waitingLater] من
/// بعد)، والجملة تتبدّل كل نهار. النشاط في النهار يلغي التذكيرات متاعو
/// (تتعاود الجدولة).
List<PlannedReminder> planReminders({
  required AppLocalizations l10n,
  required StudyPlan plan,
  required DateTime now,
  required bool activeToday,
  required int streak,
  required String waitingToday,
  required String waitingLater,
  ReminderSettings settings = const ReminderSettings(),
}) {
  if (!settings.enabled) return const [];
  const gap = Duration(hours: 1);
  final (hour, minute) = reminderTime(plan);
  final reminders = <PlannedReminder>[];
  for (var d = 0; d < reminderDaysAhead; d++) {
    if (d == 0 && activeToday) continue;
    final date = DateTime(now.year, now.month, now.day + d);
    final waiting = d == 0 ? waitingToday : waitingLater;
    // نفس اليوم = نفس الجملة، مهما تعاودت الجدولة.
    final variant = Day.of(date).daysSince(Day(2026, 1, 1));

    void add(int slot, DateTime at, (String, String) text) => reminders.add(
      PlannedReminder(id: d * 3 + slot, at: at, title: text.$1, body: text.$2),
    );

    final last = DateTime(date.year, date.month, date.day, reminderLatestHour);
    final first = DateTime(date.year, date.month, date.day, hour, minute);
    final second = first.add(reminderSecondDelay);
    final studies = settings.study && plan.days.contains(date.weekday);
    // السلسلة: اليوم (كان ما تعلّمش) ولا غدوة (كان تعلّم اليوم).
    final streakDay =
        settings.streak && streak >= 2 && d == (activeToday ? 1 : 0);
    final streakText = l10n.streakReminder(
      variant,
      l10n.countConsecutiveDaysOblique(streak),
      waiting,
    );

    if (studies && streakDay && last.difference(first) < gap) {
      add(2, first, streakText);
      continue;
    }
    if (studies) {
      add(0, first, l10n.studyReminder(variant, waiting));
      if (!second.isAfter(streakDay ? last.subtract(gap) : last)) {
        add(1, second, l10n.laterReminder(variant, waiting));
      }
    }
    if (streakDay) add(2, last, streakText);
  }
  return [
    for (final r in reminders)
      if (r.at.isAfter(now)) r,
  ];
}
