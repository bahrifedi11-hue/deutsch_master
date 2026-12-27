import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/ai_backend.dart';
import '../../services/subscription_service.dart';
import '../../state/account_controller.dart';
import '../../state/subscription_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';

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
      appBar: AppBar(
        title: FittedBox(fit: BoxFit.scaleDown, child: Text(l10n.plusName)),
      ),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.page,
          children: [
            const _Benefits(),
            const SizedBox(height: 16),
            if (controller != null)
              if (controller.active)
                ResultBanner(good: true, text: l10n.plusActiveManage)
              else
                ..._plans(context, controller),
            const SizedBox(height: 16),
            Text(
              l10n.plusFreeStays,
              key: const ValueKey('plus-free'),
              style: Theme.of(context).textTheme.bodyMedium,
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

/// اللي يتباع برك: ميزة ذكاء اصطناعي مطفية ما تتذكرش.
class _Benefits extends StatelessWidget {
  const _Benefits();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final ai = AccountScope.maybeOf(context)?.ai;
    bool offers(AiFeature f) => ai?.offers(f) ?? false;
    return AppCard(
      tone: CardTone.dark,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: IconBubble(
              icon: Icons.workspace_premium,
              background: AppColors.gold,
              foreground: AppColors.black,
              size: 64,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            l10n.plusHeadline,
            textAlign: TextAlign.center,
            style: textTheme.titleLarge?.copyWith(color: AppColors.onDark),
          ),
          const SizedBox(height: 14),
          for (final text in [
            l10n.plusBenefitLessons,
            l10n.plusBenefitPractice,
            if (offers(AiFeature.sentence)) l10n.plusBenefitCorrection,
            if (offers(AiFeature.writing)) l10n.plusBenefitWriting,
            if (offers(AiFeature.conversation)) l10n.plusBenefitPartner,
            if (offers(AiFeature.pronunciation)) l10n.plusBenefitPronunciation,
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle, color: AppColors.rewardOnDark),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      text,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.onDark,
                      ),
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
                      if (saving case final n?)
                        Text(
                          l10n.plusSaving(n),
                          style: textTheme.bodyMedium?.copyWith(
                            color: AppColors.reward,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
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
