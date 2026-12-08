/// التحفيز: نقاط XP، السلسلة (Streak)، الشارات، دفتر الأخطاء، تقرير الجمعة،
/// وخطة التذكيرات. كل شي هنا حسابات بلا واجهة، والحفظ في `ProgressStore`.
library;

import '../l10n/arabic_count.dart';

import 'dart:math';

import 'day.dart';
import 'exercise.dart';
import 'study_plan.dart';

// ── XP ──────────────────────────────────────────────────────────────────

/// قدّاش XP يعطي كل نشاط. نفس العنصر (درس، تمرين، اختبار…) يعطي مرّة وحدة.
abstract final class Xp {
  static const lesson = 20;
  static const exercise = 5;
  static const quiz = 30;
  static const levelExam = 100;
  static const review = 15;
  static const reading = 40;

  /// أقصى XP في النهار.
  static const dailyCap = 300;
}

/// المهارات في تقرير الجمعة.
enum Skill {
  grammar('القواعد'),
  vocabulary('المفردات'),
  reading('القراءة'),
  listening('الاستماع');

  const Skill(this.label);

  final String label;
}

/// إجابات صحيحة من مجموع.
class Tally {
  const Tally(this.correct, this.total);

  final int correct;
  final int total;

  int get percent => total == 0 ? 0 : correct * 100 ~/ total;

  Tally operator +(Tally other) =>
      Tally(correct + other.correct, total + other.total);
}

/// النقاط والأيام النشيطة والشارات والإحصائيات حسب اليوم.
class Motivation {
  Motivation({
    Set<String>? xpKeys,
    Map<String, int>? xpByDay,
    Set<String>? activeDays,
    Map<String, String>? badges,
    Map<String, Map<String, List<int>>>? tallies,
  }) : xpKeys = xpKeys ?? {},
       xpByDay = xpByDay ?? {},
       activeDays = activeDays ?? {},
       badges = badges ?? {},
       tallies = tallies ?? {};

  factory Motivation.fromJson(Map<String, Object?> json) => Motivation(
    xpKeys: {...?(json['keys'] as List?)?.cast<String>()},
    xpByDay: {
      for (final e in ((json['xp'] as Map?) ?? const {}).entries)
        e.key as String: (e.value as num).toInt(),
    },
    activeDays: {...?(json['active'] as List?)?.cast<String>()},
    badges: {...?(json['badges'] as Map?)?.cast<String, String>()},
    tallies: {
      for (final day in ((json['tallies'] as Map?) ?? const {}).entries)
        day.key as String: {
          for (final s in (day.value as Map).entries)
            s.key as String: [
              for (final n in s.value as List) (n as num).toInt(),
            ],
        },
    },
  );

  /// العناصر اللي خذات XP (`lesson:a0-01…`): ما تعطيش مرّة أخرى.
  final Set<String> xpKeys;

  /// XP في كل يوم (`2026-12-03`).
  final Map<String, int> xpByDay;

  /// الأيام اللي فيها نشاط حقيقي (موش فتح التطبيق برك).
  final Set<String> activeDays;

  /// الشارات: الـ id ← يوم الحصول عليها.
  final Map<String, String> badges;

  /// الإجابات حسب اليوم والمهارة: `[صحيحة، المجموع]`.
  final Map<String, Map<String, List<int>>> tallies;

  int get totalXp => xpByDay.values.fold(0, (a, b) => a + b);

  int xpOn(Day day) => xpByDay['$day'] ?? 0;

  bool isActive(Day day) => activeDays.contains('$day');

  /// يسجّل [day] كيوم نشيط. يرجّع true كان أوّل نشاط في النهار.
  bool markActive(Day day) => activeDays.add('$day');

  /// يعطي [amount] XP على [key] (مرّة وحدة)، في حدود [Xp.dailyCap]. يرجّع
  /// قدّاش عطى فعلاً. العنصر اللي ما خذاش حتى نقطة (الحدّ اليومي) ينجم ياخذ
  /// نهار آخر.
  int award(String key, int amount, Day day) {
    if (xpKeys.contains(key)) return 0;
    final give = min(amount, max(0, Xp.dailyCap - xpOn(day)));
    if (give == 0) return 0;
    xpKeys.add(key);
    xpByDay['$day'] = xpOn(day) + give;
    return give;
  }

