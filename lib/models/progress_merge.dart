/// دمج تقدّم الهاتف مع تقدّم الحساب (docs/firebase_plan.md، القسم 2).
/// حسابات على JSON برك: بلا Firebase وبلا واجهة.
///
/// الدمج بثلاثة أطراف: `base` هي آخر نسخة تزامنت على الهاتف هذا. بيها نعرفو
/// شكون تبدّل: كان الهاتف برك تبدّل ناخذو متاعو، وكان الخادم برك ناخذو متاع
/// الخادم، وكان الزوز نستعملو قاعدة ما تخسّرش تقدّم.
library;

import 'dart:math';

import 'day.dart';
import 'exam.dart';
import 'motivation.dart';
import 'reading.dart';
import 'word_review.dart';

typedef Json = Map<String, Object?>;

/// وثائق التقدّم في الخادم (`users/{uid}/progress/{name}`). الأسماء ما
/// تتبدّلش: قواعد الأمان تقبلهم هوما برك.
enum SyncPart { core, vocab, mistakes, writing }

/// يدمج [local] مع [remote]. [base] null كي أوّل مزامنة على الهاتف هذا.
Json mergeProgress(
  SyncPart part, {
  required Json? base,
  required Json local,
  required Json remote,
}) => switch (part) {
  SyncPart.core => _mergeCore(base ?? const {}, local, remote),
  SyncPart.vocab => _mergeMaps(base, local, remote, _laterReview),
  SyncPart.mistakes => _mergeMistakes(base ?? const {}, local, remote),
  SyncPart.writing => _mergeMaps(base, local, remote, _longerText),
};

/// اللي نحفظوه على الهاتف كـ `base`: دفتر الأخطاء بلا نصوص التمارين (كبار،
/// والدمج ما يحتاجهمش).
Json compactBase(SyncPart part, Json data) => part != SyncPart.mistakes
    ? data
    : {
        for (final e in data.entries)
          e.key: {
            'added': _map(e.value)['added'],
            'correct': _map(e.value)['correct'] ?? const <Object?>[],
          },
      };

/// نفس قيمة JSON (ترتيب المفاتيح ما يهمّش).
bool sameJson(Object? a, Object? b) {
  if (a is Map && b is Map) {
    return a.length == b.length &&
        a.entries.every(
          (e) => b.containsKey(e.key) && sameJson(e.value, b[e.key]),
        );
  }
  if (a is List && b is List) {
    if (a.length != b.length) return false;
    for (var i = 0; i < a.length; i++) {
      if (!sameJson(a[i], b[i])) return false;
    }
    return true;
  }
  return a == b;
}

// ── أدوات ───────────────────────────────────────────────────────────────

Json _map(Object? v) => v is Map ? v.cast<String, Object?>() : const {};

Set<String> _strings(Object? v) => {
  if (v is List)
    for (final x in v) '$x',
};

/// يدمج عنصر بعنصر. الناقص في جهة يتاخذ من الأخرى (ما فماش حذف هنا)؛
/// [conflict] كي الزوز تبدّلو.
Json _mergeMaps(
  Json? base,
  Json local,
  Json remote,
  Object? Function(Object? local, Object? remote) conflict,
) => {
  for (final key in {...remote.keys, ...local.keys})
    key: _mergeValue(base?[key], local[key], remote[key], conflict),
};

Object? _mergeValue(
  Object? base,
  Object? local,
  Object? remote,
  Object? Function(Object? local, Object? remote) conflict,
) {
  if (local == null || sameJson(local, remote)) return remote;
  if (remote == null) return local;
  if (base != null) {
    if (sameJson(local, base)) return remote;
    if (sameJson(remote, base)) return local;
  }
  return conflict(local, remote);
}

/// الأصغر كنص: الأقدم في التواريخ `2026-12-03`.
Object? _earlier(Object? a, Object? b) => '$a'.compareTo('$b') <= 0 ? a : b;

Object? _later(Object? a, Object? b) => '$a'.compareTo('$b') >= 0 ? a : b;

T? _tryParse<T>(Object? json, T Function(Json json) parse) {
  if (json is! Map) return null;
  try {
    return parse(json.cast<String, Object?>());
  } on Object {
    return null;
  }
}

