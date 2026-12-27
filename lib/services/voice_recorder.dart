import 'dart:async';
import 'dart:typed_data';

import 'package:record/record.dart';

import 'ai_backend.dart';

/// يسجّل صوت الطالب في الذاكرة برك (حتى ملف ما يتكتب على الهاتف).
abstract interface class VoiceRecorder {
  /// يطلب الإذن ويبدا. false: الإذن مرفوض ولا الميكروفون ما يخدمش.
  Future<bool> start();

  /// يوقف ويرجّع WAV بالشكل اللي يقبلو الخادم، ولا null كان ما تسجّل شي.
  Future<Uint8List?> stop();

  Future<void> dispose();
}

/// في التستات يتعوّض بمسجّل وهمي.
VoiceRecorder Function() createVoiceRecorder = MicRecorder.new;

const _rate = 16000;

class MicRecorder implements VoiceRecorder {
  final _recorder = AudioRecorder();
  final _pcm = BytesBuilder();
  StreamSubscription<Uint8List>? _sub;

  /// الخادم يرفض أكثر من 15 ثانية: الباقي ما يتحفظش.
  static final _maxBytes = AiBackend.maxRecording.inSeconds * _rate * 2;

  @override
  Future<bool> start() async {
    _pcm.clear();
    try {
      if (!await _recorder.hasPermission()) return false;
      final stream = await _recorder.startStream(
        const RecordConfig(
          encoder: AudioEncoder.pcm16bits,
          sampleRate: _rate,
          numChannels: 1,
        ),
      );
      _sub = stream.listen((bytes) {
        final room = _maxBytes - _pcm.length;
        if (room > 0) {
          _pcm.add(
            bytes.length <= room
                ? bytes
                : Uint8List.sublistView(bytes, 0, room),
          );
        }
      });
      return true;
    } on Exception {
      return false;
    }
  }

  @override
  Future<Uint8List?> stop() async {
    try {
      await _recorder.stop();
    } on Exception {
      // اللي تسجّل يكفي.
    }
    await _sub?.cancel();
    _sub = null;
    final pcm = _pcm.takeBytes();
    return pcm.length < _rate * 2 ~/ 5 ? null : wavOf(pcm);
  }

  @override
  Future<void> dispose() async {
    await _sub?.cancel();
    await _recorder.dispose();
  }
}

/// WAV: رأس 44 بايت + PCM 16 بت، قناة وحدة، 16 kHz.
Uint8List wavOf(Uint8List pcm) {
  final head = ByteData(44);
  void text(int at, String s) {
    for (var i = 0; i < s.length; i++) {
      head.setUint8(at + i, s.codeUnitAt(i));
    }
  }

  // عدد زوجي من البايتات: كل عيّنة بايتين.
  final data = Uint8List.sublistView(pcm, 0, pcm.length & ~1);
  text(0, 'RIFF');
  head.setUint32(4, 36 + data.length, Endian.little);
  text(8, 'WAVEfmt ');
  head.setUint32(16, 16, Endian.little);
  head.setUint16(20, 1, Endian.little);
  head.setUint16(22, 1, Endian.little);
  head.setUint32(24, _rate, Endian.little);
  head.setUint32(28, _rate * 2, Endian.little);
  head.setUint16(32, 2, Endian.little);
  head.setUint16(34, 16, Endian.little);
  text(36, 'data');
  head.setUint32(40, data.length, Endian.little);
  return (BytesBuilder()
        ..add(head.buffer.asUint8List())
        ..add(data))
      .takeBytes();
}