  /// الأيام المتتالية بنشاط، حتى اليوم (ولا البارح، كان اليوم مازال ما
  /// تعلّمش: السلسلة ما تنقطعش حتى يفوت النهار).
  int streak(Day today) {
    var day = isActive(today) ? today : today.addDays(-1);
    var count = 0;
    while (isActive(day)) {
      count++;
      day = day.addDays(-1);
    }
    return count;
  }

  void tally(Day day, Skill skill, Tally t) {
    final list = tallies.putIfAbsent('$day', () => {})[skill.name] ??= [0, 0];
    list[0] += t.correct;
    list[1] += t.total;
  }

  /// الإجابات في كل مهارة من [from] حتى [to] (الزوز داخلين).
  Map<Skill, Tally> talliesBetween(Day from, Day to) {
    final result = <Skill, Tally>{};
    for (var d = from; d <= to; d = d.addDays(1)) {
      final day = tallies['$d'];
      if (day == null) continue;
      for (final s in Skill.values) {
        final [c, t] = day[s.name] ?? const [0, 0];
        if (t == 0) continue;
        result[s] = (result[s] ?? const Tally(0, 0)) + Tally(c, t);
      }
    }
    return result;
  }

  /// XP من [from] حتى [to].
  int xpBetween(Day from, Day to) {
    var sum = 0;
    for (var d = from; d <= to; d = d.addDays(1)) {
      sum += xpOn(d);
    }
    return sum;
  }

  Map<String, Object> toJson() => {
    'keys': xpKeys.toList(),
    'xp': xpByDay,
    'active': activeDays.toList()..sort(),
    'badges': badges,
    'tallies': tallies,
  };
}

// ── الشارات ─────────────────────────────────────────────────────────────

enum AchievementIcon { lesson, streak, words, level, reading }

class Achievement {
  const Achievement(this.id, this.title, this.description, this.icon);

  final String id;
  final String title;
  final String description;
  final AchievementIcon icon;
}

/// الشارات الكل: أول درس، سلسلة 7 و30 يوم، 100 و500 كلمة، كل مستوى
/// مكتمل، وأول نص مقروء.
List<Achievement> badgeCatalog(List<String> levelCodes) => [
  const Achievement(
    'first-lesson',
    'أول درس',
    'أكملت أول درس.',
    AchievementIcon.lesson,
  ),
  const Achievement(
    'streak-7',
    'أسبوع متواصل',
    'تعلّمت 7 أيام متتالية.',
    AchievementIcon.streak,
  ),
  const Achievement(
    'streak-30',
    'شهر متواصل',
    'تعلّمت 30 يوماً متتالية.',
    AchievementIcon.streak,
  ),
  const Achievement(
    'words-100',
    '100 كلمة',
    'تعلّمت 100 كلمة.',
    AchievementIcon.words,
  ),
  const Achievement(
    'words-500',
    '500 كلمة',
    'تعلّمت 500 كلمة.',
    AchievementIcon.words,
  ),
  const Achievement(
    'first-reading',
    'أول نص',
    'قرأت أول نص ونجحت فيه.',
    AchievementIcon.reading,
  ),
  for (final code in levelCodes)
    Achievement(
      'level-$code',
      'مستوى \u2066$code\u2069',
      'نجحت في مستوى \u2066$code\u2069.',
      AchievementIcon.level,
    ),
];

// ── دفتر الأخطاء ────────────────────────────────────────────────────────

/// كم مرّة صحيحة (في أيام مختلفة) باش يخرج السؤال من الدفتر.
const mistakeCorrectDaysToClear = 2;

/// سؤال غلط فيه الطالب، مع الدرس متاعو.
class Mistake {
  const Mistake({
    required this.key,
    required this.lessonId,
    required this.grammar,
    required this.exercise,
    required this.addedOn,
    this.correctDays = const [],
  });

  factory Mistake.fromJson(Map<String, Object?> json) => Mistake(
    key: json['key']! as String,
    lessonId: json['lesson']! as String,
    grammar: json['grammar'] == true,
    exercise: exerciseFromJson((json['exercise']! as Map).cast()),
    addedOn: Day.parse(json['added']! as String),
    correctDays: [...?(json['correct'] as List?)?.cast<String>()],
  );

  final String key;
  final String lessonId;

