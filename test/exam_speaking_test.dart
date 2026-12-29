import 'dart:typed_data';

import 'package:deutsch_master/data/exams/goethe_a1_01.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/screens/exams/exam_screen.dart';
import 'package:deutsch_master/services/speaker.dart';
import 'package:deutsch_master/services/voice_player.dart';
import 'package:deutsch_master/services/voice_recorder.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers.dart';

class _Recorder implements VoiceRecorder {
  _Recorder(this.max);

  static bool allowed = true;
  static _Recorder? last;
  final Duration max;
  int starts = 0;
  int stops = 0;

  @override
  Future<bool> start() async {
    starts++;
    return allowed;
  }

  @override
  Future<Uint8List?> stop() async {
    stops++;
    return Uint8List.fromList([1, 2, 3]);
  }

  @override
  Future<void> dispose() async {}
}

class _Player implements VoicePlayer {
  static final played = <Uint8List>[];

  @override
  Future<bool> play(Uint8List wav) async {
    played.add(wav);
    return true;
  }

  @override
  Future<void> stop() async {}
}

void main() {
  late FakeSpeaker speaker;
  final section = goetheA1Exam01.sections.last as SpeakingSection;
  final task = section.tasks.first;

  setUp(() {
    speaker = FakeSpeaker();
    ExamScreen.createSpeaker = () => speaker;
    createVoiceRecorder = (max) => _Recorder.last = _Recorder(max);
    createVoicePlayer = _Player.new;
    _Recorder.allowed = true;
    _Player.played.clear();
  });
  tearDown(() {
    ExamScreen.createSpeaker = TtsSpeaker.new;
    createVoiceRecorder = MicRecorder.new;
    createVoicePlayer = NativeVoicePlayer.new;
  });

  Finder byKey(String key) => find.byKey(ValueKey('$key-${task.id}'));

  Future<void> openSpeaking(WidgetTester tester) async {
    await pumpApp(tester);
    await tester.tap(find.text('امتحانات').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.byKey(const ValueKey('debug-unlock-exams')));
    await tapVisible(tester, find.byKey(const ValueKey('exam-goethe-A1-1')));
    await tapVisible(tester, find.text('ابدأ التدريب'));
    for (var i = 0; i < 3; i++) {
      await tapVisible(tester, find.text('ابدأ القسم'));
      await tapVisible(tester, find.text('إنهاء القسم'));
      if (i < 2) await tapVisible(tester, find.text('إنهاء القسم').last);
    }
    expect(find.textContaining('لا يُحفظ التسجيل'), findsOneWidget);
    await tapVisible(tester, find.text('ابدأ القسم'));
  }

  testWidgets('يسجّل، يسمع روحو، ومن بعد النموذج والقائمة؛ بلا حفظ', (
    tester,
  ) async {
    await openSpeaking(tester);
    expect(byKey('model-answer'), findsNothing);
    expect(byKey('listen'), findsNothing);

    await tapVisible(tester, byKey('record'));
    expect(find.text('أنهِ التسجيل'), findsOneWidget);
    // النموذج ما يتحلّش وقت التسجيل.
    expect(byKey('model'), findsNothing);
    await tapVisible(tester, byKey('record'));
    expect(_Recorder.last!.max, task.answerTime);
    expect(_Recorder.last!.stops, 1);

    await tapVisible(tester, byKey('listen'));
    expect(_Player.played.single, [1, 2, 3]);

    await tapVisible(tester, byKey('model'));
    expect(byKey('model-answer'), findsOneWidget);
    await tapVisible(tester, byKey('read'));
    expect(speaker.spoken.last, [for (final l in task.model) l.text]);
    final check = find.byKey(ValueKey('check-${task.id}-0'));
    await tapVisible(tester, check);
    expect(tester.widget<CheckboxListTile>(check).value, isTrue);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getKeys().where((k) => k.contains('speak')), isEmpty);
  });

  testWidgets('التسجيل يوقف وحدو كي يوفى الوقت', (tester) async {
    await openSpeaking(tester);
    await tester.ensureVisible(byKey('record'));
    await tester.tap(byKey('record'));
    await tester.pump();
    await tester.pump(task.answerTime);
    await tester.pumpAndSettle();
    expect(_Recorder.last!.stops, 1);
    expect(byKey('listen'), findsOneWidget);
  });

  testWidgets('الميكروفون مرفوض: رسالة، والنموذج يتحلّ بلا تسجيل', (
    tester,
  ) async {
    _Recorder.allowed = false;
    await openSpeaking(tester);
    await tapVisible(tester, byKey('record'));
    expect(byKey('speaking-problem'), findsOneWidget);
    await tapVisible(tester, byKey('model'));
    expect(byKey('model-answer'), findsOneWidget);
  });
}
