import 'dart:async';

import 'package:flutter/services.dart';

import 'speech_recognizer.dart';

/// شنوّة فمّا في الهاتف للتعرّف على الكلام (Android).
class SpeechInfo {
  const SpeechInfo({
    this.defaultService,
    this.googleService = false,
    this.dialog = false,
  });

  /// الخدمة الافتراضية (`voice_recognition_service`)، مثلاً
  /// `com.google.android.tts/...`. null كان ما عرفناهاش.
  final String? defaultService;

  /// خدمة تطبيق Google ([MethodChannelSpeech.googleApp]) مثبّتة.
  final bool googleService;

  /// فمّا نافذة تعرّف (ACTION_RECOGNIZE_SPEECH).
  final bool dialog;

  /// الخدمة الافتراضية متاع Google (ولا ما عرفناهاش: نخلّيوها).
  bool get defaultIsGoogle =>
      defaultService == null ||
      defaultService!.isEmpty ||
      defaultService!.startsWith('com.google.');
}

/// الكود الأصلي في Android (`SpeechBridge.kt`). مفصول باش التستات تعوّضو.
abstract class NativeSpeech {
  Future<SpeechInfo> info();

  /// يبدا محرّك تطبيق Google مباشرة. false كان موش موجود. [onReady] كي
  /// الميكروفون يبدا يسمع (`onReadyForSpeech`).
  Future<bool> startGoogle({
    required void Function(String text) onText,
    required void Function() onEnd,
    void Function()? onReady,
  });

  Future<void> stopGoogle();

  /// يفتح نافذة Google بالألماني ويرجّع النص (null كان تسكّرت بلا كلام).
  Future<String?> dialog();
}

/// [NativeSpeech] على القناة `deutsch_master/speech`.
class MethodChannelSpeech implements NativeSpeech {
  MethodChannelSpeech() {
    _channel.setMethodCallHandler(_onCall);
  }

  static const googleApp = 'com.google.android.googlequicksearchbox';
  static const _channel = MethodChannel('deutsch_master/speech');
  static const _language = {'language': SttRecognizer.localeId};

  void Function(String text)? _onText;
  void Function()? _onEnd;
  void Function()? _onReady;

  Future<void> _onCall(MethodCall call) async {
    switch (call.method) {
      case 'ready':
        final ready = _onReady;
        _onReady = null;
        ready?.call();
      case 'partial' || 'final':
        if (call.arguments is String) _onText?.call(call.arguments as String);
      case 'end':
        final end = _onEnd;
        _onEnd = null;
        end?.call();
    }
  }

  @override
  Future<SpeechInfo> info() async {
    final m = await _channel.invokeMapMethod<String, Object?>('info') ?? {};
    return SpeechInfo(
      defaultService: m['defaultService'] as String?,
      googleService: m['googleService'] == true,
      dialog: m['dialog'] == true,
    );
  }

  @override
  Future<bool> startGoogle({
    required void Function(String text) onText,
    required void Function() onEnd,
    void Function()? onReady,
  }) async {
    _onText = onText;
    _onEnd = onEnd;
    _onReady = onReady;
    return await _channel.invokeMethod<bool>('startGoogle', _language) ?? false;
  }

  @override
  Future<void> stopGoogle() => _channel.invokeMethod<void>('stopGoogle');

  @override
  Future<String?> dialog() =>
      _channel.invokeMethod<String>('dialog', _language);
}

/// محرّك تطبيق Google مباشرة، كي الخدمة الافتراضية موش متاع Google.
class GoogleDirectRecognizer implements SpeechRecognizer {
  GoogleDirectRecognizer(this._native);

  final NativeSpeech _native;

  @override
  Future<SpeechStatus> initialize() async =>
      (await _native.info()).googleService
      ? SpeechStatus.ready
      : SpeechStatus.noService;

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {
    final ok = await _native.startGoogle(
      onText: onText,
      onEnd: () => onDone(SpeechEnd.finished),
      onReady: onReady,
    );
    if (!ok) onDone(SpeechEnd.finished);
  }

  @override
  Future<void> stop() => _native.stopGoogle();
}

/// التعرّف على الكلام في Android، بالترتيب:
/// 1. الخدمة الافتراضية بـ speech_to_text (`de-DE`، من غير onDevice)؛ ولا
///    محرّك تطبيق Google مباشرة كي الافتراضية موش متاع Google وهو موجود.
/// 2. كان ما خدمش: نافذة Google العادية، والنص اللي ترجّعو يتصحّح
///    ([SpeechEnd.complete]). النافذة تتسكّر مع أوّل سكتة، فهي حلّ بديل برك:
///    كي التجهيز ما جاوبش، ولا [emptySessionsBeforeDialog] جلسات متتالية
///    ما جاوب فيهم المحرّك بحتى كلمة في الوقت ([SpeechEnd.noResponse]؛ جلسة
///    توفات بسرعة بغلطة ما تتحسبش) والمحرّك عمرو ما سمع شي (كيف Redmi).
///    المحرّك اللي خدم مرّة يقعد هو: سكتة الطالب موش عطل. قبل النافذة،
///    المحرّك يوقف بالكامل ويسيّب الميكروفون ([micReleaseDelay]).
///
/// المحرّك في 1 محطوط داخل [GuardedRecognizer] (حدود الوقت)، أما النافذة
/// لا: الطالب يحكي فيها قدّ ما يحب.
class FallbackRecognizer implements SpeechRecognizer {
  FallbackRecognizer({required this.native, required this.stt});