  /// سؤال قواعد (ولا مفردات).
  final bool grammar;
  final Exercise exercise;
  final Day addedOn;

  /// الأيام اللي جاوب فيها صحيح من بعد الغلطة.
  final List<String> correctDays;

  /// جواب جديد. يرجّع null كي السؤال يخرج من الدفتر (صحيح في يومين
  /// مختلفين). الغلطة من جديد ترجّع العدّ للصفر.
  Mistake? answered(Day day, {required bool correct}) {
    if (!correct) {
      return Mistake(
        key: key,
        lessonId: lessonId,
        grammar: grammar,
        exercise: exercise,
        addedOn: addedOn,
      );
    }
    final days = {...correctDays, '$day'}.toList();
    if (days.length >= mistakeCorrectDaysToClear) return null;
    return Mistake(
      key: key,
      lessonId: lessonId,
      grammar: grammar,
      exercise: exercise,
      addedOn: addedOn,
      correctDays: days,
    );
  }

  Map<String, Object?> toJson() => {
    'key': key,
    'lesson': lessonId,
    'grammar': grammar,
    'exercise': exerciseToJson(exercise),
    'added': '$addedOn',
    'correct': correctDays,
  };
}

/// مفتاح ثابت للتمرين من محتواه (نفس التمرين = نفس المفتاح).
String exerciseKey(Exercise e) => switch (e) {
  MultipleChoiceExercise() => 'mc|${e.prompt}|${e.german ?? ''}|${e.answer}',
  FillBlankExercise() => 'fill|${e.sentence}|${e.answer}',
  WordOrderExercise() => 'order|${e.sentence}',
  TypingExercise() => 'type|${e.prompt}|${e.answer}',
  ListeningExercise() => 'listen|${e.audio}|${e.answer}',
};

Map<String, Object?> exerciseToJson(Exercise e) => {
  'explanation': e.explanation,
  'topic': e.topic,
  ...switch (e) {
    MultipleChoiceExercise() => {
      'type': 'mc',
      'prompt': e.prompt,
      'german': e.german,
      'answer': e.answer,
      'distractors': e.distractors,
      'optionsAreGerman': e.optionsAreGerman,
    },
    FillBlankExercise() => {
      'type': 'fill',
      'sentence': e.sentence,
      'translation': e.translation,
      'answer': e.answer,
      'distractors': e.distractors,
    },
    WordOrderExercise() => {
      'type': 'order',
      'sentence': e.sentence,
      'translation': e.translation,
    },
    TypingExercise() => {
      'type': 'type',
      'prompt': e.prompt,
      'answer': e.answer,
    },
    ListeningExercise() => {
      'type': 'listen',
      'prompt': e.prompt,
      'audio': e.audio,
      'answer': e.answer,
      'distractors': e.distractors,
    },
  },
};

Exercise exerciseFromJson(Map<String, Object?> j) {
  final explanation = j['explanation'] as String?;
  final topic = j['topic'] as String?;
  List<String> list(String k) => (j[k]! as List).cast<String>();
  String s(String k) => j[k]! as String;
  return switch (j['type']) {
    'mc' => MultipleChoiceExercise(
      prompt: s('prompt'),
      german: j['german'] as String?,
      answer: s('answer'),
      distractors: list('distractors'),
      optionsAreGerman: j['optionsAreGerman'] == true,
      explanation: explanation,
      topic: topic,
    ),
    'fill' => FillBlankExercise(
      sentence: s('sentence'),
      translation: s('translation'),
      answer: s('answer'),
      distractors: list('distractors'),
      explanation: explanation,
      topic: topic,
    ),
    'order' => WordOrderExercise(
      sentence: s('sentence'),
      translation: s('translation'),
      explanation: explanation,
      topic: topic,
    ),
    'type' => TypingExercise(
      prompt: s('prompt'),
      answer: s('answer'),
      explanation: explanation,
      topic: topic,
    ),
    'listen' => ListeningExercise(
      prompt: s('prompt'),
      audio: s('audio'),
      answer: s('answer'),
      distractors: list('distractors'),
      explanation: explanation,
      topic: topic,
    ),
    final t => throw FormatException('نوع تمرين غير معروف: $t'),
  };
}

// ── تقرير الجمعة ────────────────────────────────────────────────────────

