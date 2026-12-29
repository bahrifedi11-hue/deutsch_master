import 'package:flutter_tts/flutter_tts.dart';

/// يقرا جمل ألمانية بصوت. مفصول على flutter_tts باش التستات تعوّضو.
abstract class Speaker {
  /// يرجع false كان الهاتف ما فيهوش صوت ألماني.
  Future<bool> isGermanAvailable();

  /// يقرا الجمل بالترتيب ويستنّى حتى يوفى. [voices] تبدّل طبقة الصوت لكل
  /// جملة باش المتكلّمين يتفرّقو.
  Future<void> speakLines(List<String> lines, {List<int>? voices});

  Future<void> stop();
}

class TtsSpeaker implements Speaker {
  TtsSpeaker() : _tts = FlutterTts();

  final FlutterTts _tts;
  Future<void>? _setup;
  bool _stopped = false;

  static const _language = 'de-DE';

  /// طبقة الصوت لكل متكلّم (الأول عادي، الثاني أعلى، الثالث أوطى).
  static const _pitches = [1.0, 1.35, 0.78];

  Future<void> _ensureSetup() => _setup ??= () async {
    await _tts.setLanguage(_language);
    await _tts.setSpeechRate(0.42);
    await _tts.awaitSpeakCompletion(true);
  }();

  @override
  Future<bool> isGermanAvailable() async {
    try {
      final available = await _tts.isLanguageAvailable(_language);
      return available == true || available == 1;
    } on Object {
      return false;
    }
  }

  @override
  Future<void> speakLines(List<String> lines, {List<int>? voices}) async {
    await _ensureSetup();
    _stopped = false;
    for (var i = 0; i < lines.length; i++) {
      if (_stopped) return;
      final voice = voices == null ? 0 : voices[i];
      await _tts.setPitch(_pitches[voice % _pitches.length]);
      await _tts.speak(lines[i]);
      // سكتة صغيرة بين المتكلّمين.
      if (i < lines.length - 1 && !_stopped) {
        await Future<void>.delayed(const Duration(milliseconds: 500));
      }
    }
  }

  @override
  Future<void> stop() async {
    _stopped = true;
    await _tts.stop();
  }
}
