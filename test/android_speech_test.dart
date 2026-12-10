import 'dart:async';

import 'package:deutsch_master/services/android_speech.dart';
import 'package:deutsch_master/services/speech_recognizer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:speech_to_text/speech_to_text.dart';

import 'helpers.dart';

/// يجمع اللي يرجّعو [SpeechRecognizer.start].
class Session {
  final texts = <String>[];
  final ends = <SpeechEnd>[];

  Future<void> start(SpeechRecognizer r) =>
      r.start(onText: texts.add, onDone: ends.add);
}

void main() {
  test('speech_to_text: de-DE ومن غير onDevice', () {
    final o = SttRecognizer.listenOptions;
    expect(SttRecognizer.localeId, 'de-DE');
    expect(o.localeId, 'de-DE');
    expect(o.onDevice, isFalse);
    expect(o.partialResults, isTrue);
    expect(o.listenMode, ListenMode.dictation);
  });

  test('الخدمة الافتراضية متاع Google', () {
    expect(
      const SpeechInfo(
        defaultService: 'com.google.android.tts/x.GoogleTTSRecognitionService',
      ).defaultIsGoogle,
      isTrue,
    );
    expect(
      const SpeechInfo(defaultService: 'com.miui.voiceassist/x.Service')
          .defaultIsGoogle,
      isFalse,
    );
    expect(const SpeechInfo().defaultIsGoogle, isTrue);
  });

  test('الخدمة الافتراضية تخدم: نستعملوها، والنافذة ما تتحلّش', () async {
    final native = FakeNativeSpeech(dialogText: 'falsch');
    final stt = FakeRecognizer(transcript: 'Hallo');
    final r = FallbackRecognizer(native: native, stt: () => stt);
    expect(await r.initialize(), SpeechStatus.ready);
    expect(r.engine, 'stream');

    final s = Session();
    await s.start(r);
    await r.stop();
    expect(s.texts, ['Hallo']);
    expect(s.ends, [SpeechEnd.finished]);
    expect(native.dialogs, 0);
  });

  test('الافتراضية موش متاع Google: محرّك تطبيق Google مباشرة', () async {
    final native = FakeNativeSpeech(
      defaultService: 'com.miui.voiceassist/x.Service',
      googleService: true,
      googleText: 'Guten Tag',
    );
    var sttUsed = false;
    final r = FallbackRecognizer(
      native: native,
      stt: () {
        sttUsed = true;
        return FakeRecognizer();
      },
    );
    expect(await r.initialize(), SpeechStatus.ready);
    expect(sttUsed, isFalse);

    final s = Session();
    await s.start(r);
    expect(native.googleStarts, 1);
    expect(s.texts, ['Guten Tag']);
    expect(s.ends, [SpeechEnd.finished]);
  });

  test('الافتراضية موش متاع Google وتطبيق Google ناقص: الافتراضية', () async {
    final native = FakeNativeSpeech(
      defaultService: 'com.miui.voiceassist/x.Service',
    );
    var sttUsed = false;
    final r = FallbackRecognizer(
      native: native,
      stt: () {
        sttUsed = true;
        return FakeRecognizer();
      },
    );
    expect(await r.initialize(), SpeechStatus.ready);
    expect(sttUsed, isTrue);
  });

  testWidgets('التجهيز ما يجاوبش (Redmi): نافذة Google بالنص الكامل', (
    tester,
  ) async {
    final native = FakeNativeSpeech(dialogText: 'Ich heiße Anna');
    final r = FallbackRecognizer(native: native, stt: () => SilentRecognizer());
    SpeechStatus? status;
    unawaited(r.initialize().then((s) => status = s));
    await tester.pump(const Duration(seconds: 11));
    expect(status, SpeechStatus.ready);
    expect(r.engine, 'dialog');

    final s = Session();
    unawaited(s.start(r));
    await tester.pump();
    expect(native.dialogs, 1);
    expect(s.texts, ['Ich heiße Anna']);
    expect(s.ends, [SpeechEnd.complete]);
  });

  testWidgets('المحرّك عمرو ما سمع شي: جلستين فارغتين، ومن بعد النافذة', (
    tester,
  ) async {
    final native = FakeNativeSpeech(dialogText: 'Danke');
    final r = FallbackRecognizer(
      native: native,
      stt: () => SilentRecognizer(setupHangs: false),
    );
    unawaited(r.initialize());
    await tester.pump();
    expect(r.engine, 'stream');

    // الجلسة الفارغة الأولى: ترجع كيف ما هي (الطالب ينجم يكون سكت برك).
    final s = Session();
    unawaited(s.start(r));
    await tester.pump(const Duration(seconds: 11));
    expect(native.dialogs, 0);
    expect(s.ends, [SpeechEnd.noResponse]);
    expect(r.engine, 'stream');

    // الثانية: المحرّك ما يخدمش، النافذة، والجلسات الجاية كذلك.
    unawaited(s.start(r));
    await tester.pump(const Duration(seconds: 11));
    expect(native.dialogs, 1);
    expect(s.texts, ['Danke']);
    expect(s.ends, [SpeechEnd.noResponse, SpeechEnd.complete]);
    expect(r.engine, 'dialog');

    unawaited(s.start(r));
    await tester.pump();
    expect(native.dialogs, 2);
  });

  testWidgets('المحرّك خدم مرّة: السكتات ما تحلّش النافذة أبداً', (
    tester,
  ) async {
    final native = FakeNativeSpeech(dialogText: 'x');
    // الجلسة الأولى تجيب «Hallo»، اللي بعدها فارغة (الطالب ساكت).
    final r = FallbackRecognizer(
      native: native,
      stt: () => FakeRecognizer(transcript: 'Hallo'),
    );
    unawaited(r.initialize());
    await tester.pump();

    final s = Session();
    unawaited(s.start(r));
    await tester.pump();
    await r.stop();
    expect(s.texts, ['Hallo']);

    for (var i = 0; i < 3; i++) {
      unawaited(s.start(r));
      await tester.pump(const Duration(seconds: 11));
    }
    expect(native.dialogs, 0);
    expect(r.engine, 'stream');
    expect(s.ends.length, 4);
  });

  test('السكتة أطول: speech_to_text يستنّى 8 ثواني', () {
    expect(SttRecognizer.pauseFor, const Duration(seconds: 8));
    expect(SttRecognizer.listenOptions.pauseFor, SttRecognizer.pauseFor);
  });

  test('الطالب وقّف بيدو: ما تتحلّش النافذة', () async {
    final native = FakeNativeSpeech(dialogText: 'x');
    final r = FallbackRecognizer(
      native: native,
      stt: () => FakeRecognizer(transcript: ''),
    );
    await r.initialize();
    final s = Session();
    await s.start(r);
    await r.stop();
    expect(native.dialogs, 0);
    expect(s.ends, [SpeechEnd.finished]);
  });

  test('النافذة تتسكّر بلا كلام: «ما جا حتى كلام»', () async {
    final native = FakeNativeSpeech();
    final r = FallbackRecognizer(
      native: native,
      stt: () => FakeRecognizer(status: SpeechStatus.noService),
    );
    expect(await r.initialize(), SpeechStatus.ready);
    final s = Session();
    await s.start(r);
    expect(s.texts, isEmpty);
    expect(s.ends, [SpeechEnd.noResponse]);
  });

  test('الميكروفون مرفوض ولا ما فماش نافذة: السبب يرجع كيف ما هو', () async {
    final refused = FallbackRecognizer(
      native: FakeNativeSpeech(dialogText: 'x'),
      stt: () => FakeRecognizer(status: SpeechStatus.noPermission),
    );
    expect(await refused.initialize(), SpeechStatus.noPermission);

    final noDialog = FallbackRecognizer(
      native: FakeNativeSpeech(dialogAvailable: false),
      stt: () => FakeRecognizer(status: SpeechStatus.noService),
    );
    expect(await noDialog.initialize(), SpeechStatus.noService);
  });

  testWidgets('القناة ما تجاوبش: نكمّلو بالافتراضية', (tester) async {
    final r = FallbackRecognizer(
      native: _HangingNative(),
      stt: () => FakeRecognizer(),
    );
    SpeechStatus? status;
    unawaited(r.initialize().then((s) => status = s));
    await tester.pump(const Duration(seconds: 4));
    expect(status, SpeechStatus.ready);
    expect(r.engine, 'stream');
  });

  readyTests();
}