/// آخر جمعة (اليوم كان جمعة).
Day lastFriday(Day today) {
  return today.addDays(-((today.weekday - DateTime.friday) % 7));
}

/// الأسبوع من السبت حتى الجمعة.
class WeeklyReport {
  const WeeklyReport({
    required this.from,
    required this.to,
    required this.lessons,
    required this.words,
    required this.xp,
    required this.activeDays,
    required this.skills,
  });

  final Day from;
  final Day to;
  final int lessons;
  final int words;
  final int xp;
  final int activeDays;
  final Map<Skill, Tally> skills;

  /// أضعف مهارة (أقل نسبة، من 5 إجابات على الأقل)، ولا null.
  Skill? get weakestSkill {
    Skill? weakest;
    for (final e in skills.entries) {
      if (e.value.total < 5) continue;
      if (weakest == null || e.value.percent < skills[weakest]!.percent) {
        weakest = e.key;
      }
    }
    return weakest;
  }

  bool get isEmpty => lessons == 0 && xp == 0 && activeDays == 0;
}

// ── التذكيرات ───────────────────────────────────────────────────────────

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

/// كم يوم نجدولو التذكيرات قدّام (تتعاود جدولتها كي يحلّ التطبيق).
const reminderDaysAhead = 7;

/// التذكير الثاني بعد وقت الدراسة كان ما تعلّمش.
const reminderSecondDelay = Duration(hours: 2);

/// تذكير السلسلة: في الساعة هذي، ولا ساعة بعد التذكير الثاني كان أبعد.
const reminderStreakHour = 21;

/// التذكيرات في الأيام الجاية حسب [plan]: 3 في النهار على الأكثر:
/// 1. في وقت الدراسة (أيام الدراسة برك).
/// 2. بعد ساعتين كان ما تعلّمش (أيام الدراسة برك).
/// 3. كي السلسلة (يومين على الأقل) قريبة تنقطع: اليوم كان ما تعلّمش، ولا غدوة
///    كان تعلّم اليوم.
/// كل تذكير يقول شنوّة يستنّاه ([waitingToday] اليوم، [waitingLater] من بعد).
/// النشاط في النهار يلغي التذكيرات متاعو (تتعاود الجدولة).
List<PlannedReminder> planReminders({
  required StudyPlan plan,
  required DateTime now,
  required bool activeToday,
  required int streak,
  required String waitingToday,
  required String waitingLater,
}) {
  final today = DateTime(now.year, now.month, now.day);
  final reminders = <PlannedReminder>[];
  for (var d = 0; d < reminderDaysAhead; d++) {
    final date = DateTime(today.year, today.month, today.day + d);
    final waiting = d == 0 ? waitingToday : waitingLater;
    final skipToday = d == 0 && activeToday;
    final first = DateTime(
      date.year,
      date.month,
      date.day,
      plan.hour,
      plan.minute,
    );
    final second = first.add(reminderSecondDelay);
    if (plan.days.contains(date.weekday) && !skipToday) {
      reminders
        ..add(
          PlannedReminder(
            id: d * 3,
            at: first,
            title: 'حان وقت الألمانية',
            body: waiting,
          ),
        )
        ..add(
          PlannedReminder(
            id: d * 3 + 1,
            at: second,
            title: 'لم تتعلّم اليوم بعد',
            body: 'ما زال هناك وقت. $waiting',
          ),
        );
    }
    // السلسلة: اليوم (كان ما تعلّمش) ولا غدوة (كان تعلّم اليوم).
    final streakDay = activeToday ? 1 : 0;
    if (d == streakDay && streak >= 2) {
      var at = DateTime(date.year, date.month, date.day, reminderStreakHour);
      final afterSecond = second.add(const Duration(hours: 1));
      if (plan.days.contains(date.weekday) && afterSecond.isAfter(at)) {
        at = afterSecond;
      }
      if (at.day == date.day) {
        reminders.add(
          PlannedReminder(
            id: d * 3 + 2,
            at: at,
            title: 'سلسلتك في خطر',
            body:
                'تعلّمت ${countOf(streak, Nouns.consecutiveDay, oblique: true)}. $waiting حتى لا تنقطع السلسلة.',
          ),
        );
      }
    }
  }
  return [
    for (final r in reminders)
      if (r.at.isAfter(now)) r,
  ];
}
