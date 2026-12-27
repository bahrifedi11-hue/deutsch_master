import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/leaderboard.dart';
import 'firestore_backend.dart' show guardFirestore, runFirestore;
import 'leaderboard_backend.dart';

/// [LeaderboardBackend] فوق Cloud Firestore، بلا Cloud Functions (خطة Spark):
///
/// - `leaderboards/{week}/entries/{uid}` = `{name, xp, days, updatedAt}`.
/// - `users/{uid}` = `{nickname, hidden, week, updatedAt}`؛ `week` = الأسبوع
///   اللي فيه آخر خانة، باش كل طالب تكون عندو خانة وحدة برك.
///
/// الحدود (300 XP في النهار، الأسبوع الحالي، خانتو برك) في `firestore.rules`.
class FirestoreLeaderboard implements LeaderboardBackend {
  FirestoreLeaderboard() : _db = FirebaseFirestore.instance;

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> _entries(String week) =>
      _db.collection('leaderboards').doc(week).collection('entries');

  DocumentReference<Map<String, dynamic>> _user(String uid) =>
      _db.collection('users').doc(uid);

  static LeaderboardEntry _entry(String uid, Map<String, dynamic> json) =>
      LeaderboardEntry(
        uid: uid,
        name: '${json['name'] ?? ''}',
        xp: (json['xp'] as num?)?.toInt() ?? 0,
      );

  static LeaderboardProfile _profile(Map<String, dynamic>? json) =>
      LeaderboardProfile(
        nickname: '${json?['nickname'] ?? ''}',
        hidden: json?['hidden'] == true,
      );

  @override
  Future<Leaderboard> load(String week, {String? uid}) =>
      guardFirestore(() async {
        final entries = _entries(week);
        // من الخادم: بلا شبكة نحبّو خطأ، موش قائمة فارغة.
        const server = GetOptions(source: Source.server);
        final page = await entries
            .orderBy('xp', descending: true)
            .limit(leaderboardSize)
            .get(server);
        final top = [for (final d in page.docs) _entry(d.id, d.data())];
        final board = Leaderboard(top: top);
        if (uid == null) return board;
        for (final e in top) {
          if (e.uid == uid) {
            return Leaderboard(top: top, me: e, myRank: board.rankOf(e));
          }
        }
        // القائمة ما تعبّاتش والطالب موش فيها: ما عندوش خانة.
        if (top.length < leaderboardSize) return board;
        final mine = (await entries.doc(uid).get(server)).data();
        if (mine == null) return board;
        final me = _entry(uid, mine);
        // قراءة وحدة تتحسب، موش قراءة لكل طالب قبلو.
        final ahead = await entries
            .where('xp', isGreaterThan: me.xp)
            .orderBy('xp', descending: true)
            .limit(leaderboardMaxRank)
            .count()
            .get();
        return Leaderboard(top: top, me: me, myRank: (ahead.count ?? 0) + 1);
      });

  @override
  Future<List<LeaderboardEntry>> justAhead(
    String week, {
    required int xp,
    required int limit,
  }) => guardFirestore(() async {
    final page = await _entries(week)
        .where('xp', isGreaterThan: xp)
        .orderBy('xp')
        .limit(limit)
        .get(const GetOptions(source: Source.server));
    return [for (final d in page.docs) _entry(d.id, d.data())];
  });

  @override
  Future<LeaderboardProfile> loadProfile(String uid) => guardFirestore(
    () async => _profile(
      (await _user(uid).get(const GetOptions(source: Source.server))).data(),
    ),
  );

  @override
  Future<LeaderboardProfile> publish(
    String uid,
    String week,
    List<int> days, {
    LeaderboardProfile? profile,
  }) => runFirestore(_db, (tx) async {
    final user = _user(uid);
    final slot = _entries(week).doc(uid);
    final saved = (await tx.get(user)).data();
    final old = (await tx.get(slot)).data();

    final next = profile ?? _profile(saved);
    final merged = maxDays(days, [
      for (final n in (old?['days'] as List?) ?? const []) (n as num).toInt(),
    ]);
    final xp = merged.fold(0, (a, b) => a + b);
    final shown = !next.hidden && xp > 0;

    final oldWeek = '${saved?['week'] ?? ''}';
    if (oldWeek.isNotEmpty && oldWeek != week) {
      tx.delete(_entries(oldWeek).doc(uid));
    }
    if (!shown) {
      if (old != null) tx.delete(slot);
    } else if (old == null || old['xp'] != xp || old['name'] != next.nickname) {
      tx.set(slot, {
        'name': next.nickname,
        'xp': xp,
        'days': merged,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    final newWeek = shown ? week : '';
    if (profile != null || oldWeek != newWeek) {
      tx.set(user, {
        'nickname': next.nickname,
        'hidden': next.hidden,
        'week': newWeek,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    }
    return next;
  });

  @override
  Future<void> erase(String uid, String week) => runFirestore(_db, (tx) async {
    final user = _user(uid);
    final oldWeek = '${(await tx.get(user)).data()?['week'] ?? ''}';
    for (final w in {week, if (oldWeek.isNotEmpty) oldWeek}) {
      tx.delete(_entries(w).doc(uid));
    }
    tx.delete(user);
  });
}
