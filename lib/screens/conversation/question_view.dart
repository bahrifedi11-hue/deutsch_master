import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/lesson.dart';
import '../../services/speech_recognizer.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/speech_problem.dart';

/// سؤال مفتوح: الطالب يسمعو ويجاوب بصوتو، والتطبيق يكتب اللي سمعو بلا
/// تصحيح. الميكروفون يتطلب كي يضغط الزرّ برك، وموش لازم باش يكمّل.
class QuestionView extends StatefulWidget {
  const QuestionView({
    super.key,
    required this.question,
    required this.answer,
    required this.onAnswer,
  });

  final Phrase question;

  /// آخر جواب تسمع، ولا null.
  final String? answer;
  final ValueChanged<String> onAnswer;

  @override
  State<QuestionView> createState() => _QuestionViewState();
}

enum _Mic { idle, preparing, listening }

class _QuestionViewState extends State<QuestionView> {
  SpeechRecognizer? _recognizer;
  bool _initialized = false;
  _Mic _mic = _Mic.idle;
  String _heard = '';
  String? _problem;

  @override
  void dispose() {
    if (_mic != _Mic.idle) _recognizer?.stop();
    super.dispose();
  }

  Future<void> _start() async {
    final recognizer = _recognizer ??= createSpeechRecognizer();
    setState(() {
      _mic = _Mic.preparing;
      _heard = '';
      _problem = null;
    });
    if (!_initialized) {
      final status = await recognizer.initialize();
      // ضغط «انتهيت» قبل ما يتجهّز: ما نفتحوش الميكروفون.
      if (!mounted || _mic != _Mic.preparing) return;
      if (status != SpeechStatus.ready) {
        setState(() {
          _mic = _Mic.idle;
          _problem = speechProblemText(context.l10n, status);
        });
        return;
      }
      _initialized = true;
    }
    await recognizer.start(
      onReady: () {
        if (mounted && _mic == _Mic.preparing) {
          setState(() => _mic = _Mic.listening);
        }
      },
      onText: (text) {
        if (mounted && _mic != _Mic.idle) setState(() => _heard = text);
      },
      onDone: _done,
    );
  }

  void _done([SpeechEnd end = SpeechEnd.finished]) {
    if (!mounted || _mic == _Mic.idle) return;
    final heard = _heard.trim();
    setState(() {
      _mic = _Mic.idle;
      if (heard.isEmpty) _problem = speechNoResponseText(context.l10n);
    });
    if (heard.isNotEmpty) widget.onAnswer(heard);
  }

  Future<void> _stop() async {
    await _recognizer?.stop();
    _done();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final busy = _mic != _Mic.idle;
    final heard = busy ? _heard : widget.answer ?? '';
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppCard(
          child: Row(
            children: [
              SpeakButton(text: widget.question.german),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GermanText(
                      widget.question.german,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      widget.question.translation,
                      style: textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(l10n.conversationQuestionHint, style: textTheme.bodySmall),
        const SizedBox(height: 16),
        if (_problem case final problem?) ...[
          SpeechProblemCard(text: problem, onRetry: _start),
          const SizedBox(height: 8),
          Text(l10n.conversationNoMic, style: textTheme.bodySmall),
        ] else ...[
          if (busy) ...[
            Text(
              _mic == _Mic.listening
                  ? l10n.conversationSpeakNow
                  : l10n.readingWait,
              key: ValueKey('question-${_mic.name}'),
              textAlign: TextAlign.center,
              style: textTheme.titleMedium?.copyWith(
                color: _mic == _Mic.listening
                    ? AppColors.red
                    : AppColors.locked,
              ),
            ),
            const SizedBox(height: 8),
          ],
          FilledButton.icon(
            key: ValueKey(busy ? 'question-stop' : 'question-record'),
            style: FilledButton.styleFrom(
              backgroundColor: busy ? AppColors.black : AppColors.red,
              foregroundColor: AppColors.white,
              minimumSize: const Size.fromHeight(52),
            ),
            onPressed: busy ? _stop : _start,
            icon: Icon(busy ? Icons.stop : Icons.mic),
            label: Text(
              busy
                  ? l10n.finished
                  : widget.answer == null
                  ? l10n.conversationAnswer
                  : l10n.conversationAnswerAgain,
            ),
          ),
        ],
        if (heard.isNotEmpty) ...[
          const SizedBox(height: 16),
          AppCard(
            tone: CardTone.gold,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.conversationHeard, style: textTheme.bodySmall),
                const SizedBox(height: 4),
                GermanText(
                  heard,
                  key: const ValueKey('question-heard'),
                  style: textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
