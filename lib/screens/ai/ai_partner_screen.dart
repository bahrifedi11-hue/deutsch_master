import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/conversation.dart';
import '../../services/ai_backend.dart';
import '../../state/account_controller.dart';
import '../../state/ai_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/subscription_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/speak_button.dart';
import '../conversation/conversation_list_screen.dart';
import 'ai_gate.dart';
import '../../widgets/page_width.dart';

/// شريك المحادثة: الطالب يختار موقف ويكتب، والشريك يجاوب بمستوى [level].
/// المحادثة ما تتحفظش: تتمسح مع الشاشة.
class AiPartnerScreen extends StatefulWidget {
  const AiPartnerScreen({super.key, required this.level});

  final String level;

  static Future<void> open(BuildContext context, String level) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => AiPartnerScreen(level: level)),
      );

  @override
  State<AiPartnerScreen> createState() => _AiPartnerScreenState();
}

class _AiPartnerScreenState extends State<AiPartnerScreen> {
  ConversationTopic? _topic;
  final _turns = <AiTurn>[];
  final _text = TextEditingController();
  bool _busy = false;
  AiProblem? _problem;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send(AiController ai, ConversationTopic topic) async {
    final message = _text.text.trim();
    if (message.isEmpty || _busy) return;
    final language = ProgressScope.of(context).language.code;
    setState(() {
      _busy = true;
      _problem = null;
    });
    AiProblem? problem;
    AiTurn? reply;
    try {
      reply = await ai.say(
        topicId: topic.id,
        level: widget.level,
        message: message,
        turns: [..._turns],
        language: language,
      );
    } on AiFailure catch (e) {
      problem = e.problem;
    }
    if (!mounted) return;
    setState(() {
      _busy = false;
      _problem = problem;
      // ما وصلش جواب: الرسالة تقعد في الخانة باش يعاود يبعثها.
      if (reply != null) {
        _turns
          ..add(AiTurn.student(message))
          ..add(reply);
        _text.clear();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topic = _topic;
    // يعاود يتبنى مع الكلافيي (PageWidth.shortKeyboard تحت).
    MediaQuery.viewInsetsOf(context);
    return Scaffold(
      appBar: AppBar(
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(topic?.title ?? l10n.aiPartnerTitle),
        ),
        actions: [
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: LevelCodeBadge(code: widget.level),
          ),
        ],
      ),
      body: PageBody(
        child: AiGateBody(
          feature: AiFeature.conversation,
          builder: (context, ai) =>
              topic == null ? _topics(context) : _chat(context, ai, topic),
        ),
      ),
    );
  }

  Widget _topics(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    return ListView(
      padding: AppSpacing.page,
      children: [
        Text(context.l10n.aiPartnerChoose, style: textTheme.bodyLarge),
        const SizedBox(height: 12),
        for (final t in progress.conversationsFor(widget.level))
          if (progress.isTranslated(t.id)) ...[
            AppCard(
              key: ValueKey('ai-topic-${t.id}'),
              onTap: () => setState(() => _topic = t),
              child: Row(
                children: [
                  IconBubble(icon: conversationIcon(t.id)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GermanText(t.titleGerman, style: textTheme.titleMedium),
                        Text(t.title, style: textTheme.bodyMedium),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
      ],
    );
  }

  Widget _chat(BuildContext context, AiController ai, ConversationTopic topic) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            key: const ValueKey('ai-chat'),
            // الأجدد لوطة، قدّام الطالب.
            reverse: true,
            padding: AppSpacing.page,
            children: [
              if (_problem case final problem?) AiProblemCard(problem: problem),
              if (_busy)
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(l10n.aiWaiting),
                ),
              for (final t in _turns.reversed) _TurnView(ai: ai, turn: t),
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  l10n.aiPartnerIntro,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextField(
                  key: const ValueKey('ai-message'),
                  controller: _text,
                  enabled: !_busy,
                  maxLength: AiBackend.maxText,
                  minLines: 1,
                  maxLines: 3,
                  textDirection: TextDirection.ltr,
                  autocorrect: false,
                  enableSuggestions: false,
                  decoration: InputDecoration(
                    hintText: l10n.typeHere,
                    hintTextDirection: Directionality.of(context),
                    filled: true,
                    fillColor: AppColors.surface,
                    border: OutlineInputBorder(
                      borderRadius: AppRadius.buttonAll,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                key: const ValueKey('ai-send'),
                tooltip: l10n.aiSend,
                onPressed: _busy ? null : () => _send(ai, topic),
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
        // الكلافيي في هاتف بالعرض: الخانة أهمّ من الملاحظة.
        if (!PageWidth.shortKeyboard(context))
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 12),
            child: AiNote(remaining: ai.remaining(AiFeature.conversation)),
          ),
      ],
    );
  }
}

/// [AiGate] في شاشة كاملة فيها قوائمها: الموافقة تتسكرول وحدها.
class AiGateBody extends StatelessWidget {
  const AiGateBody({super.key, required this.feature, required this.builder});

  final AiFeature feature;
  final Widget Function(BuildContext context, AiController ai) builder;

  @override
  Widget build(BuildContext context) {
    final ai = AccountScope.maybeOf(context)?.ai;
    if (ai == null) return const SizedBox.shrink();
    // الموافقة القديمة ما تكفيش: الميزة مشعولة والاشتراك خدّام زادة.
    final open = ai.offers(feature) && SubscriptionScope.hasPlus(context);
    return ListenableBuilder(
      listenable: ai,
      builder: (context, _) => open && ai.canUse && ai.hasConsent(feature)
          ? builder(context, ai)
          : ListView(
              padding: AppSpacing.page,
              children: [
                AiGate(
                  feature: feature,
                  builder: (_, _) => const SizedBox.shrink(),
                ),
              ],
            ),
    );
  }
}

class _TurnView extends StatelessWidget {
  const _TurnView({required this.ai, required this.turn});

  final AiController ai;
  final AiTurn turn;

  static final _arabic = RegExp(r'[\u0600-\u06FF]');

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final mine = turn.fromStudent;
    final style = textTheme.titleMedium?.copyWith(
      color: mine ? AppColors.onDark : AppColors.textPrimary,
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Align(
        alignment: mine
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: FractionallySizedBox(
          widthFactor: 0.88,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (turn.correction.isNotEmpty) ...[
                AppCard(
                  tone: CardTone.gold,
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(l10n.aiYourMistake, style: textTheme.bodySmall),
                      Text(turn.correction, style: textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
              ],
              AppCard(
                tone: mine ? CardTone.dark : CardTone.white,
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Expanded(
                      // تنبيه السلامة يجي بلغة الشرح، موش بالألماني.
                      child: _arabic.hasMatch(turn.text)
                          ? Text(turn.text, style: style)
                          : GermanText(turn.text, style: style),
                    ),
                    if (!mine) SpeakButton(text: turn.text),
                  ],
                ),
              ),
              if (!mine)
                AiReportButton(
                  ai: ai,
                  feature: AiFeature.conversation,
                  text: turn.text,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
