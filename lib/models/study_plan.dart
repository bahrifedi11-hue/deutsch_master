/// اختيارات الطالب في البداية (Onboarding): الهدف، الوقت اليومي، وأيام
/// الدراسة ووقتها (للتذكير). تتبدّل من «حسابي».
library;

import 'exam.dart';

enum StudyGoal {
  study('الدراسة'),
  work('العمل'),
  exam('امتحان لغة'),
  travel('السفر'),
  learning('التعلّم فقط');

  const StudyGoal(this.label);

  final String label;
}

/// بلاد الدراسة.
enum StudyCountry {
  germany('ألمانيا'),
  austria('النمسا'),
  switzerland('سويسرا');

  const StudyCountry(this.label);

  final String label;
}

/// الوقت اليومي بالدقائق.
const dailyMinuteOptions = [10, 20, 30, 60];

/// أيام الأسبوع بالعربي، بـ [DateTime.weekday] (1 = الاثنين).
const weekdayNames = {
  1: 'الاثنين',
  2: 'الثلاثاء',
  3: 'الأربعاء',
  4: 'الخميس',
  5: 'الجمعة',
  6: 'السبت',
  7: 'الأحد',
};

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

  /// الهدف بالتفصيل: «الدراسة في النمسا»، «امتحان Goethe».
  String get goalLabel => switch (goal) {
    StudyGoal.study when country != null => 'الدراسة في ${country!.label}',
    StudyGoal.exam when examFormat != null => 'امتحان ${examFormat!.label}',
    _ => goal.label,
  };

  /// الأيام بالترتيب وبالعربي.
  String get daysLabel =>
      [for (final d in days.toList()..sort()) weekdayNames[d]].join('، ');

  Map<String, Object?> toJson() => {
    'goal': goal.name,
    'country': ?country?.name,
    'exam': ?examFormat?.name,
    'minutes': dailyMinutes,
    'days': days.toList()..sort(),
    'time': timeLabel,
  };
}
