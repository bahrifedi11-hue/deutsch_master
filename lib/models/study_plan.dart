/// اختيارات الطالب في البداية (Onboarding): الهدف، الوقت اليومي، وأيام
/// الدراسة ووقتها (للتذكير). تتبدّل من «حسابي».
library;

import 'exam.dart';

/// الهدف. الأسماء بلغة الشرح في `ModelLabels` (`lib/l10n/labels.dart`).
enum StudyGoal { study, work, exam, travel, learning }

/// بلاد الدراسة.
enum StudyCountry { germany, austria, switzerland }

/// الوقت اليومي بالدقائق.
const dailyMinuteOptions = [10, 20, 30, 60];

/// أيام الأسبوع بالترتيب، بـ [DateTime.weekday] (1 = الاثنين).
const weekdays = [1, 2, 3, 4, 5, 6, 7];

class StudyPlan {
  const StudyPlan({
    required this.goal,
    this.country,
    this.examFormat,
    required this.dailyMinutes,
    required this.days,
    required this.hour,
    required this.minute,
  });

  factory StudyPlan.fromJson(Map<String, Object?> json) {
    final [h, m] = (json['time']! as String).split(':').map(int.parse).toList();
    return StudyPlan(
      goal: StudyGoal.values.byName(json['goal']! as String),
      country: switch (json['country']) {
        final String c => StudyCountry.values.byName(c),
        _ => null,
      },
      examFormat: switch (json['exam']) {
        final String e => ExamFormat.values.byName(e),
        _ => null,
      },
      dailyMinutes: (json['minutes']! as num).toInt(),
      days: {for (final d in json['days']! as List) (d as num).toInt()},
      hour: h,
      minute: m,
    );
  }

  final StudyGoal goal;

  /// بلاد الدراسة كي الهدف [StudyGoal.study].
  final StudyCountry? country;

  /// الامتحان كي الهدف [StudyGoal.exam].
  final ExamFormat? examFormat;
  final int dailyMinutes;

  /// أيام الدراسة ([DateTime.weekday]).
  final Set<int> days;

  /// وقت الدراسة (والتذكير).
  final int hour;
  final int minute;

  /// `18:30`.
  String get timeLabel =>
      '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';

  Map<String, Object?> toJson() => {
    'goal': goal.name,
    'country': ?country?.name,
    'exam': ?examFormat?.name,
    'minutes': dailyMinutes,
    'days': days.toList()..sort(),
    'time': timeLabel,
  };
}
