/// التحفيز: نقاط XP، السلسلة (Streak)، الشارات، دفتر الأخطاء، تقرير الأسبوع،
/// وخطة التذكيرات. كل شي هنا حسابات بلا واجهة، والحفظ في `ProgressStore`.
library;

import 'dart:math';

import 'day.dart';
import 'exercise.dart';

export 'exercise_key.dart' show exerciseKey;

// ── XP ──────────────────────────────────────────────────────────────────

/// قدّاش XP يعطي كل نشاط. نفس العنصر (درس، تمرين، اختبار…) يعطي مرّة وحدة.
abstract final class Xp {
  static const lesson = 20;
  static const exercise = 5;
  static const quiz = 30;
  static const levelExam = 100;
  static const review = 15;
  static const reading = 40;
  static const conversation = 20;
  static const writing = 30;
  static const listening = 20;

  /// «اربط الكلمات»: الجولات الكل، مرّة لكل درس.
  static const wordMatch = 5;

  /// «تحدّي ضدّ الوقت» ([challengeXp])، [challengeDailyCap] في النهار.
  static const challengeWon = 10;
  static const challengeTried = 5;
  static const challengeDailyCap = 30;

  /// أقصى XP في النهار.
  static const dailyCap = 300;
}

/// المهارات في تقرير الأسبوع. الأسماء في `ModelLabels.skill`.
enum Skill { grammar, vocabulary, reading, listening }

/// المهارات في «تقدّم كل مهارة». الأسماء في `ModelLabels.skillArea`.
enum SkillArea {
  grammar,
  vocabulary,
  listening,
  reading,
  writing,
  conversation,
}

/// قدّاش كمل في مهارة من محتوى مستوى. ما فماش عدّاد محفوظ: من التقدّم برك.
typedef SkillProgress = ({SkillArea area, int done, int total});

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
    Map<String, List<int>>? studyDays,
  }) : xpKeys = xpKeys ?? {},
       xpByDay = xpByDay ?? {},
       activeDays = activeDays ?? {},
       badges = badges ?? {},
       tallies = tallies ?? {},
       studyDays = studyDays ?? {};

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
    studyDays: {
      for (final e in ((json['studyDays'] as Map?) ?? const {}).entries)
        e.key as String: [for (final d in e.value as List) (d as num).toInt()],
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

  /// أيام الدراسة ([DateTime.weekday]) من كل تاريخ تبدّلت فيه: تبديل الخطة
  /// ما يبدّلش السلسلة متاع الأيام اللي فاتت.
  final Map<String, List<int>> studyDays;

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

  /// آخر يوم تعلّم فيه حتى [today]، ولا null.
  Day? lastActive(Day today) {
    String? last;
    for (final d in activeDays) {
      if (d.compareTo('$today') > 0) continue;
      if (last == null || d.compareTo(last) > 0) last = d;
    }
    return last == null ? null : Day.parse(last);
  }

  /// السلسلة في [today] ([StreakState]). [defaultDays] أيام الدراسة كان ما
  /// فماش [studyDays] (الفارغة = كل يوم).
  StreakState streakState(Day today, {Set<int> defaultDays = const {}}) {
    if (activeDays.isEmpty) return const StreakState();
    final plans = [
      for (final from in studyDays.keys.toList()..sort())
        (Day.parse(from), studyDays[from]!.toSet()),
    ];
    Set<int> daysOn(Day day) {
      // قبل أوّل خطة محفوظة: هي بيدها.
      var days = plans.firstOrNull?.$2 ?? defaultDays;
      for (final (from, set) in plans) {
        if (from <= day) days = set;
      }
      return days;
    }

    var state = const StreakState();
    final first = activeDays.reduce((a, b) => a.compareTo(b) <= 0 ? a : b);
    for (var d = Day.parse(first); d <= today; d = d.addDays(1)) {
      if (isActive(d)) {
        state = state._learned();
      } else if (d != today) {
        // اليوم ما يقطعش السلسلة قبل ما يفوت.
        final days = daysOn(d);
        if (days.isEmpty || days.contains(d.weekday)) state = state._missed(d);
      }
    }
    return state;
  }

  int streak(Day today, {Set<int> defaultDays = const {}}) =>
      streakState(today, defaultDays: defaultDays).days;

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
    'studyDays': studyDays,
  };
}

/// أيام متتالية باش يربح «حماية السلسلة».
const streakShieldAfter = 7;

