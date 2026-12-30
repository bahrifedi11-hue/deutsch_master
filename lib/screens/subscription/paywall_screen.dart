import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/journey.dart';
import '../../services/ai_backend.dart';
import '../../services/subscription_service.dart';
import '../../state/account_controller.dart';
import '../../state/subscription_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/skill_page.dart';
import '../../widgets/page_width.dart';

/// في «حسابي»: الاشتراك. مطفي (`AppFeatures.subscription`) = ما يظهر شي.
class SubscriptionTile extends StatelessWidget {
  const SubscriptionTile({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = SubscriptionScope.maybeOf(context);
    if (controller == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: AppCard(
        key: const ValueKey('subscription-tile'),
        tone: CardTone.dark,
        onTap: () => PaywallScreen.open(context),
        child: Row(
          children: [
            const IconBubble(
              icon: Icons.workspace_premium,
              background: AppColors.gold,
              foreground: AppColors.black,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.plusName,
                    style: textTheme.titleMedium?.copyWith(
                      color: AppColors.rewardOnDark,
                    ),
                  ),
                  Text(
                    controller.active ? l10n.plusActive : l10n.plusTileBody,
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.onDark,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ),
    );
  }
}

/// شاشة الاشتراك: شنوّة يزيد، السعر من المتجر، وشنوّة يقعد مجاني.
class PaywallScreen extends StatefulWidget {
  const PaywallScreen({super.key});

  static Future<void> open(BuildContext context) {
    unawaited(SubscriptionScope.maybeOf(context)?.loadOffers());
    return Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => const PaywallScreen()));
  }

  @override
  State<PaywallScreen> createState() => _PaywallScreenState();
}

class _PaywallScreenState extends State<PaywallScreen> {
  PlanPeriod _period = PlanPeriod.yearly;

  void _say(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _buy(SubscriptionController c, PlanOffer offer) async {
    final outcome = await c.buy(offer);
    if (!mounted) return;
    final l10n = context.l10n;
    switch (outcome) {
      case PurchaseOutcome.done:
      case PurchaseOutcome.cancelled:
        break;
      case PurchaseOutcome.pending:
        _say(l10n.plusPending);
      case PurchaseOutcome.failed:
        _say(l10n.plusFailed);
    }
  }

  Future<void> _restore(SubscriptionController c) async {
    final found = await c.restore();
    if (mounted && !found) _say(context.l10n.plusNothingToRestore);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final controller = SubscriptionScope.maybeOf(context);
    return Scaffold(
      appBar: SkillAppBar(title: Text(l10n.plusName)),
      body: PageBody(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            const _Hero(),
            const SizedBox(height: 12),
            const _Benefits(),
            const SizedBox(height: 16),
            if (controller != null)
              if (controller.active)
                ResultBanner(good: true, text: l10n.plusActiveManage)
              else
                ..._plans(context, controller),
            const SizedBox(height: 16),
            Row(
              key: const ValueKey('plus-free'),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.lock_open_outlined, color: AppColors.reward),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    l10n.plusFreeStays,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _plans(BuildContext context, SubscriptionController c) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final offers = c.offers;
    if (offers == null) {
      return const [
        Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator()),
        ),
      ];
    }
    if (offers.isEmpty) {
      return [
        AppCard(
          key: const ValueKey('plus-no-store'),
          tone: CardTone.gold,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.plusNoStore, style: textTheme.bodyMedium),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: c.loadOffers,
                child: Text(l10n.tryAgain),
              ),
            ],
          ),
        ),
      ];
    }
    final chosen =
        offers.where((o) => o.period == _period).firstOrNull ?? offers.first;
    final saving = yearlySaving(offers);
    return [
      for (final o in offers) ...[
        _PlanCard(
          key: ValueKey('plus-${o.period.name}'),
          offer: o,
          selected: o == chosen,
          saving: o.period == PlanPeriod.yearly ? saving : null,
          onTap: c.busy ? null : () => setState(() => _period = o.period),
        ),
        const SizedBox(height: 10),
      ],
      const SizedBox(height: 4),
      FilledButton(
        key: const ValueKey('plus-buy'),
        onPressed: c.busy ? null : () => _buy(c, chosen),
        child: Text(l10n.plusSubscribe),
      ),
      TextButton(
        key: const ValueKey('plus-restore'),
        onPressed: c.busy ? null : () => _restore(c),
        child: Text(l10n.plusRestore, textAlign: TextAlign.center),
      ),
      Text(
        switch (chosen.period) {
          PlanPeriod.monthly => l10n.plusTermsMonthly(chosen.price),
          PlanPeriod.yearly => l10n.plusTermsYearly(chosen.price),
        },
        key: const ValueKey('plus-terms'),
        style: textTheme.bodySmall,
      ),
    ];
  }
}

/// آخر الرحلة (برلين) والعنوان.
class _Hero extends StatelessWidget {
  const _Hero();

  @override
  Widget build(BuildContext context) {
    return AppCard(
      tone: CardTone.dark,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const ColoredBox(
            color: AppColors.goldSoft,
            child: JourneyScene(stage: JourneyStage.arrival),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const IconBubble(
                  icon: Icons.workspace_premium,
                  background: AppColors.gold,
                  foreground: AppColors.black,
                  size: 48,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    context.l10n.plusHeadline,
                    style: Theme.of(context).textTheme.titleLarge
                        ?.copyWith(color: AppColors.onDark),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// اللي يتباع برك: ميزة ذكاء اصطناعي مطفية ما تتذكرش.
class _Benefits extends StatelessWidget {
  const _Benefits();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final ai = AccountScope.maybeOf(context)?.ai;
    bool offers(AiFeature f) => ai?.offers(f) ?? false;
    final benefits = [
      l10n.plusBenefitLessons,
      l10n.plusBenefitPractice,
      if (offers(AiFeature.sentence)) l10n.plusBenefitCorrection,
      if (offers(AiFeature.writing)) l10n.plusBenefitWriting,
      if (offers(AiFeature.conversation)) l10n.plusBenefitPartner,
      if (offers(AiFeature.pronunciation)) l10n.plusBenefitPronunciation,
    ];
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, text) in benefits.indexed)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 0 : 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, color: AppColors.reward),
                  const SizedBox(width: 10),
                  Expanded(child: Text(text, style: textTheme.bodyLarge)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _PlanCard extends StatelessWidget {
  const _PlanCard({
    super.key,
    required this.offer,
    required this.selected,
    required this.saving,
    required this.onTap,
  });

  final PlanOffer offer;
  final bool selected;
  final int? saving;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final yearly = offer.period == PlanPeriod.yearly;
    return Semantics(
      selected: selected,
      button: true,
      child: Material(
        color: selected ? AppColors.selectedSoft : AppColors.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: BorderSide(
            color: selected ? AppColors.selected : AppColors.divider,
            width: selected ? 2 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: AppSpacing.card,
            child: Row(
              children: [
                Icon(
                  selected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: selected ? AppColors.selected : AppColors.locked,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        yearly ? l10n.plusYearly : l10n.plusMonthly,
                        style: textTheme.titleMedium,
                      ),
                      Text(
                        yearly
                            ? l10n.plusPerYear(offer.price)
                            : l10n.plusPerMonth(offer.price),
                        style: textTheme.bodyMedium,
                      ),
                      if (saving case final n?) ...[
                        const SizedBox(height: 6),
                        DecoratedBox(
                          decoration: BoxDecoration(
                            color: AppColors.gold,
                            borderRadius: AppRadius.tileAll,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            child: Text(
                              l10n.plusSaving(n),
                              style: textTheme.titleSmall,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
