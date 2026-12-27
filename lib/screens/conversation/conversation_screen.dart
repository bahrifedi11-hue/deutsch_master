import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../models/daily_tasks.dart';
import '../../models/lesson.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/pronunciation_sheet.dart';
import '../../widgets/speak_button.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/translation_gate.dart';
import '../subscription/plus_gate.dart';
import 'dialogue_view.dart';
import 'question_view.dart';

enum _Step { dialogue, phrases, questions }

/// موضوع محادثة في مستوى: الحوار النموذجي، ومن بعد الجمل المفيدة، ومن بعد
/// الأسئلة. الطالب ينجم ينقّز لأيّ خطوة من الشريط الفوقاني.
class ConversationScreen extends StatefulWidget {
  const ConversationScreen({
    super.key,
    required this.topicId,
    required this.levelCode,
  });

  final String topicId;
  final String levelCode;

  static Future<void> open(
    BuildContext context,
    ConversationTopic topic,
    String levelCode,
  ) async {
    if (!ensurePlus(context, levelCode)) return;
    if (!ensureTranslated(context, topic.id)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            ConversationScreen(topicId: topic.id, levelCode: levelCode),
      ),
    );
  }

  /// الموضوع الجاي في بلاصة هذا: «رجوع» يرجّع للقائمة ديما.
  static void replaceWith(
    BuildContext context,
    ConversationTopic topic,
    String levelCode,
  ) {
    if (!ensurePlus(context, levelCode)) return;
    if (!ensureTranslated(context, topic.id)) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) =>
            ConversationScreen(topicId: topic.id, levelCode: levelCode),
      ),
    );
  }

  @override
  State<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends State<ConversationScreen> {
  _Step _step = _Step.dialogue;
  int _question = 0;
  bool _finished = false;

  /// XP اللي خذاهم بالحق: 0 كي يعاود الموضوع ولا وصل للحدّ اليومي.
  int _earnedXp = 0;

  /// اللي سمعو التطبيق في كل سؤال (ما يتحفظش: يتمسح مع الشاشة).
  final Map<int, String> _answers = {};

  void _go(_Step step) => setState(() {
    _step = step;
    _finished = false;
  });

  Future<void> _finish(ConversationTopic topic) async {
    final progress = ProgressScope.of(context);
    final before = progress.xpToday;
    // الـ XP يتزاد في الحين، والانتظار للحفظ برك.
    final saved = progress.completeConversation(topic, widget.levelCode);
    setState(() {
      _finished = true;
      _earnedXp = progress.xpToday - before;
    });
    await saved;
  }

  @override
  Widget build(BuildContext context) {
    final topic = ProgressScope.of(context).conversations
        .firstWhere((t) => t.id == widget.topicId);
    final unit = topic.unit(widget.levelCode);
    return Scaffold(
      appBar: AppBar(
        // عنوان طويل يصغر، ما يتقصّش بـ«…».
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(topic.title)),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: LevelCodeBadge(code: widget.levelCode),
          ),
        ],
      ),
      body: _finished
          ? _Finished(
              topic: topic,
              levelCode: widget.levelCode,
              earnedXp: _earnedXp,
            )
          : Column(
              children: [
                _StepBar(current: _step, onSelect: _go),
                Expanded(child: _content(context, topic, unit)),
              ],
            ),
    );
  }

  Widget _content(
    BuildContext context,
    ConversationTopic topic,
    ConversationUnit unit,
  ) {
    final l10n = context.l10n;
    switch (_step) {
      case _Step.dialogue:
        return StepLayout(
          key: const ValueKey('conversation-dialogue'),
          header: l10n.conversationDialogueHint,
          bottom: StepButton(
            label: l10n.conversationToPhrases,
            onPressed: () => _go(_Step.phrases),
          ),
          child: DialogueView(lines: unit.dialogue),
        );
      case _Step.phrases:
        return StepLayout(
          key: const ValueKey('conversation-phrases'),
          header: l10n.conversationPhrasesHint,
          bottom: StepButton(
            label: l10n.conversationToQuestions,
            onPressed: () => _go(_Step.questions),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (i, p) in unit.phrases.indexed) ...[
                _PhraseCard(index: i, phrase: p),
                const SizedBox(height: 10),
              ],
            ],
          ),
        );
      case _Step.questions:
        final i = _question;
        final last = i == unit.questions.length - 1;
        return StepLayout(
          key: ValueKey('conversation-question-$i'),
          header: l10n.questionOf(i + 1, unit.questions.length),
          bottom: Row(
            children: [
              if (i > 0) ...[
                IconButton.outlined(
                  key: const ValueKey('conversation-previous'),
                  tooltip: l10n.back,
                  onPressed: () => setState(() => _question--),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: StepButton(
                  label: last ? l10n.finish : l10n.next,
                  onPressed: last
                      ? () => _finish(topic)
                      : () => setState(() => _question++),
                ),
              ),
            ],
          ),
          child: QuestionView(
            question: unit.questions[i],
            answer: _answers[i],
            onAnswer: (text) => setState(() => _answers[i] = text),
          ),
        );
    }
  }
}