/// محرّك جلستو توفى طول بغلطة (كيف ERROR_BUSY بعد التثبيت).
class _ErrorRecognizer implements SpeechRecognizer {
  int starts = 0;

  @override
  Future<SpeechStatus> initialize() async => SpeechStatus.ready;

  @override
  Future<void> start({
    required void Function(String text) onText,
    required void Function(SpeechEnd end) onDone,
    void Function()? onReady,
  }) async {
    starts++;
    onDone(SpeechEnd.finished);
  }

  @override
  Future<void> stop() async {}
}

/// محرّك ساكت يسجّل وقتاش وقف، وقبل ولا بعد النافذة.
class _OrderedSilent extends SilentRecognizer {
  _OrderedSilent(this.log) : super(setupHangs: false);

  final List<String> log;

  @override
  Future<void> stop() async {
    log.add('stop');
    await super.stop();
  }
}

class _LoggingNative extends FakeNativeSpeech {
  _LoggingNative(this.log) : super(dialogText: 'Auf dem Tisch');

  final List<String> log;

  @override
  Future<String?> dialog() {
    log.add('dialog');
    return super.dialog();
  }
}

void readyTests() {
  testWidgets('غلطات سريعة (موش «ما جاوبش»): النافذة ما تتحلّش', (
    tester,
  ) async {
    final native = FakeNativeSpeech(dialogText: 'x');
    final engine = _ErrorRecognizer();
    final r = FallbackRecognizer(native: native, stt: () => engine);
    await r.initialize();
    final s = Session();
    for (var i = 0; i < 5; i++) {
      await s.start(r);
      await tester.pump(const Duration(seconds: 1));
    }
    expect(engine.starts, 5);
    expect(native.dialogs, 0);
    expect(r.engine, 'stream');
  });

  testWidgets('قبل النافذة: المحرّك يوقف بالكامل والميكروفون يتسيّب', (
    tester,
  ) async {
    final log = <String>[];
    final native = _LoggingNative(log);
    final r = FallbackRecognizer(
      native: native,
      stt: () => _OrderedSilent(log),
    );
    unawaited(r.initialize());
    await tester.pump();

    final s = Session();
    unawaited(s.start(r));
    await tester.pump(const Duration(seconds: 11));
    log.clear();
    unawaited(s.start(r));
    // الحدّ متاع 10 ثواني: المحرّك يوقف، والنافذة مازالت.
    await tester.pump(const Duration(seconds: 10));
    await tester.pump();
    expect(log, contains('stop'));
    expect(log, isNot(contains('dialog')));
    // بعد ما الميكروفون يتسيّب: النافذة.
    await tester.pump(FallbackRecognizer.micReleaseDelay);
    await tester.pump();
    expect(log.last, 'dialog');
    expect(log.indexOf('stop'), lessThan(log.indexOf('dialog')));
    expect(s.texts, ['Auf dem Tisch']);
  });

  test('«اقرأ الآن»: إشارة الجاهزية تعدّي من كل الطبقات', () async {
    var ready = 0;
    final r = FallbackRecognizer(
      native: FakeNativeSpeech(),
      stt: () => FakeRecognizer(transcript: 'Hallo'),
    );
    await r.initialize();
    await r.start(onText: (_) {}, onDone: (_) {}, onReady: () => ready++);
    expect(ready, 1);

    final google = FallbackRecognizer(
      native: FakeNativeSpeech(
        defaultService: 'com.miui.voiceassist/x.Service',
        googleService: true,
        googleText: 'Hallo',
      ),
      stt: FakeRecognizer.new,
    );
    await google.initialize();
    await google.start(onText: (_) {}, onDone: (_) {}, onReady: () => ready++);
    expect(ready, 2);
  });
}

class _HangingNative extends FakeNativeSpeech {
  @override
  Future<SpeechInfo> info() => Completer<SpeechInfo>().future;
}
