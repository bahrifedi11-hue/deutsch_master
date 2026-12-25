import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

import '../models/progress_merge.dart';
import 'progress_backend.dart';

/// [ProgressBackend] فوق Cloud Firestore (`users/{uid}/progress/{part}`).
///
/// التقدّم يتكتب كنص JSON واحد: مفاتيح التمارين فيها `/`، والحقول الفردية
/// كانت تعمل آلاف الـ indexes. كل عملية transaction، يعني تحتاج الشبكة: كي
/// ما فماش، التقدّم على الهاتف ويتزامن من بعد، وما تتخزّن حتى كتابة قديمة
/// تنجم تمسح تقدّم هاتف آخر.
class FirestoreBackend implements ProgressBackend {
  FirestoreBackend() : _db = FirebaseFirestore.instance {
    // ما نخلّيوش نسخة من بيانات الحساب في ذاكرة Firestore بعد الخروج.
    _db.settings = const Settings(persistenceEnabled: false);
  }

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _doc(String uid, SyncPart part) =>
      _db.collection('users').doc(uid).collection('progress').doc(part.name);

  @override
  Future<void> update(
    String uid,
    SyncPart part,
    String? Function(RemotePart? remote) merge,
  ) => runFirestore(_db, (tx) async {
    final ref = _doc(uid, part);
    final snapshot = await tx.get(ref);
    final json = snapshot.data();
    final next = merge(
      json == null
          ? null
          : RemotePart(
              schema: (json['schema'] as num?)?.toInt() ?? 0,
              data: '${json['data']}',
            ),
    );
    if (next == null) return;
    tx.set(ref, {
      'schema': progressSchema,
      'data': next,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  });

  @override
  Future<void> deleteAll(String uid) => runFirestore(_db, (tx) async {
    for (final part in SyncPart.values) {
      tx.delete(_doc(uid, part));
    }
  });
}

const _timeout = Duration(seconds: 20);

/// transaction بحدّ وقت؛ كل فشل يولّي [SyncFailure].
Future<T> runFirestore<T>(
  FirebaseFirestore db,
  Future<T> Function(Transaction tx) body,
) => guardFirestore(() => db.runTransaction(body, timeout: _timeout));

/// عملية على Firestore بحدّ وقت؛ كل فشل يولّي [SyncFailure].
Future<T> guardFirestore<T>(Future<T> Function() action) async {
  try {
    return await action().timeout(_timeout + const Duration(seconds: 5));
  } on FirebaseException catch (e) {
    debugPrint('Firestore: ${e.code}');
    throw SyncFailure(syncProblemOf(e.code));
  } on TimeoutException {
    throw const SyncFailure(SyncProblem.offline);
  } on Object catch (e) {
    debugPrint('Firestore: $e');
    throw const SyncFailure(SyncProblem.unknown);
  }
}

/// رموز أخطاء Firestore.
@visibleForTesting
SyncProblem syncProblemOf(String code) => switch (code) {
  'unavailable' ||
  'deadline-exceeded' ||
  'aborted' ||
  'cancelled' => SyncProblem.offline,
  'permission-denied' || 'unauthenticated' => SyncProblem.denied,
  _ => SyncProblem.unknown,
};
