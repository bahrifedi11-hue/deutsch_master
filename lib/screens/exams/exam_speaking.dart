import 'dart:async';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exam.dart';
import '../../services/speaker.dart';
import '../../services/voice_player.dart';
import '../../services/voice_recorder.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';

enum _Mic { idle, starting, recording }

/// مهمّة محادثة: يسجّل ويسمع روحو، ومن بعد النموذج وقائمة التثبّت. التسجيل
/// في الذاكرة برك: ما يتحفظش وما يخرجش من الهاتف. بلا تقييم آلي
/// (`AppFeatures.ai` مطفي، وما فماش طلب للخادم من هنا).
class SpeakingTaskView extends StatefulWidget {
  const SpeakingTaskView({
    super.key,
    required this.task,
    required this.speaker,
  });

  final SpeakingTask task;
  final Speaker speaker;

  @override
  State<SpeakingTaskView> createState() => _SpeakingTaskViewState();
}

class _SpeakingTaskViewState extends State<SpeakingTaskView> {
  VoiceRecorder? _recorder;
  final VoicePlayer _player = createVoicePlayer();
  Timer? _clock;
  _Mic _mic = _Mic.idle;
  Duration _elapsed = Duration.zero;
  Uint8List? _recording;
  bool _playing = false;
  bool _reading = false;
  bool _showModel = false;
  String? _problem;
  final Set<int> _checked = {};

  SpeakingTask get _task => widget.task;

  @override
  void dispose() {
    _clock?.cancel();
    unawaited(_recorder?.dispose());
    if (_playing) unawaited(_player.stop());
    super.dispose();
  }

