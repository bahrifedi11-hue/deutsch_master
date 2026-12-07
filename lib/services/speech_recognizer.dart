import 'dart:async';

import 'package:speech_to_text/speech_to_text.dart';

/// يسمع الطالب ويكتب اللي قالو بالألماني. مفصول على speech_to_text باش
/// التستات تعوّضو.
abstract class SpeechRecognizer {
  /// يجهّز التعرّف على الكلام ويطلب إذن الميكروفون. يرجع false كان
  /// ما يخدمش على الهاتف (ما فماش خدمة، الإذن مرفوض، ولا الألماني ناقص).
  Future<bool> initialize();

  /// يبدا يسمع. [onText] يجيه كل اللي تفهم في الجلسة هاذي (يتبدّل وهو
  /// يحكي)، و[onDone] كي توفى الجلسة (سكت برشا، ولا [stop]، ولا غلطة).
  Future<void> start({
    required void Function(String text) onText,
    required void Function() onDone,
  });

  Future<void> stop();
}

/// يصنع التعرّف على الكلام (القراءة والنطق). في التستات يتعوّض بتعرّف وهمي.
SpeechRecognizer Function() createSpeechRecognizer = SttRecognizer.new;

class SttRecognizer implements SpeechRecognizer {
  final _stt = SpeechToText();
  String? _locale;
  void Function()? _onDone;

  void _finish() {
    final done = _onDone;
    _onDone = null;
    done?.call();
  }

  @override
  Future<bool> initialize() async {
    try {
      final ok = await _stt.initialize(
        onError: (_) => _finish(),
        onStatus: (status) {
          if (status == SpeechToText.doneStatus ||
              status == SpeechToText.notListeningStatus) {
            _finish();
          }
        },
      );
      if (!ok) return false;
      final locales = await _stt.locales();
      final german = locales
          .where((l) => l.localeId.toLowerCase().startsWith('de'))
          .toList();
      if (german.isEmpty) return false;
      _locale = german
          .firstWhere(
            (l) => l.localeId.replaceAll('-', '_') == 'de_DE',
            orElse: () => german.first,
          )
          .localeId;
      return true;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function() onDone,
  }) async {
    _onDone = onDone;
    try {
      await _stt.listen(
        onResult: (r) => onText(r.recognizedWords),
        listenOptions: SpeechListenOptions(
          localeId: _locale,
          partialResults: true,
          cancelOnError: true,
          listenMode: ListenMode.dictation,
          pauseFor: const Duration(seconds: 5),
          listenFor: const Duration(minutes: 5),
        ),
      );
    } on Object {
      _finish();
    }
  }

  @override
  Future<void> stop() async {
    try {
      await _stt.stop();
    } on Object {
      // ما يهمّش: الجلسة موش خدّامة.
    }
  }
}
