import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_features.dart';
import '../services/ai_backend.dart';
import '../services/auth_service.dart';

/// ميزات الذكاء الاصطناعي: الحساب، الموافقة، وقدّاش بقى اليوم.
///
/// **الموافقة** لكل ميزة وحدها ولكل حساب، على الهاتف هذا برك (ما
/// تتزامنش): حساب آخر يتسأل من جديد. بلا موافقة ما يخرج حتى نص ولا تسجيل.
/// النصوص والأجوبة ما تتحفظش، وما تتحسبش في XP ولا في النجاح.
class AiController extends ChangeNotifier {
  AiController({required this._backend, this._user}) {
    unawaited(_load());
  }

  static const _key = 'ai.consent';

  final AiBackend _backend;
  AuthUser? _user;
  Map<String, Object?> _saved = const {};
  final _remaining = <AiFeature, int>{};

  /// الميزة تظهر في النسخة هذي ([AppFeatures.aiFeatures]).
  bool offers(AiFeature feature) => AppFeatures.aiFeatures.contains(feature);

  /// حساب ببريد مؤكَّد (الخادم يرفض غيرو).
  bool get canUse => _user?.emailVerified ?? false;

  bool hasConsent(AiFeature feature) =>
      _user != null &&
      _saved['uid'] == _user!.uid &&
      (_saved['features'] as List? ?? const []).contains(feature.name);

  List<AiFeature> get consents => [
    for (final f in AiFeature.values)
      if (hasConsent(f)) f,
  ];

  /// قدّاش بقى للطالب اليوم، ولا null قبل أوّل جواب.
  int? remaining(AiFeature feature) => _remaining[feature];

  void userChanged(AuthUser? user) {
    if (user?.uid != _user?.uid) _remaining.clear();
    _user = user;
    notifyListeners();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    try {
      _saved =
          jsonDecode(prefs.getString(_key) ?? '{}') as Map<String, Object?>;
    } on Object {
      _saved = const {};
    }
    notifyListeners();
  }

  Future<void> setConsent(AiFeature feature, bool on) async {
    final uid = _user?.uid;
    if (uid == null) return;
    _saved = {
      'uid': uid,
      'features': [
        for (final f in AiFeature.values)
          if (f == feature ? on : hasConsent(f)) f.name,
      ],
    };
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode(_saved));
  }

  Future<T> _use<T>(AiFeature feature, Future<T> Function() call) async {
    if (!offers(feature)) throw const AiFailure(AiProblem.off);
    if (!canUse || !hasConsent(feature)) {
      throw const AiFailure(AiProblem.account);
    }
    try {
      return await call();
    } on AiFailure catch (e) {
      if (e.problem == AiProblem.daily) _left(feature, 0);
      rethrow;
    } on Exception catch (e) {
      debugPrint('AI: ${e.runtimeType}');
      throw const AiFailure(AiProblem.unknown);
    }
  }

  void _left(AiFeature feature, int remaining) {
    _remaining[feature] = remaining;
    notifyListeners();
  }

  Future<AiCorrection> correct(String sentence, String language) =>
      _use(AiFeature.sentence, () async {
        final r = await _backend.correctSentence(sentence, language: language);
        _left(AiFeature.sentence, r.remaining);
        return r;
      });

  Future<AiAssessment> assess(String unitId, String text, String language) =>
      _use(AiFeature.writing, () async {
        final r = await _backend.assessWriting(
          unitId: unitId,
          text: text,
          language: language,
        );
        _left(AiFeature.writing, r.remaining);
        return r;
      });

  Future<String> heard(Uint8List wav) =>
      _use(AiFeature.pronunciation, () async {
        final r = await _backend.checkPronunciation(wav);
        _left(AiFeature.pronunciation, r.remaining);
        return r.text;
      });

  /// [turns]: المحادثة الكل قبل [message]؛ آخر 10 برك تتبعث.
  Future<AiTurn> say({
    required String topicId,
    required String level,
    required String message,
    required List<AiTurn> turns,
    required String language,
  }) => _use(AiFeature.conversation, () async {
    final r = await _backend.conversationTurn(
      topicId: topicId,
      level: level,
      message: message,
      history: turns.length > AiBackend.maxHistory
          ? turns.sublist(turns.length - AiBackend.maxHistory)
          : turns,
      language: language,
      // الموافقة على الميزة هذي ما تتعطاش بلا تأكيد العمر.
      adult: true,
    );
    _left(AiFeature.conversation, r.remaining);
    return r.turn;
  });

  Future<void> report(AiFeature feature, String text) =>
      _use(feature, () => _backend.report(feature, text));
}