  Future<void> _record() async {
    if (_mic != _Mic.idle) return;
    setState(() {
      _mic = _Mic.starting;
      _problem = null;
      _elapsed = Duration.zero;
    });
    // الصوت اللي يخدم ما يدخلش في التسجيل.
    if (_playing) await _player.stop();
    if (_reading) await widget.speaker.stop();
    if (!mounted) return;
    final recorder = _recorder ??= createVoiceRecorder(_task.answerTime);
    final started = await recorder.start();
    if (!mounted) return;
    setState(() {
      _mic = started ? _Mic.recording : _Mic.idle;
      if (!started) _problem = context.l10n.aiMicProblem;
    });
    if (!started) return;
    _clock = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _elapsed += const Duration(seconds: 1));
      if (_elapsed >= _task.answerTime) _stop();
    });
  }

  Future<void> _stop() async {
    if (_mic != _Mic.recording) return;
    _clock?.cancel();
    setState(() => _mic = _Mic.idle);
    final wav = await _recorder!.stop();
    if (!mounted) return;
    setState(() {
      if (wav == null) {
        _problem = context.l10n.pronunciationNothingHeard;
      } else {
        _recording = wav;
      }
    });
  }

  Future<void> _listen() async {
    if (_playing) return _player.stop();
    if (_reading) await widget.speaker.stop();
    if (!mounted) return;
    setState(() => _playing = true);
    final ok = await _player.play(_recording!);
    if (!mounted) return;
    setState(() {
      _playing = false;
      if (!ok) _problem = context.l10n.speakFailed;
    });
  }

  Future<void> _readModel() async {
    if (_reading) return widget.speaker.stop();
    if (_playing) await _player.stop();
    if (!mounted) return;
    setState(() => _reading = true);
    try {
      await widget.speaker.speakLines(
        [for (final l in _task.model) l.text],
        voices: [for (final l in _task.model) l.voice],
      );
    } on Object {
      if (mounted) _problem = context.l10n.speakFailed;
    }
    if (mounted) setState(() => _reading = false);
  }

  String _time(Duration d) =>
      '${d.inMinutes}:${(d.inSeconds % 60).toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final task = _task;
    final recording = _mic == _Mic.recording;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GermanText(
          task.title,
          style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        MixedText(task.instruction, style: textTheme.bodyMedium),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GermanText(task.prompt, style: textTheme.bodyLarge),
              if (task.points.isNotEmpty) const SizedBox(height: 8),
              for (final p in task.points)
                GermanText('•  $p', style: textTheme.bodyLarge),
            ],
          ),
        ),
        if (task.phrases.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(l10n.speakingPhrases, style: textTheme.titleSmall),
          const SizedBox(height: 4),
          for (final p in task.phrases)
            GermanText('•  $p', style: textTheme.bodyMedium),
        ],
        const SizedBox(height: 14),
        FilledButton.icon(
          key: ValueKey('record-${task.id}'),
          style: FilledButton.styleFrom(
            backgroundColor: recording ? AppColors.black : AppColors.red,
            foregroundColor: AppColors.white,
            minimumSize: const Size.fromHeight(52),
          ),
          onPressed: switch (_mic) {
            _Mic.idle => _record,
            _Mic.starting => null,
            _Mic.recording => _stop,
          },
          icon: Icon(recording ? Icons.stop : Icons.mic),
          label: Text(
            recording
                ? l10n.speakingStop
                : _recording == null
                ? l10n.speakingRecord
                : l10n.speakingRecordAgain,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${_time(_elapsed)} / ${_time(task.answerTime)}',
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(
            color: recording ? AppColors.red : null,
            fontWeight: recording ? FontWeight.w700 : null,
          ),
        ),
        if (_problem case final problem?) ...[
          const SizedBox(height: 6),
          Text(
            problem,
            key: ValueKey('speaking-problem-${task.id}'),
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(color: AppColors.wrong),
          ),
        ],
        if (_recording != null && _mic == _Mic.idle) ...[
          const SizedBox(height: 8),
          FilledButton.icon(
            key: ValueKey('listen-${task.id}'),
            style: FilledButton.styleFrom(
              backgroundColor: _playing ? AppColors.red : AppColors.black,
              foregroundColor: AppColors.white,
              minimumSize: const Size.fromHeight(48),
            ),
            onPressed: _listen,
            icon: Icon(_playing ? Icons.stop : Icons.play_arrow),
            label: Text(_playing ? l10n.stop : l10n.speakingListenBack),
          ),
        ],
        if (!_showModel && _mic == _Mic.idle) ...[
          const SizedBox(height: 8),
          if (_recording != null)
            OutlinedButton(
              key: ValueKey('model-${task.id}'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              onPressed: () => setState(() => _showModel = true),
              child: Text(l10n.speakingShowModel),
            )
          else
            TextButton(
              key: ValueKey('model-${task.id}'),
              onPressed: () => setState(() => _showModel = true),
              child: Text(l10n.speakingShowModelWithout),
            ),
        ],
        if (_showModel) ...[const SizedBox(height: 16), _model(context)],
      ],
    );
  }

  Widget _model(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final l10n = context.l10n;
    final lines = _task.model;
    final dialogue = lines.any((l) => l.voice != lines.first.voice);
    return AppCard(
      key: ValueKey('model-answer-${_task.id}'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(l10n.modelAnswer, style: textTheme.titleMedium),
              ),
              IconButton(
                key: ValueKey('read-${_task.id}'),
                tooltip: _reading ? l10n.stop : l10n.speakListen,
                onPressed: _mic == _Mic.idle ? _readModel : null,
                icon: Icon(
                  _reading ? Icons.stop_circle : Icons.volume_up,
                  color: _reading ? AppColors.red : AppColors.black,
                ),
              ),
            ],
          ),
          for (final l in lines) ...[
            const SizedBox(height: 6),
            GermanText(
              dialogue ? '${l.voice == 0 ? 'A' : 'B'}: ${l.text}' : l.text,
              style: textTheme.bodyLarge,
            ),
          ],
          const SizedBox(height: 16),
          Text(l10n.speakingChecklist, style: textTheme.titleMedium),
          for (final (i, item) in _task.checklist.indexed)
            CheckboxListTile(
              key: ValueKey('check-${_task.id}-$i'),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              value: _checked.contains(i),
              onChanged: (on) => setState(
                () => on ?? false ? _checked.add(i) : _checked.remove(i),
              ),
              title: MixedText(item, style: textTheme.bodyMedium),
            ),
        ],
      ),
    );
  }
}
