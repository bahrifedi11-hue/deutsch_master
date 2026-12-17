/// اختبار تحديد المستوى (Einstufungstest): أسئلة تتكيّف مع الطالب، تبدا من
/// A1، تطلع كي يجاوب صحيح وتهبط كي يغلط، ومن بعد تقترح المستوى اللي يبدا
/// منو.
library;

import 'dart:math';

import '../l10n/generated/app_localizations.dart';
import 'day.dart';
import 'exam.dart';

/// عدد أسئلة الاختبار.
const placementQuestionCount = 40;

/// الاختبار يتعاود مرّة كل 30 يوم على الأكثر.
const placementRetakeDays = 30;

/// المستوى «متقَن» كي يجاوب صحيح على 70% من أسئلتو على الأقل.
const placementMasteryPercent = 70;

/// أقل عدد أسئلة في مستوى باش نحكمو عليه.
const placementMinAnswers = 3;

/// المستوى اللي يبدا منو الاختبار.
const placementStartLevel = 'A1';

/// الاسم بلغة الشرح في `ExamLabels.placementSkill`.
enum PlacementSkill {
  grammatik('Grammatik'),
  wortschatz('Wortschatz'),
  lesen('Lesen'),
  hoeren('Hören');

  const PlacementSkill(this.germanName);

  final String germanName;
}

/// سؤال في الاختبار، مأخوذ من محتوى مستوى موجود.
class PlacementItem {
  const PlacementItem({
    required this.id,
    required this.levelCode,
    required this.skill,
    required this.instruction,
    required this.prompt,
    required this.options,
    required this.answer,
    this.promptIsGerman = true,
    this.optionsAreGerman = true,
    this.text,
    this.listening,
  });

  final String id;
  final String levelCode;
  final PlacementSkill skill;

  /// تعليمة بالعربية (فيها ألماني بين `[[` و`]]`).
  final String instruction;

  /// السؤال (ألماني، ولا عربي كي [promptIsGerman] = false).
  final String prompt;
  final bool promptIsGerman;
  final List<String> options;
  final bool optionsAreGerman;
  final int answer;

  /// نص القراءة، ولا null.
  final String? text;

  /// التسجيل (جمل وأصوات) في الاستماع، ولا null.
  final List<ListeningLine>? listening;
}

class PlacementAnswer {
  const PlacementAnswer(this.item, this.chosen);

  final PlacementItem item;
  final int chosen;

  bool get correct => chosen == item.answer;
}

/// النتيجة: المستوى اللي يبدا منو، النسبة في المجموع وفي كل مهارة.
class PlacementResult {
  const PlacementResult({
    required this.levelCode,
    required this.percent,
    required this.skillPercents,
    required this.takenOn,
  });

  factory PlacementResult.fromJson(Map<String, Object?> json) =>
      PlacementResult(
        levelCode: json['level']! as String,
        percent: (json['percent']! as num).toInt(),
        skillPercents: {
          for (final s in PlacementSkill.values)
            if ((json['skills'] as Map?)?[s.name] case final num v)
              s: v.toInt(),
        },
        takenOn: Day.parse(json['on']! as String),
      );

  final String levelCode;
  final int percent;
  final Map<PlacementSkill, int> skillPercents;
  final Day takenOn;

  Map<String, Object?> toJson() => {
    'level': levelCode,
    'percent': percent,
    'skills': {for (final e in skillPercents.entries) e.key.name: e.value},
    'on': '$takenOn',
  };
}

/// جلسة اختبار: تختار السؤال الجاي حسب الأجوبة.
class PlacementSession {
  PlacementSession({
    required this.levelCodes,
    required List<PlacementItem> bank,
    Random? random,
    this.questionCount = placementQuestionCount,
  }) : _random = random ?? Random(),
       _level = max(0, levelCodes.indexOf(placementStartLevel)) {
    for (final item in bank) {
      _pool.putIfAbsent((item.levelCode, item.skill), () => []).add(item);
    }
    _current = _pick();
  }

  /// المستويات اللي عندها أسئلة، من الأسهل.
  final List<String> levelCodes;
  final int questionCount;
  final Random _random;
  final Map<(String, PlacementSkill), List<PlacementItem>> _pool = {};
  final List<PlacementAnswer> answers = [];
  int _level;
  PlacementItem? _current;

  /// السؤال اللي على الشاشة، ولا null كي يوفى الاختبار.
  PlacementItem? get current => _current;

  bool get isFinished => _current == null;

  int get answered => answers.length;

  /// المهارات تتداول: سؤال قواعد، مفردات، قراءة، استماع…
  PlacementItem? _pick() {
    if (answers.length >= questionCount) return null;
    final skills = PlacementSkill.values;
    final first = answers.length % skills.length;
    // كان مهارة ما بقاش فيها أسئلة في المستوى، ناخذو اللي بعدها، ومن بعد
    // المستويات القريبة.
    for (final distance in [0, 1, -1, 2, -2, 3, -3]) {
      final l = _level + distance;
      if (l < 0 || l >= levelCodes.length) continue;
      for (var s = 0; s < skills.length; s++) {
        final list =
            _pool[(levelCodes[l], skills[(first + s) % skills.length])];
        if (list == null || list.isEmpty) continue;
        return list.removeAt(_random.nextInt(list.length));
      }
    }
    return null;
  }

  void answer(int chosen) {
    final item = _current;
    if (item == null) return;
    final a = PlacementAnswer(item, chosen);
    answers.add(a);
    _level = (a.correct ? _level + 1 : _level - 1).clamp(
      0,
      levelCodes.length - 1,
    );
    _current = _pick();
  }

  PlacementResult result(Day today) =>
      placementResult(levelCodes, answers, today);
}

/// المستوى المقترح: بعد آخر مستوى متقَن (70% من [placementMinAnswers] أسئلة
/// على الأقل)، وما يفوتش آخر مستوى عندو محتوى. ما أتقن حتى مستوى: الأول.
PlacementResult placementResult(
  List<String> levelCodes,
  List<PlacementAnswer> answers,
  Day today,
) {
  int pct(Iterable<PlacementAnswer> list) => list.isEmpty
      ? 0
      : list.where((a) => a.correct).length * 100 ~/ list.length;

  var mastered = -1;
  for (var l = 0; l < levelCodes.length; l++) {
    final atLevel = answers.where((a) => a.item.levelCode == levelCodes[l]);
    if (atLevel.length >= placementMinAnswers &&
        pct(atLevel) >= placementMasteryPercent) {
      mastered = l;
    }
  }
  final placed = min(mastered + 1, levelCodes.length - 1);
  return PlacementResult(
    levelCode: levelCodes[placed],
    percent: pct(answers),
    skillPercents: {
      for (final s in PlacementSkill.values)
        if (answers.any((a) => a.item.skill == s))
          s: pct(answers.where((a) => a.item.skill == s)),
    },
    takenOn: today,
  );
}

/// الجملة تحت النتيجة. المستويات اللي قبل [levelCode] تتذكر كان فمّا منها
/// برك ([levelCodes] بترتيب الكورس): في أول مستوى (A0) ما فمّا شي قبلو.
String placementResultNote(
  AppLocalizations l10n,
  String levelCode,
  List<String> levelCodes,
) {
  final level = '\u2066$levelCode\u2069';
  return levelCodes.indexOf(levelCode) > 0
      ? l10n.placementNoteWithReview(level)
      : l10n.placementNote(level);
}
