import 'dart:async';
import 'dart:convert';

import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/foundation.dart';

import 'ai_backend.dart';

/// [AiBackend] فوق Cloud Functions (`functions/src/index.ts`). المفاتيح في
/// الخادم: التطبيق ما يعرف حتى مزوّد.
class FunctionsAi implements AiBackend {
  FunctionsAi()
    : _functions = FirebaseFunctions.instanceFor(region: 'europe-west9');

  final FirebaseFunctions _functions;

  /// أطول من مهلة الخادم (30 ثانية)، باش الجواب ما يضيعش.
  static const _timeout = Duration(seconds: 35);

  Future<Map<Object?, Object?>> _call(
    String name,
    Map<String, Object?> data,
  ) async {
    try {
      final result = await _functions
          .httpsCallable(name, options: HttpsCallableOptions(timeout: _timeout))
          .call<Object?>(data)
          .timeout(_timeout + const Duration(seconds: 5));
      if (result.data case final Map<Object?, Object?> map) return map;
      throw const AiFailure(AiProblem.unknown);
    } on FirebaseFunctionsException catch (e) {
      debugPrint('AI: ${e.code}');
      throw AiFailure(aiProblemOf(e.code, e.details));
    } on TimeoutException {
      throw const AiFailure(AiProblem.offline);
    }
  }

  @override
  Future<AiCorrection> correctSentence(
    String sentence, {
    required String language,
  }) async => correctionFromJson(
    await _call('correctSentence', {
      'sentence': sentence,
      'language': language,
    }),
  );

  @override
  Future<AiHeard> checkPronunciation(Uint8List wav) async {
    final json = await _call('checkPronunciation', {
      'audio': base64Encode(wav),
    });
    return AiHeard(text: '${json['heard'] ?? ''}', remaining: _left(json));
  }

  @override
  Future<AiReply> conversationTurn({
    required String topicId,
    required String level,
    required String message,
    required List<AiTurn> history,
    required String language,
    required bool adult,
  }) async {
    final json = await _call('conversationTurn', {
      'scenario': topicId,
      'level': level,
      'message': message,
      'language': language,
      'adult': adult,
      'history': [
        for (final t in history)
          {'from': t.fromStudent ? 'student' : 'partner', 'text': t.text},
      ],
    });
    return AiReply(
      turn: AiTurn.partner(
        '${json['reply'] ?? ''}',
        correction: '${json['correction'] ?? ''}',
      ),
      remaining: _left(json),
    );
  }

  @override
  Future<void> report(AiFeature feature, String text) =>
      _call('reportReply', {'feature': feature.name, 'text': text});
}

int _left(Map<Object?, Object?> json) =>
    (json['remaining'] as num?)?.toInt() ?? 0;

AiCorrection correctionFromJson(Map<Object?, Object?> json) => AiCorrection(
  correct: json['correct'] == true,
  corrected: '${json['corrected'] ?? ''}',
  remaining: _left(json),
  errors: [
    if (json['errors'] case final List<Object?> errors)
      for (final e in errors)
        if (e case final Map<Object?, Object?> e)
          AiError(
            wrong: '${e['wrong'] ?? ''}',
            right: '${e['right'] ?? ''}',
            explanation: '${e['explanation'] ?? ''}',
            start: (e['start'] as num?)?.toInt() ?? -1,
          ),
  ],
);

/// السبب يجي في `details.reason` من الدوال؛ الباقي من رمز Firebase.
AiProblem aiProblemOf(String code, Object? details) {
  final reason = details is Map ? details['reason'] : null;
  return switch (reason) {
    'off' => AiProblem.off,
    'account' || 'email' => AiProblem.account,
    'minute' => AiProblem.minute,
    'daily' => AiProblem.daily,
    'global' => AiProblem.global,
    'refused' => AiProblem.refused,
    'provider' => AiProblem.offline,
    _ => switch (code) {
      'unavailable' || 'deadline-exceeded' => AiProblem.offline,
      'unauthenticated' => AiProblem.account,
      _ => AiProblem.unknown,
    },
  };
}
