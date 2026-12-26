/// الترتيب الأسبوعي: الأسماء، الأسبوع، والبلايص. حسابات برك، بلا Firebase
/// وبلا واجهة.
library;

import 'dart:math';

import 'day.dart';
import 'motivation.dart';

/// قدّاش طالب يظهر في الترتيب.
const leaderboardSize = 50;

/// تحت العدد هذا، الترتيب يعرض جملة «ادعُ صديقاً».
const leaderboardFewStudents = 5;

/// بعد البلاصة هذي نقولو «+1000» (ونفس الحدّ في `firestore.rules`).
const leaderboardMaxRank = 1000;

/// اسم اللوحة: تاريخ الاثنين (`2026-12-21`). أسبوع جديد = لوحة فارغة، فالترتيب
/// يتصفّر وحدو من غير خادم.
String leaderboardWeek(Day today) => '${weekStart(today)}';

/// XP كل يوم في أسبوع [today]، من الاثنين. الأيام الجاية 0.
List<int> leaderboardDays(Day today, int Function(Day day) xpOn) {
  final start = weekStart(today);
  return [
    for (var i = 0; i < 7; i++)
      if (start.addDays(i) case final day when day <= today)
        xpOn(day).clamp(0, Xp.dailyCap)
      else
        0,
  ];
}

/// الرقم في «طالب 4821»، للي ما اختارش اسم. يتحسب من [uid]، فهو نفسو في كل
/// هاتف وكل أسبوع، وما يتخزّنش.
int studentNumber(String uid) {
  var hash = 17;
  for (final unit in uid.codeUnits) {
    hash = (hash * 31 + unit) % 1000003;
  }
  return 1000 + hash % 9000;
}

/// اختيارات الطالب في الترتيب (`users/{uid}`).
class LeaderboardProfile {
  const LeaderboardProfile({this.nickname = '', this.hidden = false});

  /// الاسم المستعار؛ فارغ = «طالب 4821» ([studentNumber]).
  final String nickname;

  /// ما يحبّش يظهر: ما تتكتب حتى خانة.
  final bool hidden;

  LeaderboardProfile copyWith({String? nickname, bool? hidden}) =>
      LeaderboardProfile(
        nickname: nickname ?? this.nickname,
        hidden: hidden ?? this.hidden,
      );
}

/// طالب في الترتيب.
class LeaderboardEntry {
  const LeaderboardEntry({
    required this.uid,
    required this.name,
    required this.xp,
  });

  final String uid;

  /// فارغ = «طالب 4821».
  final String name;
  final int xp;
}

/// أعلى الأسبوع، وبلاصة الطالب.
class Leaderboard {
  const Leaderboard({required this.top, this.me, this.myRank});

  final List<LeaderboardEntry> top;

  /// خانة الطالب، ولا null كان ما عندوش (بلا حساب، بلا XP، ولا مخفي).
  final LeaderboardEntry? me;

  /// بلاصتو؛ أكبر من [leaderboardMaxRank] = ما نعرفوهاش بالضبط.
  final int? myRank;

  /// بلاصة [entry] في [top]: نفس الـ XP = نفس البلاصة.
  int rankOf(LeaderboardEntry entry) =>
      top.where((e) => e.xp > entry.xp).length + 1;
}

// ── الاسم المستعار ──────────────────────────────────────────────────────

const nicknameMinLength = 3;
const nicknameMaxLength = 20;

enum NicknameProblem { length, characters, forbidden }

/// نفس الشكل في `firestore.rules`: حروف وأرقام ومسافة و«_» و«-». بلا «@» ولا
/// نقطة، باش ما يتكتبش بريد ولا رابط.
final _nicknameShape = RegExp(
  r'^[\p{L}\p{M}\p{N}_-][\p{L}\p{M}\p{N} _-]*[\p{L}\p{M}\p{N}_-]$',
  unicode: true,
);

/// أسماء ما نقبلوهاش: كلام بذيء واضح، وأسماء توحي اللي هو الإدارة. قائمة
/// بسيطة؛ الباقي يتنحّى من الـ console.
const _forbidden = [
  'admin',
  'deutschmaster',
  'fuck',
  'shit',
  'bitch',
  'nazi',
  'hitler',
  'putain',
  'salope',
  'connard',
  'scheisse',
  'arschloch',
  'hurensohn',
  'شرموط',
  'قحبه',
  'قحبة',
  'عاهره',
  'عاهرة',
];

/// بلا مسافات في الأطراف، والمسافات المتتالية وحدة.
String cleanNickname(String text) =>
    text.trim().replaceAll(RegExp(r'\s+'), ' ');

/// علاش [name] (بعد [cleanNickname]) ما يصلحش، ولا null. الفارغ يصلح.
NicknameProblem? nicknameProblem(String name) {
  if (name.isEmpty) return null;
  // القواعد تعدّ الحروف (code points)، موش UTF-16.
  final length = name.runes.length;
  if (length < nicknameMinLength || length > nicknameMaxLength) {
    return NicknameProblem.length;
  }
  if (!_nicknameShape.hasMatch(name)) return NicknameProblem.characters;
  final plain = name
      .toLowerCase()
      .replaceAll('ß', 'ss')
      .replaceAll(RegExp(r'[\p{M} _-]', unicode: true), '');
  if (_forbidden.any(plain.contains)) return NicknameProblem.forbidden;
  return null;
}

/// الأكبر في كل يوم: هاتف آخر ينجم يكون سبق.
List<int> maxDays(List<int> a, List<int> b) => [
  for (var i = 0; i < 7; i++)
    max(i < a.length ? a[i] : 0, i < b.length ? b[i] : 0),
];
