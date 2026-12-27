import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/ai_backend.dart';
import '../../state/account_controller.dart';
import '../../state/ai_controller.dart';
import '../../state/subscription_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../account/account_screen.dart';
import '../subscription/plus_gate.dart';

/// قبل أيّ ميزة ذكاء اصطناعي: الاشتراك (كي يتشعل)، وحساب مؤكَّد، ومن بعد موافقة صريحة تقول شنوّة
/// يخرج ولوين. ومن بعد [builder].
class AiGate extends StatelessWidget {
  const AiGate({super.key, required this.feature, required this.builder});

  final AiFeature feature;
  final Widget Function(BuildContext context, AiController ai) builder;

  @override
  Widget build(BuildContext context) {
    final ai = AccountScope.maybeOf(context)?.ai;
    if (ai == null || !ai.offers(feature)) return const SizedBox.shrink();
    if (!SubscriptionScope.hasPlus(context)) {
      return const PlusNeededCard.ai(key: ValueKey('plus-needed-ai'));
    }
    return ListenableBuilder(
      listenable: ai,
      builder: (context, _) => !ai.canUse
          ? _AccountNeeded()
          : ai.hasConsent(feature)
          ? builder(context, ai)
          : _Consent(
              key: ValueKey('ai-consent-${feature.name}'),
              feature: feature,
              ai: ai,
            ),
    );
  }
}

class _AccountNeeded extends StatelessWidget {
  @override
  Widget build(BuildContext context) => AppCard(
    key: const ValueKey('ai-account'),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          context.l10n.aiNeedsAccount,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 12),
        FilledButton(
          onPressed: () => AccountScreen.open(context),
          child: Text(context.l10n.accountManage),
        ),
      ],
    ),
  );
}

class _Consent extends StatefulWidget {
  const _Consent({super.key, required this.feature, required this.ai});

  final AiFeature feature;
  final AiController ai;

  @override
  State<_Consent> createState() => _ConsentState();
}

class _ConsentState extends State<_Consent> {
  bool _adult = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final needsAge = widget.feature == AiFeature.conversation;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.privacy_tip_outlined,
            title: l10n.aiConsentTitle,
          ),
          const SizedBox(height: 10),
          Text(l10n.aiConsentData(widget.feature), style: textTheme.bodyLarge),
          const SizedBox(height: 8),
          Text(l10n.aiConsentNote, style: textTheme.bodyMedium),
          if (needsAge)
            CheckboxListTile(
              key: const ValueKey('ai-adult'),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: Text(l10n.aiAdult),
              value: _adult,
              onChanged: (v) => setState(() => _adult = v ?? false),
            ),
          const SizedBox(height: 12),
          FilledButton(
            key: const ValueKey('ai-agree'),
            onPressed: needsAge && !_adult
                ? null
                : () => widget.ai.setConsent(widget.feature, true),
            child: Text(l10n.aiAgree),
          ),
        ],
      ),
    );
  }
}

/// «تصحيح آلي»، والباقي اليوم.
class AiNote extends StatelessWidget {
  const AiNote({super.key, required this.remaining});

  final int? remaining;

  @override
  Widget build(BuildContext context) => Text(
    [
      context.l10n.aiAutomatic,
      if (remaining case final n?) context.l10n.aiRemaining(n),
    ].join(' '),
    key: const ValueKey('ai-note'),
    style: Theme.of(context).textTheme.bodySmall,
  );
}

class AiProblemCard extends StatelessWidget {
  const AiProblemCard({super.key, required this.problem});

  final AiProblem problem;

  @override
  Widget build(BuildContext context) => AppCard(
    key: ValueKey('ai-problem-${problem.name}'),
    tone: CardTone.gold,
    child: Text(
      context.l10n.aiProblem(problem),
      style: Theme.of(context).textTheme.bodyMedium,
    ),
  );
}

/// زرّ البلاغ تحت كل جواب (شرط Google Play للمحتوى المولَّد).
class AiReportButton extends StatelessWidget {
  const AiReportButton({
    super.key,
    required this.ai,
    required this.feature,
    required this.text,
  });

  final AiController ai;
  final AiFeature feature;
  final String text;

  Future<void> _report(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final send = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.aiReport),
        content: Text(l10n.aiReportQuestion),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const ValueKey('ai-report-send'),
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.aiReportSend),
          ),
        ],
      ),
    );
    if (send != true) return;
    String message;
    try {
      await ai.report(feature, text);
      message = l10n.aiReportThanks;
    } on AiFailure catch (e) {
      message = l10n.aiProblem(e.problem);
    }
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) => Align(
    alignment: AlignmentDirectional.centerStart,
    child: TextButton.icon(
      onPressed: () => _report(context),
      style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
      icon: const Icon(Icons.flag_outlined, size: 18),
      label: Text(context.l10n.aiReport),
    ),
  );
}