/// السلسلة: الأيام اللي تعلّم فيها بلا ما يغيب نهار من أيام الدراسة متاعو
/// (نهار الراحة ما يقطعهاش وما يزيدهاش).
///
/// «حماية السلسلة»: كل [streakShieldAfter] أيام متتالية تعطي وحدة (وحدة على
/// الأكثر)، وتحمي نهار غياب واحد. بعدها يلزم [streakShieldAfter] أيام أخرى،
/// فما تنجمش تتستعمل مرّتين في نفس الجمعة.
class StreakState {
  const StreakState({
    this.days = 0,
    this.shield = false,
    this.shieldedOn,
    this.run = 0,
  });

  final int days;

  /// عندو حماية جاهزة.
  final bool shield;

  /// آخر نهار غياب حماتو الحماية في السلسلة هذي.
  final Day? shieldedOn;

  /// الأيام المتتالية من آخر حماية (ربحها ولا استعملها).
  final int run;

  StreakState _learned() {
    final earned = run + 1 >= streakShieldAfter;
    return StreakState(
      days: days + 1,
      shield: shield || earned,
      shieldedOn: shieldedOn,
      run: earned ? 0 : run + 1,
    );
  }

  StreakState _missed(Day day) =>
      shield ? StreakState(days: days, shieldedOn: day) : const StreakState();
}

// ── الشارات ─────────────────────────────────────────────────────────────

enum AchievementIcon { lesson, streak, words, level, reading }

/// شارة. العنوان والوصف بلغة الشرح في `ModelLabels.badgeTitle` و
/// `badgeDescription` (من [id]).
class Achievement {
  const Achievement(this.id, this.icon, {this.levelCode});

  final String id;
  final AchievementIcon icon;

  /// شارة المستوى: رمزو (A1…).
  final String? levelCode;
}

/// الشارات الكل: أول درس، سلسلة 7 و30 يوم، 100 و500 كلمة، كل مستوى
/// مكتمل، وأول نص مقروء.
List<Achievement> badgeCatalog(List<String> levelCodes) => [
  const Achievement('first-lesson', AchievementIcon.lesson),
  const Achievement('streak-7', AchievementIcon.streak),
  const Achievement('streak-30', AchievementIcon.streak),
  const Achievement('words-100', AchievementIcon.words),
  const Achievement('words-500', AchievementIcon.words),
  const Achievement('first-reading', AchievementIcon.reading),
  for (final code in levelCodes)
    Achievement('level-$code', AchievementIcon.level, levelCode: code),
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

  /// نفس الغلطة بمفتاح جديد (تحويل المفاتيح القديمة).
  Mistake rekeyed(String newKey) => Mistake(
    key: newKey,
    lessonId: lessonId,
    grammar: grammar,
    exercise: exercise,
    addedOn: addedOn,
    correctDays: correctDays,
  );

  Map<String, Object?> toJson() => {
    'key': key,
    'lesson': lessonId,
    'grammar': grammar,
    'exercise': exerciseToJson(exercise),
    'added': '$addedOn',
    'correct': correctDays,
  };
}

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
      if (e.alsoCorrect.isNotEmpty) 'alsoCorrect': e.alsoCorrect,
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
      alsoCorrect: j['alsoCorrect'] == null ? const [] : list('alsoCorrect'),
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

// ── تقرير الأسبوع ────────────────────────────────────────────────────────

/// أوّل يوم في الأسبوع متاع [day]: الاثنين (التقرير والترتيب).
Day weekStart(Day day) => day.addDays(DateTime.monday - day.weekday);

/// الأسبوع الحالي، من الاثنين لليوم.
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

  /// مهارة من هالنسبة لفوق موش ضعيفة.
  static const strongSkillPercent = 80;

  /// أضعف مهارة (أقل نسبة، من 5 إجابات على الأقل)، ولا null كان المهارات
  /// الكل من [strongSkillPercent] لفوق.
  Skill? get weakestSkill {
    Skill? weakest;
    for (final e in skills.entries) {
      if (e.value.total < 5 || e.value.percent >= strongSkillPercent) continue;
      if (weakest == null || e.value.percent < skills[weakest]!.percent) {
        weakest = e.key;
      }
    }
    return weakest;
  }

  bool get isEmpty => lessons == 0 && xp == 0 && activeDays == 0;
}
