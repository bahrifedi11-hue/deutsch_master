import 'package:material_ui/material_ui.dart';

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
                  'هل تعرف شيئاً من الألمانية؟',
                  style: textTheme.titleMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'اختبار تحديد المستوى يقترح عليك المستوى المناسب لتبدأ منه.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          FilledButton(
            key: const ValueKey('placement-offer-start'),
            onPressed: () => PlacementScreen.open(context),
            child: const Text('اختبار تحديد المستوى'),
          ),
          TextButton(
            key: const ValueKey('placement-offer-skip'),
            onPressed: progress.skipPlacement,
            style: TextButton.styleFrom(foregroundColor: AppColors.black),
            child: Text('أبدأ من ${GermanText.isolate('A0')}'),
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
    return Card(
      key: const ValueKey('placement-tile'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('اختبار تحديد المستوى', style: textTheme.titleMedium),
            const SizedBox(height: 4),
            Text(
              result == null
                  ? 'لم تجرّب الاختبار بعد.'
                  : 'آخر نتيجة: ${GermanText.isolate(result.levelCode)} '
                        '(${result.percent}%) في ${_date(result.takenOn)}',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 8),
            if (next != null)
              Text(
                'يمكنك إعادة الاختبار ابتداءً من ${_date(next)}.',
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
                    result == null ? 'ابدأ الاختبار' : 'أعد الاختبار',
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
