/// المعارك بين الطلبة: زوز يلعبو نفس الـ10 أسئلة (`ChallengeCatalog`) كل
/// واحد وقتاش يحبّ. حسابات برك، بلا Firebase وبلا واجهة. نفس الحدود في
/// `firestore.rules`.
library;

import 'dart:math';

import 'challenge.dart';

/// المعركة تتلعب في المدّة هذي؛ بعدها اللي ما لعبش خسر.
const battleLifetime = Duration(days: 7);

/// بعد المدّة هذي تتحذف من الخادم.
const battleKeepFor = Duration(days: 30);

/// من البداية للنتيجة، بوقت الخادم: 150 ثانية للأسئلة والباقي للشبكة.
const battleTimeLimit = Duration(minutes: 3);

/// السكتات بين الأسئلة والشبكة، ما تتحسبش على الطالب. القواعد تقبل 15.
const battleTimeSlack = Duration(seconds: 6);

/// معرّف طالب حذف حسابو.
const deletedStudent = 'deleted';

/// بلا جواب (الوقت وفى ولا خرج).
const battleNoAnswer = -1;

const battleCodeLength = 8;

/// بلا O و0 وI و1: يتقراو بالغلط.
const _codeLetters = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

String newBattleCode(Random random) => [
  for (var i = 0; i < battleCodeLength; i++)
    _codeLetters[random.nextInt(_codeLetters.length)],
].join();

/// رمز المعركة في [text]: الرمز وحدو (حتى بمسافات ولا حروف صغيرة)، ولا
/// الرسالة الكل كيف وصلت من صاحبو. null كان ما فماش.
String? findBattleCode(String text) {
  final whole = text.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
  if (RegExp('^[$_codeLetters]{$battleCodeLength}\$').hasMatch(whole)) {
    return whole;
  }
  // في رسالة: كلمة وحدها بحروف كبيرة، موش وسط كلمة.
  return RegExp(
    '(?<![A-Za-z0-9])[$_codeLetters]{$battleCodeLength}(?![A-Za-z0-9])',
  ).firstMatch(text)?.group(0);
}

/// نتيجة طرف. [ms] وقت الأجوبة.
class BattleScore {
  const BattleScore({
    required this.points,
    required this.correct,
    required this.ms,
  });

  factory BattleScore.of({required int correct, required Duration elapsed}) =>
      BattleScore(
        points: challengePoints(correct: correct, elapsed: elapsed),
        correct: correct,
        ms: elapsed.inMilliseconds,
      );

  factory BattleScore.fromJson(Map<String, Object?> json) => BattleScore(
    points: (json['points']! as num).toInt(),
    correct: (json['correct']! as num).toInt(),
    ms: (json['ms']! as num).toInt(),
  );

  final int points;
  final int correct;
  final int ms;

  Map<String, Object?> toJson() => {
    'points': points,
    'correct': correct,
    'ms': ms,
  };
}

/// نتيجة مسجّلة لطالب آخر، من معركة عشوائية [battleId].
class BattleGhost {
  const BattleGhost({
    required this.battleId,
    required this.uid,
    required this.score,
  });

  final String battleId;
  final String uid;
  final BattleScore score;
}

/// وين وصل الطالب نفسو في المعركة.
enum BattleTurn {
  /// ينجم يلعب.
  play,

  /// بعث نتيجتو.
  done,

  /// بدا وما بعثش في الوقت.
  forfeited,

  /// فاتت المدّة وما لعبش.
  missed,

  /// بدا ومازال وقتو يمشي (في هاتف آخر، ولا التطبيق تسكّر).
  running,
}

enum BattleOutcome { waiting, won, lost, draw }

/// خصم في معركة، كيف يشوفو الطالب.
class BattleOpponent {
  const BattleOpponent({
    required this.uid,
    required this.score,
    required this.finished,
    this.recorded = false,
  });

  final String uid;

  /// null = ما لعبش (مازال، ولا فاتو الوقت كان [finished]).
  final BattleScore? score;
  final bool finished;

  /// نتيجة مسجّلة ([BattleGhost]).
  final bool recorded;
}

class Battle {
  const Battle({
    required this.id,
    required this.levelCode,
    required this.quarter,
    required this.setId,
    required this.order,
    required this.open,
    required this.host,
    required this.createdAt,
    this.guest = '',
    this.hostStartedAt,
    this.guestStartedAt,
    this.hostScore,
    this.guestScore,
    this.ghost,
  });

  /// الرمز اللي يبعثو لصاحبو.
  final String id;
  final String levelCode;
  final int quarter;
  final String setId;

  /// ترتيب الأسئلة، نفسو للزوز: أرقامها في المجموعة.
  final List<int> order;

  /// عشوائية: أيّ طالب من نفس الربع ينجم يدخل. false = بالرمز برك.
  final bool open;
  final String host;

  /// فارغ = البلاصة مازالت فارغة.
  final String guest;
  final DateTime createdAt;
  final DateTime? hostStartedAt;
  final DateTime? guestStartedAt;
  final BattleScore? hostScore;
  final BattleScore? guestScore;
  final BattleGhost? ghost;

  bool isExpired(DateTime now) =>
      !now.isBefore(createdAt.add(battleLifetime));

  bool includes(String uid) => host == uid || guest == uid;

