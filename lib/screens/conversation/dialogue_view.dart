import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../services/speaker.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';

/// الحوار النموذجي بفقاعات: المتكلّم الأوّل أبيض والثاني أسود. يتسمع كامل
/// بصوتين (والجملة اللي تتقرا بحدّ أحمر)، ولا جملة بالضغط عليها.
class DialogueView extends StatefulWidget {
  const DialogueView({super.key, required this.lines, this.playLabel});

  final List<DialogueLine> lines;

  /// نص زرّ التشغيل؛ null: «استمع إلى الحوار».
  final String? playLabel;

  @override
  State<DialogueView> createState() => _DialogueViewState();
}

class _DialogueViewState extends State<DialogueView> {
  Speaker? _speaker;
  bool _translated = true;

  /// الجملة اللي تتقرا توّا، ولا null.
  int? _playing;
  bool _playingAll = false;

  /// تشغيل جديد يلغي اللي قبلو.
  int _run = 0;

  late final String _first = widget.lines.first.speaker;

  @override
  void dispose() {
    _run++;
    _speaker?.stop();
    super.dispose();
  }

  Future<void> _play(int from, int to) async {
    final run = ++_run;
    final speaker = _speaker ??= SpeakButton.createSpeaker();
    setState(() => _playingAll = to - from > 1);
    try {
      await speaker.stop();
      for (var i = from; i < to; i++) {
        if (run != _run) return;
        setState(() => _playing = i);
        final line = widget.lines[i];
        await speaker.speakLines(
          [line.german],
          voices: [line.speaker == _first ? 0 : 1],
        );
      }
    } on Object {
      if (mounted && run == _run) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(context.l10n.speakFailed)));
      }
    } finally {
      if (mounted && run == _run) _reset();
    }
  }

  void _reset() => setState(() {
    _playing = null;
    _playingAll = false;
  });

  void _stop() {
    _run++;
    _speaker?.stop();
    _reset();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilledButton.icon(
          key: const ValueKey('dialogue-play'),
          style: FilledButton.styleFrom(
            // أزرار الصوت سوداء، وكي يخدم الصوت أحمر.
            backgroundColor: _playingAll ? AppColors.red : AppColors.black,
            foregroundColor: AppColors.white,
            minimumSize: const Size.fromHeight(48),
          ),
          onPressed: _playingAll ? _stop : () => _play(0, widget.lines.length),
          icon: Icon(_playingAll ? Icons.stop : Icons.play_arrow),
          label: Text(
            _playingAll
                ? l10n.stop
                : widget.playLabel ?? l10n.conversationPlayAll,
          ),
        ),
        SwitchListTile(
          key: const ValueKey('dialogue-translation'),
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.conversationShowTranslation),
          value: _translated,
          onChanged: (v) => setState(() => _translated = v),
        ),
        for (final (i, line) in widget.lines.indexed) ...[
          _Bubble(
            key: ValueKey('dialogue-line-$i'),
            line: line,
            second: line.speaker != _first,
            playing: _playing == i,
            translated: _translated,
            onTap: () => _play(i, i + 1),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    super.key,
    required this.line,
    required this.second,
    required this.playing,
    required this.translated,
    required this.onTap,
  });

  final DialogueLine line;
  final bool second;
  final bool playing;
  final bool translated;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final text = second ? AppColors.onDark : AppColors.textPrimary;
    final soft = second ? AppColors.onDarkMuted : AppColors.textSecondary;
    const corner = Radius.circular(AppRadius.card);
    const small = Radius.circular(4);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadiusDirectional.only(
        topStart: corner,
        topEnd: corner,
        bottomStart: second ? corner : small,
        bottomEnd: second ? small : corner,
      ),
      side: BorderSide(
        color: playing
            ? AppColors.red
            : second
            ? AppColors.darkCard
            : AppColors.divider,
        width: playing ? 2 : 1,
      ),
    );
    return Align(
      alignment: second
          ? AlignmentDirectional.centerEnd
          : AlignmentDirectional.centerStart,
      child: FractionallySizedBox(
        widthFactor: 0.88,
        child: Material(
          color: second ? AppColors.darkCard : AppColors.surface,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: GermanText(
                            line.speaker,
                            style: textTheme.bodySmall?.copyWith(
                              color: second
                                  ? AppColors.rewardOnDark
                                  : AppColors.red,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      Icon(
                        playing ? Icons.graphic_eq : Icons.volume_up,
                        size: 20,
                        color: playing ? AppColors.red : soft,
                        semanticLabel: context.l10n.speakListen,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  GermanText(
                    line.german,
                    style: textTheme.titleMedium?.copyWith(color: text),
                  ),
                  if (translated) ...[
                    const SizedBox(height: 4),
                    Text(
                      line.translation,
                      style: textTheme.bodyMedium?.copyWith(color: soft),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
