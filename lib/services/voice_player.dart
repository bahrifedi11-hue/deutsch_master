import 'package:flutter/services.dart';

/// يسمّع تسجيل الطالب من الذاكرة (حتى ملف ما يتكتب على الهاتف).
abstract interface class VoicePlayer {
  /// يسمّع [wav] ويكمل كي يوفى ولا كي يتوقّف. false: ما خدمش.
  Future<bool> play(Uint8List wav);

  Future<void> stop();
}

/// في التستات يتعوّض بمشغّل وهمي.
VoicePlayer Function() createVoicePlayer = NativeVoicePlayer.new;

class NativeVoicePlayer implements VoicePlayer {
  static const channel = MethodChannel('deutsch_master/playback');

  @override
  Future<bool> play(Uint8List wav) async {
    try {
      return await channel.invokeMethod<bool>('play', wav) ?? false;
    } on Exception {
      return false;
    }
  }

  @override
  Future<void> stop() async {
    try {
      await channel.invokeMethod<void>('stop');
    } on Exception {
      // ما فماش حاجة تخدم.
    }
  }
}
