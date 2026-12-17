import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/day.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import 'placement_screen.dart';

/// عرض الاختبار على طالب جديد (ما كمّلش حتى درس وما قرّرش بعد).
class PlacementOfferCard extends StatelessWidget {
  const PlacementOfferCard({super.key});

  static bool shouldShow(ProgressController progress) =>
      !progress.placementDecided &&
      progress.levels.every((l) => l.completedLessons == 0);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    return AppCard(
      key: const ValueKey('placement-offer'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const IconBubble(icon: Icons.quiz_outlined),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  context.l10n.placementOfferTitle,
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            context.l10n.placementOfferBody,
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const ValueKey('placement-offer-start'),
            onPressed: () => PlacementScreen.open(context),
            child: Text(context.l10n.placementTitle),
          ),
          TextButton(
            key: const ValueKey('placement-offer-skip'),
            onPressed: progress.skipPlacement,
            style: TextButton.styleFrom(foregroundColor: AppColors.black),
            child: Text(context.l10n.placementStartFrom(GermanText.isolate('A0'))),
          ),
        ],
      ),
    );
  }
}

/// في «حسابي»: آخر نتيجة، وإعادة الاختبار (مرّة كل 30 يوماً).
class PlacementTile extends StatelessWidget {
  const PlacementTile({super.key});

  static String _date(Day day) {
    final [y, m, d] = '$day'.split('-');
    return '$d/$m/$y';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final result = progress.placementResult;
    final next = progress.nextPlacementDay;
    return AppCard(
      key: const ValueKey('placement-tile'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.quiz_outlined,
            title: context.l10n.placementTitle,
          ),
          const SizedBox(height: 10),
          Text(
            result == null
                ? context.l10n.placementNotTaken
                : context.l10n.placementLastResult(
                    GermanText.isolate(result.levelCode),
                    result.percent,
                    _date(result.takenOn),
                  ),
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 8),
          if (next != null)
            Text(
              context.l10n.placementRetakeFrom(_date(next)),
              key: const ValueKey('placement-next-day'),
              style: textTheme.bodySmall,
            )
          else
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton(
                key: const ValueKey('placement-tile-start'),
                onPressed: () => PlacementScreen.open(context),
                child: Text(
                  result == null
                      ? context.l10n.placementStart
                      : context.l10n.placementRetake,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
