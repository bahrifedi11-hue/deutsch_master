import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/battle.dart';
import 'battle_backend.dart';
import 'firestore_backend.dart' show guardFirestore, runFirestore;

/// [BattleBackend] فوق Cloud Firestore، بلا Cloud Functions (خطة Spark):
///
/// - `battles/{code}` = الأسئلة وترتيبها، الطرفين، والنتيجتين. بلا أجوبة.
/// - `users/{uid}/battle/answers` = أجوبة آخر معركة؛ `firestore.rules`
///   تصحّحها وتحسب الوقت، وترفض نقاط أخرى.
///
/// كل كتابة transaction: بلا شبكة تفشل، وما تتكتبش من بعد وحدها (بداية
/// متأخّرة كانت تخسّر الطالب).
class FirestoreBattles implements BattleBackend {
  FirestoreBattles() : _db = FirebaseFirestore.instance;

  static const _page = 20;
  static const _server = GetOptions(source: Source.server);

  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _battles =>
      _db.collection('battles');

  DocumentReference<Map<String, dynamic>> _answers(String uid) =>
      _db.collection('users').doc(uid).collection('battle').doc('answers');

  static BattleScore? _score(Object? json) =>
      json is Map ? BattleScore.fromJson(json.cast()) : null;

  static DateTime? _time(Object? value) =>
      value is Timestamp ? value.toDate() : null;

  static Battle _battle(String id, Map<String, dynamic> json) => Battle(
    id: id,
    levelCode: '${json['level']}',
    quarter: (json['quarter'] as num).toInt(),
    setId: '${json['set']}',
    order: [for (final n in json['order'] as List) (n as num).toInt()],
    open: json['open'] == true,
    host: '${json['host']}',
    guest: '${json['guest']}',
    createdAt: _time(json['createdAt']) ?? DateTime.now(),
    hostStartedAt: _time(json['hostStartedAt']),
    guestStartedAt: _time(json['guestStartedAt']),
    hostScore: _score(json['hostScore']),
    guestScore: _score(json['guestScore']),
    ghost: switch (json['ghost']) {
      final Map<dynamic, dynamic> g => BattleGhost(
        battleId: '${g['battle']}',
        uid: '${g['uid']}',
        score: _score(g['score'])!,
      ),
      _ => null,
    },
  );

  static List<Battle> _all(QuerySnapshot<Map<String, dynamic>> page) => [
    for (final d in page.docs) _battle(d.id, d.data()),
  ];

  Query<Map<String, dynamic>> _latest(Query<Map<String, dynamic>> query) =>
      query.orderBy('createdAt', descending: true).limit(_page);

  @override
  Future<List<Battle>> mine(String uid) => guardFirestore(() async {
    final pages = await Future.wait([
      for (final side in ['host', 'guest'])
        _latest(_battles.where(side, isEqualTo: uid)).get(_server),
    ]);
    return [for (final p in pages) ..._all(p)]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  });

  @override
  Future<Battle?> load(String id) => guardFirestore(() async {
    final json = (await _battles.doc(id).get(_server)).data();
    return json == null ? null : _battle(id, json);
  });

  @override
  Future<List<Battle>> pool(String levelCode, int quarter) =>
      guardFirestore(
        () async => _all(
          await _latest(
            _battles
                .where('open', isEqualTo: true)
                .where('level', isEqualTo: levelCode)
                .where('quarter', isEqualTo: quarter),
          ).get(_server),
        ),
      );

  @override
  Future<void> create(Battle battle) => runFirestore(_db, (tx) async {
    tx.set(_battles.doc(battle.id), {
      'level': battle.levelCode,
      'quarter': battle.quarter,
      'set': battle.setId,
      'order': battle.order,
      'open': battle.open,
      'host': battle.host,
      'guest': '',
      'createdAt': FieldValue.serverTimestamp(),
      'hostStartedAt': null,
      'guestStartedAt': null,
      'hostScore': null,
      'guestScore': null,
      'ghost': switch (battle.ghost) {
        final g? => {
          'battle': g.battleId,
          'uid': g.uid,
          'score': g.score.toJson(),
        },
        null => null,
      },
    });
  });

  @override
  Future<Battle?> join(String id, String uid) => runFirestore(_db, (tx) async {
    final ref = _battles.doc(id);
    final json = (await tx.get(ref)).data();
    if (json == null) return null;
    final battle = _battle(id, json);
    if (battle.includes(uid)) return battle;
    if (battle.guest.isNotEmpty) return null;
    tx.update(ref, {'guest': uid});
    return battle.copyWith(guest: uid);
  });

  /// المعركة، و«host» ولا «guest». طالب موش فيها: ممنوع.
  Future<(Battle, String)> _side(
    Transaction tx,
    DocumentReference<Map<String, dynamic>> ref,
    String uid,
  ) async {
    final json = (await tx.get(ref)).data();
    final battle = json == null ? null : _battle(ref.id, json);
    if (battle == null || !battle.includes(uid)) {
      throw FirebaseException(
        plugin: 'cloud_firestore',
        code: 'permission-denied',
      );
    }
    return (battle, battle.host == uid ? 'host' : 'guest');
  }

  @override
  Future<Battle> start(String id, String uid) => runFirestore(_db, (tx) async {
    final ref = _battles.doc(id);
    final (battle, side) = await _side(tx, ref, uid);
    if (battle.startedAt(uid) != null) return battle;
    tx.update(ref, {'${side}StartedAt': FieldValue.serverTimestamp()});
    final now = DateTime.now();
    return side == 'host'
        ? battle.copyWith(hostStartedAt: now)
        : battle.copyWith(guestStartedAt: now);
  });

  @override
  Future<Battle> finish(
    String id,
    String uid,
    List<int> answers,
    BattleScore score,
  ) => runFirestore(_db, (tx) async {
    final ref = _battles.doc(id);
    final (battle, side) = await _side(tx, ref, uid);
    if (battle.scoreOf(uid) != null) return battle;
    tx
      ..set(_answers(uid), {
        'battle': id,
        'answers': answers,
        'updatedAt': FieldValue.serverTimestamp(),
      })
      ..update(ref, {'${side}Score': score.toJson()});
    return side == 'host'
        ? battle.copyWith(hostScore: score)
        : battle.copyWith(guestScore: score);
  });

  @override
  Future<void> cleanUp(String uid, DateTime before) =>
      guardFirestore(() async {
        final batch = _db.batch();
        var found = false;
        for (final side in ['host', 'guest']) {
          final old = await _latest(
            _battles
                .where(side, isEqualTo: uid)
                .where('createdAt', isLessThan: Timestamp.fromDate(before)),
          ).get(_server);
          for (final d in old.docs) {
            batch.delete(d.reference);
            found = true;
          }
        }
        if (found) await batch.commit();
      });

  @override
  Future<void> erase(String uid) => guardFirestore(() async {
    for (final field in ['host', 'guest', 'ghost.uid']) {
      while (true) {
        final page = await _battles
            .where(field, isEqualTo: uid)
            .limit(100)
            .get(_server);
        if (page.docs.isEmpty) break;
        final batch = _db.batch();
        for (final d in page.docs) {
          batch.update(d.reference, {field: deletedStudent});
        }
        await batch.commit();
      }
    }
    await _answers(uid).delete();
  });
}