/// [remote] كان [better] يقول اللي هو أحسن، وإلا [local]. المكسور يخسر.
Object? _best<T>(
  Object? local,
  Object? remote,
  T Function(Json json) parse,
  bool Function(T remote, T local) better,
) {
  final l = _tryParse(local, parse);
  final r = _tryParse(remote, parse);
  if (r == null) return local;
  if (l == null) return remote;
  return better(r, l) ? remote : local;
}

// ── core: الدروس، الامتحانات، القراءة، تحديد المستوى، التحفيز، الخطة ────

Json _mergeCore(Json base, Json local, Json remote) {
  Json union(String key, Object? Function(Object?, Object?) conflict) =>
      _mergeMaps(null, _map(local[key]), _map(remote[key]), conflict);
  Json threeWay(String key, Object? Function(Object?, Object?) conflict) =>
      _mergeMaps(
        _map(base[key]),
        _map(local[key]),
        _map(remote[key]),
        conflict,
      );
  List<String> set(String key) =>
      {..._strings(local[key]), ..._strings(remote[key])}.toList()..sort();

  final tracks = threeWay('tracks', _furtherTrack);
  // أحسن نسبة ما تهبطش، مهما كانت الجهة اللي ربحت.
  for (final key in tracks.keys.toList()) {
    final best = [
      _map(_map(local['tracks'])[key])['bestPercent'],
      _map(_map(remote['tracks'])[key])['bestPercent'],
    ].whereType<num>();
    if (best.isEmpty) continue;
    tracks[key] = {..._map(tracks[key]), 'bestPercent': best.reduce(max)};
  }

  final merged = <String, Object?>{
    'completed': set('completed'),
    'completedOn': union('completedOn', _earlier),
    'scores': union('scores', _higher),
    'tracks': tracks,
    'levelStarts': union('levelStarts', _earlier),
    'passedLevels': set('passedLevels'),
    'examLast': union(
      'examLast',
      (l, r) => _best(
        l,
        r,
        ExamResult.fromJson,
        (r, l) => r.finishedAt.isAfter(l.finishedAt),
      ),
    ),
    // نتائج قديمة ما عندهاش «أحسن» محفوظة: آخر محاولة هي الأحسن المعروفة.
    'examBest': _mergeMaps(
      null,
      {..._map(local['examLast']), ..._map(local['examBest'])},
      {..._map(remote['examLast']), ..._map(remote['examBest'])},
      (l, r) => _best(l, r, ExamResult.fromJson, (r, l) => r.isBetterThan(l)),
    ),
    'attempts': threeWay('attempts', _moreFailures),
    'readings': union(
      'readings',
      (l, r) =>
          _best(l, r, ReadingResult.fromJson, (r, l) => r.isBetterThan(l)),
    ),
    'readingDone': union('readingDone', _earlier),
    'conversations': union('conversations', _earlier),
    'writingDone': union('writingDone', _earlier),
    'listeningDone': union('listeningDone', _earlier),
    'placement': _mergeValue(
      null,
      local['placement'],
      remote['placement'],
      (l, r) => '${_map(r)['on']}'.compareTo('${_map(l)['on']}') > 0 ? r : l,
    ),
    // ينجم يهبط بعد غياب طويل: اللي تبدّل من آخر مزامنة، وإلا الأعلى
    // (A0 < A1 < … < C1).
    'placementLevel': _mergeValue(
      base['placementLevel'],
      local['placementLevel'],
      remote['placementLevel'],
      _later,
    ),
    'placementSkipped':
        local['placementSkipped'] == true || remote['placementSkipped'] == true
        ? true
        : null,
    'comeback': _mergeValue(
      base['comeback'],
      local['comeback'],
      remote['comeback'],
      _laterComeback,
    ),
    // اختيار على الهاتف هذا ما تزامنش بعد هو الأحدث.
    'plan': _mergeValue(base['plan'], local['plan'], remote['plan'], _mine),
    'language': _mergeValue(
      base['language'],
      local['language'],
      remote['language'],
      _mine,
    ),
    'motivation': _mergeMotivation(
      _map(base['motivation']),
      _map(local['motivation']),
      _map(remote['motivation']),
    ),
  };
  return withoutEmpty(merged);
}