/// الخطوات الثلاثة: الحالية بالأحمر، والأخرى بيضاء بحدّ رمادي.
class _StepBar extends StatelessWidget {
  const _StepBar({required this.current, required this.onSelect});

  final _Step current;
  final ValueChanged<_Step> onSelect;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Row(
        children: [
          for (final (step, label) in [
            (_Step.dialogue, l10n.conversationStepDialogue),
            (_Step.phrases, l10n.conversationStepPhrases),
            (_Step.questions, l10n.conversationStepQuestions),
          ]) ...[
            if (step != _Step.dialogue) const SizedBox(width: 8),
            Expanded(
              child: Semantics(
                button: true,
                selected: step == current,
                child: Material(
                  color: step == current ? AppColors.red : AppColors.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: AppRadius.tileAll,
                    side: BorderSide(
                      color: step == current
                          ? AppColors.red
                          : AppColors.divider,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    key: ValueKey('conversation-step-${step.name}'),
                    onTap: () => onSelect(step),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 12,
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: step == current
                                ? AppColors.white
                                : AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// جملة مفيدة: يسمعها، ويتدرّب على نطقها.
class _PhraseCard extends StatelessWidget {
  const _PhraseCard({required this.index, required this.phrase});

  final int index;
  final Phrase phrase;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
      child: Row(
        children: [
          SpeakButton(text: phrase.german),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(phrase.german, style: textTheme.titleMedium),
                const SizedBox(height: 2),
                Text(phrase.translation, style: textTheme.bodyMedium),
              ],
            ),
          ),
          IconButton(
            key: ValueKey('phrase-mic-$index'),
            tooltip: context.l10n.pronunciationPractice,
            color: AppColors.red,
            onPressed: () =>
                PronunciationSheet.showSentence(context, phrase.german),
            icon: const Icon(Icons.mic_none),
          ),
        ],
      ),
    );
  }
}

/// آخر الموضوع: ذهبي مع ✓، الـ XP، والموضوع الجاي.
class _Finished extends StatelessWidget {
  const _Finished({
    required this.topic,
    required this.levelCode,
    required this.earnedXp,
  });

  final ConversationTopic topic;
  final String levelCode;
  final int earnedXp;

  /// موضوع آخر من مواضيع اليوم، ومترجم.
  ConversationTopic? _next(
    DailyTasks<ConversationTopic> tasks,
    bool Function(String) translated,
  ) => tasks.today
      .where((t) => t.id != topic.id && translated(t.id))
      .firstOrNull;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final tasks = progress.dailyConversations(levelCode);
    final next = _next(tasks, progress.isTranslated);
    final allDone = tasks.remaining == 0;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const IconBubble(
                        icon: Icons.check,
                        background: AppColors.gold,
                        foreground: AppColors.black,
                        size: 88,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        l10n.conversationFinished(topic.title),
                        key: const ValueKey('conversation-finished'),
                        textAlign: TextAlign.center,
                        style: textTheme.titleLarge,
                      ),
                      if (earnedXp > 0) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.conversationXp(earnedXp),
                          key: const ValueKey('conversation-xp'),
                          textDirection: TextDirection.ltr,
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.reward,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      if (allDone) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.conversationAllDone,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      ] else if (next == null) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.dailyTomorrow,
                          key: const ValueKey('daily-tomorrow'),
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (next == null)
              StepButton(
                label: l10n.conversationBack,
                onPressed: () => Navigator.of(context).pop(),
              )
            else ...[
              StepButton(
                key: const ValueKey('conversation-next-topic'),
                label: l10n.conversationNext(next.title),
                onPressed: () =>
                    ConversationScreen.replaceWith(context, next, levelCode),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(l10n.conversationBack, textAlign: TextAlign.center),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
