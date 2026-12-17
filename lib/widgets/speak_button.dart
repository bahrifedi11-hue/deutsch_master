import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../services/speaker.dart';
import '../theme/app_colors.dart';

/// زرّ يقرا [text] بالألماني (flutter_tts، de-DE).
class SpeakButton extends StatefulWidget {
  const SpeakButton({super.key, required this.text, this.large = false});

  final String text;

  /// زرّ كبير (في تمرين السماع وفي البطاقات).
  final bool large;

  /// في التستات يتعوّض بقارئ وهمي.
  static Speaker Function() createSpeaker = TtsSpeaker.new;

  @override
  State<SpeakButton> createState() => _SpeakButtonState();
}

class _SpeakButtonState extends State<SpeakButton> {
  Speaker? _speaker;
  bool _playing = false;

  @override
  void dispose() {
    _speaker?.stop();
    super.dispose();
  }

  Future<void> _play() async {
    if (_playing) return;
    final speaker = _speaker ??= SpeakButton.createSpeaker();
    setState(() => _playing = true);
    try {
      await speaker.speakLines([widget.text]);
    } on Object {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.speakFailed)),
        );
      }
    } finally {
      if (mounted) setState(() => _playing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      _playing ? Icons.graphic_eq : Icons.volume_up,
      size: widget.large ? 40 : 24,
    );
    if (widget.large) {
      return IconButton.filled(
        tooltip: context.l10n.speakListen,
        onPressed: _play,
        padding: const EdgeInsets.all(18),
        style: IconButton.styleFrom(
          // أزرار الصوت سوداء، وكي يخدم الصوت أحمر.
          backgroundColor: _playing ? AppColors.red : AppColors.black,
          foregroundColor: AppColors.white,
        ),
        icon: icon,
      );
    }
    return IconButton(
      tooltip: context.l10n.speakListen,
      onPressed: _play,
      color: _playing ? AppColors.red : AppColors.black,
      icon: icon,
    );
  }
}
