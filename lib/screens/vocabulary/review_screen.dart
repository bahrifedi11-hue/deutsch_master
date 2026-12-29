import 'package:material_ui/material_ui.dart';

import '../../data/course.dart';
import '../../l10n/l10n.dart';
import '../../models/word.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/pronunciation_sheet.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/word_image.dart';
import '../subscription/plus_gate.dart';

/// المراجعة اليومية بالبطاقات: الكلمة بالألماني، ومن بعد قلب البطاقة
/// (المعنى، الجمع، المثال)، والطالب يقول تذكّرها ولا لا.
class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key, required this.level});

  final LevelDefinition level;

  static Future<void> open(BuildContext context, LevelDefinition level) async {
    if (!ensurePlus(context, level.code)) return;
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => ReviewScreen(level: level)));
  }

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  List<Word>? _cards;
  int _index = 0;
  bool _flipped = false;
  int _remembered = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // البطاقات تتحدّد مرة وحدة في أول الجلسة.
    _cards ??= ProgressScope.of(context).dueWords(widget.level);
  }

  void _answer(bool remembered) {
    final word = _cards![_index];
    ProgressScope.of(context).recordWordReview(word, remembered: remembered);
    setState(() {
      if (remembered) _remembered++;
      _index++;
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final cards = _cards!;
    final finished = _index >= cards.length;
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.dailyReview),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: cards.isEmpty ? 1 : _index / cards.length,
                minHeight: 6,
              ),
            ),
          ),
        ),
      ),
      body: JourneyBackdrop(
        levelCode: widget.level.code,
        child: finished
            ? _summary(cards.length)
            : _card(cards[_index], cards.length),
      ),
    );
  }

  Widget _card(Word word, int total) {
    final textTheme = Theme.of(context).textTheme;
    return StepLayout(
      key: ValueKey('card-$_index'),
      header: context.l10n.cardOf(_index + 1, total),
      bottom: !_flipped
          ? StepButton(
              label: context.l10n.flipCard,
              onPressed: () => setState(() => _flipped = true),
            )
          : Row(
              children: [
                Expanded(
                  // نسيت: أحمر مع ✗. تذكّرت: ذهبي مع ✓.
                  child: OutlinedButton.icon(
                    key: const ValueKey('review-forgot'),
                    onPressed: () => _answer(false),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      foregroundColor: AppColors.wrong,
                      side: const BorderSide(
                        color: AppColors.wrong,
                        width: 1.5,
                      ),
                    ),
                    icon: const Icon(Icons.close),
                    label: Text(context.l10n.forgot),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    key: const ValueKey('review-remembered'),
                    onPressed: () => _answer(true),
                    style: FilledButton.styleFrom(
                      minimumSize: const Size.fromHeight(52),
                      backgroundColor: AppColors.gold,
                      foregroundColor: AppColors.black,
                    ),
                    icon: const Icon(Icons.check),
                    label: Text(context.l10n.remembered),
                  ),
                ),
              ],
            ),
      child: AppCard(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            GermanText(
              word.display,
              key: const ValueKey('review-word'),
              textAlign: TextAlign.center,
              style: textTheme.headlineMedium?.copyWith(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            SpeakButton(text: word.display, large: true),
            if (_flipped) ...[
              const SizedBox(height: 20),
              const Divider(color: AppColors.divider),
              const SizedBox(height: 12),
              // بعد القلب برك: الصورة قبل تعطي المعنى.
              WordImage(word: word, height: 112),
              Text(
                word.meaning,
                key: const ValueKey('review-meaning'),
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),
              if (word.isNoun) ...[
                const SizedBox(height: 6),
                MixedText(
                  word.hasPlural
                      ? context.l10n.wordPlural('[[${word.pluralDisplay}]]')
                      : context.l10n.wordNoPlural,
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
              ],
              const SizedBox(height: 16),
              GermanText(
                word.example,
                textAlign: TextAlign.center,
                style: textTheme.titleMedium,
              ),
              Text(
                word.exampleTranslation,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                key: const ValueKey('review-pronounce'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.red,
                  side: const BorderSide(color: AppColors.red),
                ),
                onPressed: () => PronunciationSheet.show(context, word),
                icon: const Icon(Icons.mic_none),
                label: Text(context.l10n.pronunciationPractice),
              ),
            ] else ...[
              const SizedBox(height: 20),
              Text(context.l10n.reviewHint, style: textTheme.bodyMedium),
            ],
          ],
        ),
      ),
    );
  }

  Widget _summary(int total) {
    final textTheme = Theme.of(context).textTheme;
    final mastered = ProgressScope.of(context).masteredCount(widget.level);
    return StepLayout(
      header: context.l10n.reviewFinished,
      bottom: StepButton(
        label: context.l10n.back,
        onPressed: () => Navigator.of(context).pop(),
      ),
      child: Column(
        children: [
          const SizedBox(height: 32),
          const Icon(Icons.style_outlined, size: 64, color: AppColors.reward),
          const SizedBox(height: 16),
          Text(
            total == 0
                ? context.l10n.reviewNoCards
                : context.l10n.reviewSummary(
                    _remembered,
                    context.l10n.countWordsOblique(total),
                  ),
            key: const ValueKey('review-summary'),
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.reviewMastered(mastered),
            textAlign: TextAlign.center,
            style: textTheme.bodyMedium?.copyWith(height: 1.6),
          ),
        ],
      ),
    );
  }
}
