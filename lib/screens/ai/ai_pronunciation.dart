import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/ai_backend.dart';
import '../../services/read_aloud.dart';
import '../../services/voice_recorder.dart';
import '../../state/account_controller.dart';
import '../../state/ai_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/pronunciation_sheet.dart';
import 'ai_gate.dart';

enum _Mic { idle, recording, sending }

/// تقييم النطق على الإنترنت، كي تعرّف الهاتف على الكلام ما يخدمش برك
/// (الهاتف مجاني وما يخرج منو شي). الخادم يرجّع اللي تسمع، والمقارنة هنا.
class AiPronunciation extends StatelessWidget {
  const AiPronunciation({super.key, required this.target});

  final String target;

  @override
  Widget build(BuildContext context) {
    final ai = AccountScope.maybeOf(context)?.ai;
    if (ai == null || !ai.offers(AiFeature.pronunciation)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: AiGate(
        feature: AiFeature.pronunciation,
        builder: (context, ai) =>
            _Recorder(key: ValueKey(target), ai: ai, target: target),
      ),
    );
  }
}

class _Recorder extends StatefulWidget {
  const _Recorder({super.key, required this.ai, required this.target});

  final AiController ai;
  final String target;

  @override
  State<_Recorder> createState() => _RecorderState();
}

class _RecorderState extends State<_Recorder> {
  VoiceRecorder? _recorder;
  Timer? _limit;
  _Mic _mic = _Mic.idle;
  String? _message;
  AiProblem? _problem;
  ReadAloudResult? _result;

  @override
  void dispose() {
    _limit?.cancel();
    unawaited(_recorder?.dispose());
    super.dispose();
  }

  Future<void> _start() async {
    final recorder = _recorder ??= createVoiceRecorder(AiBackend.maxRecording);
    setState(() {
      _mic = _Mic.recording;
      _message = null;
      _problem = null;
      _result = null;
    });
    final started = await recorder.start();
    if (!mounted) return;
    if (!started) {
      setState(() {
        _mic = _Mic.idle;
        _message = context.l10n.aiMicProblem;
      });
      return;
    }
    _limit = Timer(AiBackend.maxRecording, _stop);
  }

  Future<void> _stop() async {
    if (_mic != _Mic.recording) return;
    _limit?.cancel();
    setState(() => _mic = _Mic.sending);
    final wav = await _recorder!.stop();
    AiProblem? problem;
    ReadAloudResult? result;
    try {
      if (wav != null) {
        final heard = await widget.ai.heard(wav);
        result = compareReading(widget.target, heard);
      }
    } on AiFailure catch (e) {
      problem = e.problem;
    }
    if (!mounted) return;
    setState(() {
      _mic = _Mic.idle;
      _problem = problem;
      _result = result;
      if (wav == null) _message = context.l10n.pronunciationNothingHeard;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final result = _result;
    return AppCard(
      key: const ValueKey('ai-pronunciation'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.aiPronunciationHint,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 10),
          if (result != null) ...[
            ColoredReading(
              text: widget.target,
              result: result,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            ResultBanner(
              good: result.percent >= pronunciationGoodPercent,
              text: result.transcript.isEmpty
                  ? l10n.pronunciationNothingHeard
                  : result.percent >= pronunciationGoodPercent
                  ? l10n.pronunciationExcellent(result.percent)
                  : l10n.pronunciationScore(result.percent),
            ),
            const SizedBox(height: 8),
          ],
          if (_message case final message?) ...[
            Text(message, key: const ValueKey('ai-mic-message')),
            const SizedBox(height: 8),
          ],
          if (_problem case final problem?) ...[
            AiProblemCard(problem: problem),
            const SizedBox(height: 8),
          ],
          FilledButton.icon(
            key: const ValueKey('ai-record'),
            style: FilledButton.styleFrom(
              backgroundColor: _mic == _Mic.recording
                  ? AppColors.black
                  : AppColors.red,
            ),
            onPressed: switch (_mic) {
              _Mic.idle => _start,
              _Mic.recording => _stop,
              _Mic.sending => null,
            },
            icon: Icon(_mic == _Mic.recording ? Icons.stop : Icons.mic_none),
            label: Text(switch (_mic) {
              _Mic.idle => l10n.aiRecord,
              _Mic.recording => l10n.finished,
              _Mic.sending => l10n.aiWaiting,
            }),
          ),
          const SizedBox(height: 6),
          AiNote(remaining: widget.ai.remaining(AiFeature.pronunciation)),
        ],
      ),
    );
  }
}