/// بلا القيم الفارغة، باش جهة ما فيها شي تساوي جهة فيها قوائم فارغة.
Json withoutEmpty(Json json) => {
  for (final e in json.entries)
    if (e.value != null &&
        !(e.value is Map && (e.value! as Map).isEmpty) &&
        !(e.value is List && (e.value! as List).isEmpty))
      e.key: e.value,
};

Object? _mine(Object? local, Object? remote) => local;

Object? _higher(Object? a, Object? b) =>
    (a as num? ?? 0) >= (b as num? ?? 0) ? a : b;

/// الناجح، ومن بعد اللي فيه محاولات أكثر، ومن بعد اللي كمّل الشرح.
Object? _furtherTrack(Object? local, Object? remote) {
  int rank(Json t) =>
      (t['passed'] == true ? 1000000 : 0) +
      ((t['attempts'] as num?)?.toInt() ?? 0) * 2 +
      (t['studied'] == true ? 1 : 0);
  return rank(_map(remote)) > rank(_map(local)) ? remote : local;
}

/// المحاولات الراسبة صارو بالحق: الأكثر.
Object? _moreFailures(Object? local, Object? remote) {
  num failures(Object? a) => _map(a)['failures'] as num? ?? 0;
  return failures(remote) > failures(local) ? remote : local;
}

/// آخر امتحان رجوع؛ في نفس اليوم، اللي كمّل المراجعة.
Object? _laterComeback(Object? local, Object? remote) {
  final (l, r) = (_map(local), _map(remote));
  final byDay = '${r['on']}'.compareTo('${l['on']}');
  if (byDay != 0) return byDay > 0 ? remote : local;
  return _strings(r['review']).length < _strings(l['review']).length
      ? remote
      : local;
}

// ── التحفيز ─────────────────────────────────────────────────────────────

Json _mergeMotivation(Json base, Json local, Json remote) {
  final localKeys = _strings(local['keys']);
  final remoteKeys = _strings(remote['keys']);
  final badges = _mergeMaps(
    null,
    _map(local['badges']),
    _map(remote['badges']),
    _earlier,
  );
  final tallies = _mergeMaps(
    null,
    _map(local['tallies']),
    _map(remote['tallies']),
    (l, r) => _mergeMaps(null, _map(l), _map(r), _moreAnswers),
  );
  final merged = withoutEmpty({
    'keys': {...remoteKeys, ...localKeys}.toList()..sort(),
    'xp': _mergeXp(
      base: _map(base['xp']),
      local: _map(local['xp']),
      remote: _map(remote['xp']),
      // عناصر خذات XP في الزوز (نفس الدرس على هاتفين): تتحسب مرّة وحدة.
      countedTwice: localKeys
          .difference(_strings(base['keys']))
          .intersection(remoteKeys)
          .fold(0, (sum, key) => sum + _xpOf(key)),
    ),
    'active': {
      ..._strings(remote['active']),
      ..._strings(local['active']),
    }.toList()..sort(),
    'badges': badges,
    'tallies': tallies,
    // زوز خطط في نفس النهار: متاع الهاتف هذا، كيف `plan`.
    'studyDays': _mergeMaps(
      _map(base['studyDays']),
      _map(local['studyDays']),
      _map(remote['studyDays']),
      _mine,
    ),
  });
  return merged;
}

/// قدّاش XP يعطي العنصر (المفتاح `lesson:a0-01…`).
int _xpOf(String key) => switch (key.split(':').first) {
  'lesson' => Xp.lesson,
  'ex' => Xp.exercise,
  'quiz' => Xp.quiz,
  'exam' => Xp.levelExam,
  'review' => Xp.review,
  'reading' => Xp.reading,
  'conversation' => Xp.conversation,
  'writing' => Xp.writing,
  'listening' => Xp.listening,
  'match' => Xp.wordMatch,
  // `challenge:<اليوم>:<الرقم>:<XP>`، والمعارك `battle-<الرمز>` و`win-<الرمز>`
  // في بلاصة الرقم.
  'challenge' => int.tryParse(key.split(':').last) ?? 0,
  _ => 0,
};