  BattleScore? scoreOf(String uid) => host == uid
      ? hostScore
      : guest == uid
      ? guestScore
      : null;

  DateTime? startedAt(String uid) => host == uid
      ? hostStartedAt
      : guest == uid
      ? guestStartedAt
      : null;

  BattleTurn turnOf(String uid, DateTime now) {
    if (scoreOf(uid) != null) return BattleTurn.done;
    if (startedAt(uid) case final at?) {
      return now.isBefore(at.add(battleTimeLimit))
          ? BattleTurn.running
          : BattleTurn.forfeited;
    }
    return uid == deletedStudent || isExpired(now)
        ? BattleTurn.missed
        : BattleTurn.play;
  }

  /// خصوم [uid]: الطالب الآخر كان دخل، والنتيجة المسجّلة (لصاحب المعركة).
  List<BattleOpponent> opponentsOf(String uid, DateTime now) {
    BattleOpponent student(String other, BattleScore? score) => BattleOpponent(
      uid: other,
      score: score,
      finished: switch (turnOf(other, now)) {
        BattleTurn.play || BattleTurn.running => false,
        _ => true,
      },
    );
    return [
      if (host == uid) ...[
        if (guest.isNotEmpty) student(guest, guestScore),
        if (ghost case final g?)
          BattleOpponent(
            uid: g.uid,
            score: g.score,
            finished: true,
            recorded: true,
          ),
      ] else
        student(host, hostScore),
    ];
  }

  /// نتيجة [uid] ضدّ [opponent]: النقاط برك. اللي ما لعبش أقلّ من 0 نقطة.
  BattleOutcome outcome(String uid, BattleOpponent opponent, DateTime now) {
    final turn = turnOf(uid, now);
    if (turn == BattleTurn.play ||
        turn == BattleTurn.running ||
        !opponent.finished) {
      return BattleOutcome.waiting;
    }
    final mine = scoreOf(uid)?.points ?? -1;
    final theirs = opponent.score?.points ?? -1;
    return mine > theirs
        ? BattleOutcome.won
        : mine < theirs
        ? BattleOutcome.lost
        : BattleOutcome.draw;
  }

  bool wonBy(String uid, DateTime now) => opponentsOf(
    uid,
    now,
  ).any((o) => outcome(uid, o, now) == BattleOutcome.won);

  Battle copyWith({
    String? guest,
    DateTime? hostStartedAt,
    DateTime? guestStartedAt,
    BattleScore? hostScore,
    BattleScore? guestScore,
    String? host,
    BattleGhost? ghost,
  }) => Battle(
    id: id,
    levelCode: levelCode,
    quarter: quarter,
    setId: setId,
    order: order,
    open: open,
    createdAt: createdAt,
    host: host ?? this.host,
    guest: guest ?? this.guest,
    hostStartedAt: hostStartedAt ?? this.hostStartedAt,
    guestStartedAt: guestStartedAt ?? this.guestStartedAt,
    hostScore: hostScore ?? this.hostScore,
    guestScore: guestScore ?? this.guestScore,
    ghost: ghost ?? this.ghost,
  );
}

/// الوقت اللي يتبعث: وقت الأجوبة، ولا أكثر كان المعركة طوّلت (التطبيق في
/// الخلفية، شبكة بطيئة). [sinceStart] من الضغط على «ابدأ» لتوّا.
Duration battleElapsed(Duration answering, Duration sinceStart) {
  final wall = sinceStart - battleTimeSlack;
  return wall > answering ? wall : answering;
}

/// شنوّة يلقى الطالب كي يطلب معركة عشوائية، من معارك الربع [pool]: طالب
/// يستنّى خصم ([join])، ولا نتيجة مسجّلة ([ghost] من [source])، ولا شي.
/// المجموعات اللي ما لعبهاش قبل ([playedSets]) الأولى.
({Battle? join, BattleGhost? ghost, Battle? source}) pickRandomBattle(
  List<Battle> pool, {
  required String uid,
  required DateTime now,
  required Set<String> playedSets,
  required Set<String> openSets,
  required Random random,
}) {
  final others = [
    for (final b in pool)
      if (b.open && !b.includes(uid) && openSets.contains(b.setId)) b,
  ];
  // طالب يستنّى خصم، ونتيجتو جاهزة: الأقدم الأوّل.
  final waiting =
      [
        for (final b in others)
          if (b.guest.isEmpty &&
              b.hostScore != null &&
              b.host != deletedStudent &&
              !b.isExpired(now))
            b,
      ]..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  if (waiting.isNotEmpty) {
    final fresh = waiting.where((b) => !playedSets.contains(b.setId));
    return (
      join: fresh.firstOrNull ?? waiting.first,
      ghost: null,
      source: null,
    );
  }
  final recorded = [
    for (final b in others)
      for (final (student, score) in [
        (b.host, b.hostScore),
        (b.guest, b.guestScore),
      ])
        if (score != null && student != deletedStudent)
          (b, BattleGhost(battleId: b.id, uid: student, score: score)),
  ];
  if (recorded.isEmpty) return (join: null, ghost: null, source: null);
  final fresh = [
    for (final r in recorded)
      if (!playedSets.contains(r.$1.setId)) r,
  ];
  final choices = fresh.isEmpty ? recorded : fresh;
  final (source, ghost) = choices[random.nextInt(choices.length)];
  return (join: null, ghost: ghost, source: source);
}