  final NativeSpeech native;
  final SpeechRecognizer Function() stt;

  static const _infoTimeout = Duration(seconds: 3);

  /// الجلسات الفارغة المتتالية قبل النافذة، كي المحرّك عمرو ما سمع شي.
  static const emptySessionsBeforeDialog = 2;

  SpeechRecognizer? _stream;
  var _dialogAvailable = false;
  var _useDialog = false;
  var _stopped = false;
  var _engineWorked = false;
  var _emptySessions = 0;

  /// المحرّك المستعمل (للتستات والتشخيص).
  String get engine => _useDialog
      ? 'dialog'
      : _stream == null
      ? 'none'
      : 'stream';

  @override
  Future<SpeechStatus> initialize() async {
    SpeechInfo info;
    try {
      info = await native.info().timeout(_infoTimeout);
    } on Object {
      info = const SpeechInfo();
    }
    _dialogAvailable = info.dialog;
    final inner = !info.defaultIsGoogle && info.googleService
        ? GoogleDirectRecognizer(native)
        : stt();
    final guarded = GuardedRecognizer(inner);
    final status = await guarded.initialize();
    if (status == SpeechStatus.ready) {
      _stream = guarded;
      _useDialog = false;
      return status;
    }
    // الطالب رفض الميكروفون: نحترمو اختيارو.
    if (status == SpeechStatus.noPermission) return status;
    if (_dialogAvailable) {
      _useDialog = true;
      return SpeechStatus.ready;
    }
    return status;
  }

  /// بعد ما المحرّك يوقف، قبل النافذة: الهاتف يسيّب الميكروفون.
  static Duration micReleaseDelay = const Duration(milliseconds: 500);

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {
    _stopped = false;
    final stream = _stream;
    if (_useDialog || stream == null) {
      return _startDialog(onText, onDone);
    }
    var heard = false;
    await stream.start(
      onText: (text) {
        if (text.trim().isNotEmpty) heard = true;
        onText(text);
      },
      onReady: onReady,
      onDone: (end) {
        if (heard) {
          _engineWorked = true;
          _emptySessions = 0;
        } else if (end != SpeechEnd.noResponse) {
          // الجلسة توفات بسرعة (غلطة، ولا الميكروفون مازال يتحلّ): موش
          // دليل اللي المحرّك ما يخدمش.
          _emptySessions = 0;
        } else if (!_stopped &&
            _dialogAvailable &&
            !_engineWorked &&
            ++_emptySessions >= emptySessionsBeforeDialog) {
          // المحرّك ما جاوب بحتى كلمة في الوقت، مرّتين: نكمّلو بالنافذة،
          // الجلسة هاذي والجايين.
          _useDialog = true;
          unawaited(_switchToDialog(stream, onText, onDone));
          return;
        }
        onDone(end);
      },
    );
  }

  /// يوقّف المحرّك بالكامل ويستنّى الميكروفون يتسيّب، ومن بعد النافذة.
  /// قبل، النافذة كانت تتحلّ والمحرّك مازال شادّ الميكروفون: «Didn't catch
  /// that».
  Future<void> _switchToDialog(
    SpeechRecognizer stream,
    void Function(String text) onText,
    void Function(SpeechEnd end) onDone,
  ) async {
    await stream.stop();
    try {
      await native.stopGoogle();
    } on Object {
      // ما فماش محرّك Google مباشر.
    }
    if (micReleaseDelay > Duration.zero) {
      await Future<void>.delayed(micReleaseDelay);
    }
    if (_stopped) {
      onDone(SpeechEnd.finished);
      return;
    }
    await _startDialog(onText, onDone);
  }

  Future<void> _startDialog(
    void Function(String text) onText,
    void Function(SpeechEnd end) onDone,
  ) async {
    String? text;
    try {
      text = await native.dialog();
    } on Object {
      text = null;
    }
    if (text != null && text.trim().isNotEmpty) {
      onText(text);
      onDone(SpeechEnd.complete);
    } else {
      onDone(SpeechEnd.noResponse);
    }
  }

  @override
  Future<void> stop() async {
    _stopped = true;
    // النافذة تتسكّر من عندها؛ المحرّك يوقف.
    if (!_useDialog) await _stream?.stop();
  }
}