/// XP كل يوم = متاع الخادم + اللي تزاد على الهاتف من آخر مزامنة، بلا
/// العناصر المحسوبة مرتين، وفي حدود اليوم. مزامنة تعاودت (الجواب ما وصلش)
/// ما تضاعفش: عناصرها الكل تولّي [countedTwice].
Json _mergeXp({
  required Json base,
  required Json local,
  required Json remote,
  required int countedTwice,
}) {
  int at(Json xp, String day) => (xp[day] as num?)?.toInt() ?? 0;
  int total(Json xp) => xp.keys.fold(0, (sum, d) => sum + at(xp, d));
  final added = {
    for (final d in local.keys) d: max(0, at(local, d) - at(base, d)),
  };
  final addedTotal = added.values.fold(0, (a, b) => a + b);
  // المجموع ما يهبطش على متاع الهاتف (عنصر خذا أقلّ من قيمتو بالحدّ اليومي).
  var twice = min(
    countedTwice,
    max(0, total(remote) - (total(local) - addedTotal)),
  );
  final merged = {for (final d in remote.keys) d: at(remote, d)};
  for (final d in added.keys.toList()..sort((a, b) => b.compareTo(a))) {
    final skip = min(added[d]!, twice);
    twice -= skip;
    final before = merged[d] ?? 0;
    final next = max(before, min(Xp.dailyCap, before + added[d]! - skip));
    if (next > 0) merged[d] = next;
  }
  return merged;
}

/// `[صحيحة، المجموع]`: الأكثر إجابات. ما نجمعوهمش، باش مزامنة تعاودت ما
/// تضاعفش الإحصائيات.
Object? _moreAnswers(Object? local, Object? remote) {
  num count(Object? t, int i) =>
      t is List && t.length == 2 ? t[i] as num? ?? 0 : 0;
  final byTotal = count(remote, 1).compareTo(count(local, 1));
  final cmp = byTotal != 0
      ? byTotal
      : count(remote, 0).compareTo(count(local, 0));
  return cmp > 0 ? remote : local;
}

// ── المفردات والكتابة ───────────────────────────────────────────────────

/// آخر مراجعة هي اللي تربح؛ في نفس اليوم، الصندوق الأعلى.
Object? _laterReview(Object? local, Object? remote) =>
    _best(local, remote, WordReview.fromJson, (r, l) {
      final cmp = _reviewedOn(r).compareTo(_reviewedOn(l));
      return cmp != 0 ? cmp > 0 : r.box > l.box;
    });

/// يوم المراجعة، من الموعد الجاي وصندوقو.
Day _reviewedOn(WordReview w) => w.due.addDays(
  w.box == 0
      ? -1
      : -WordReview.intervals[min(w.box, WordReview.intervals.length) - 1],
);

/// نصّين مختلفين لنفس السؤال: الأطول.
Object? _longerText(Object? local, Object? remote) =>
    '$remote'.length > '$local'.length ? remote : local;

// ── دفتر الأخطاء ────────────────────────────────────────────────────────

/// السؤال اللي خرج من الدفتر في جهة وما تبدّلش في الأخرى يخرج من الزوز:
/// الاتحاد وحدو كان يرجّعو في كل مزامنة.
Json _mergeMistakes(Json base, Json local, Json remote) {
  String? state(Object? m) => m == null
      ? null
      : '${_map(m)['added']}|${_strings(_map(m)['correct']).join(',')}';
  final merged = <String, Object?>{};
  for (final key in {...remote.keys, ...local.keys}) {
    final (l, r, b) = (state(local[key]), state(remote[key]), state(base[key]));
    if (l == null || r == null) {
      if ((l ?? r) == b) continue;
      merged[key] = local[key] ?? remote[key];
    } else if (l == r || r == b) {
      merged[key] = local[key];
    } else if (l == b) {
      merged[key] = remote[key];
    } else {
      // تبدّل في الزوز: اللي مازال يحتاج تمرين أكثر.
      int correct(Object? m) => _strings(_map(m)['correct']).length;
      merged[key] = correct(remote[key]) < correct(local[key])
          ? remote[key]
          : local[key];
    }
  }
  return merged;
}
