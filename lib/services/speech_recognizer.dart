import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'android_speech.dart';

/// حالة التعرّف على الكلام بعد التجهيز.
enum SpeechStatus {
  /// يخدم، والألماني موجود.
  ready,

  /// الطالب ما سمحش بالميكروفون.
  noPermission,

  /// ما فماش خدمة تعرّف على الكلام في الهاتف (مثلاً تطبيق Google ناقص).
  noService,

  /// الخدمة موجودة أما الألماني موش مثبّت فيها.
  noGerman,

  /// الخدمة ما جاوبتش في الوقت ([GuardedRecognizer.setupTimeout]).
  noResponse,
}

/// علاش توفات جلسة الاستماع.
enum SpeechEnd {
  /// توفات عادي: سكت، ولا [SpeechRecognizer.stop]، ولا غلطة.
  finished,

  /// ما جا حتى كلام في [GuardedRecognizer.responseTimeout]: الجلسة وقفت.
  noResponse,

  /// النص الكامل جا مرّة وحدة (نافذة Google): ما نعاودوش نسمعو.
  complete,
}

/// يسمع الطالب ويكتب اللي قالو بالألماني. مفصول على speech_to_text باش
/// التستات تعوّضو.
abstract class SpeechRecognizer {
  /// يجهّز التعرّف على الكلام ويطلب إذن الميكروفون.
  Future<SpeechStatus> initialize();

  /// يبدا يسمع. [onText] يجيه كل اللي تفهم في الجلسة هاذي (يتبدّل وهو
  /// يحكي)، و[onDone] مرّة وحدة كي توفى الجلسة.
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
  });

  Future<void> stop();
}

/// يصنع التعرّف على الكلام (القراءة والنطق)، بالحدود متاع
/// [GuardedRecognizer]. في التستات يتعوّض بتعرّف وهمي.
SpeechRecognizer Function() createSpeechRecognizer = defaultSpeechRecognizer;

SpeechRecognizer defaultSpeechRecognizer() =>
    defaultTargetPlatform == TargetPlatform.android
    ? FallbackRecognizer(native: MethodChannelSpeech(), stt: SttRecognizer.new)
    : GuardedRecognizer(SttRecognizer());

/// يحطّ حدود وقت على أي [SpeechRecognizer]، باش الشاشة ما تقعدش تستنّى
/// للأبد كي خدمة الهاتف ما تجاوبش (صار في Redmi بـ Android 15).
class GuardedRecognizer implements SpeechRecognizer {
  GuardedRecognizer(this._inner);

  final SpeechRecognizer _inner;

  /// أقصى وقت للتجهيز (الإذن، الخدمة، اللغات).
  static Duration setupTimeout = const Duration(seconds: 10);

  /// أقصى وقت من بداية الاستماع لأوّل كلمة تتفهم.
  static Duration responseTimeout = const Duration(seconds: 10);

  /// الحدّ لـ [stop]: كان الخدمة علقت، ما نستنّاوهاش.
  static const _stopTimeout = Duration(seconds: 2);

  @override
  Future<SpeechStatus> initialize() async {
    try {
      return await _inner.initialize().timeout(
        setupTimeout,
        onTimeout: () => SpeechStatus.noResponse,
      );
    } on Object {
      return SpeechStatus.noService;
    }
  }

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
  }) async {
    var ended = false;
    Timer? timer;
    void end(SpeechEnd reason) {
      if (ended) return;
      ended = true;
      timer?.cancel();
      onDone(reason);
    }

    timer = Timer(responseTimeout, () {
      unawaited(stop());
      end(SpeechEnd.noResponse);
    });
    try {
      await _inner.start(
        onText: (text) {
          if (ended) return;
          if (text.trim().isNotEmpty) timer?.cancel();
          onText(text);
        },
        onDone: (_) => end(SpeechEnd.finished),
      );
    } on Object {
      end(SpeechEnd.finished);
    }
  }

  @override
  Future<void> stop() async {
    try {
      await _inner.stop().timeout(_stopTimeout);
    } on Object {
      // ما يهمّش: الجلسة موش خدّامة ولا الخدمة علقت.
    }
  }
}

/// التعرّف على الكلام في الهاتف (speech_to_text)، بالخدمة الافتراضية.
///
/// ما نسألوش على قائمة اللغات (`locales()`): في Android 13+ كي الهاتف ما
/// عندوش تعرّف «على الجهاز»، speech_to_text 7.5 ما يرجّع حتى جواب، والتجهيز
/// يقعد يستنّى (صار في Redmi بـ Android 15). نطلبو الألماني `de-DE` مباشرة،
/// من غير `onDevice`.
class SttRecognizer implements SpeechRecognizer {
  /// اللغة اللي نطلبوها ديما.
  static const localeId = 'de-DE';

  /// السكتة اللي توقّف الجلسة: الطالب يقرا ويوقف شوية بين الكلمات.
  static const pauseFor = Duration(seconds: 8);

  /// خيارات الاستماع: الألماني، بالنتائج الجزئية، ومن غير onDevice.
  static SpeechListenOptions get listenOptions => SpeechListenOptions(
    localeId: localeId,
    onDevice: false,
    partialResults: true,
    cancelOnError: true,
    listenMode: ListenMode.dictation,
    pauseFor: pauseFor,
    listenFor: const Duration(minutes: 5),
  );

  final _stt = SpeechToText();
  void Function(SpeechEnd end)? _onDone;

  void _finish() {
    final done = _onDone;
    _onDone = null;
    done?.call(SpeechEnd.finished);
  }

  @override
  Future<SpeechStatus> initialize() async {
    final ok = await _stt.initialize(
      onError: (_) => _finish(),
      onStatus: (status) {
        if (status == SpeechToText.doneStatus ||
            status == SpeechToText.notListeningStatus) {
          _finish();
        }
      },
    );
    if (!ok) {
      return await _stt.hasPermission
          ? SpeechStatus.noService
          : SpeechStatus.noPermission;
    }
    return SpeechStatus.ready;
  }

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
  }) async {
    _onDone = onDone;
    try {
      await _stt.listen(
        onResult: (r) => onText(r.recognizedWords),
        listenOptions: listenOptions,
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
