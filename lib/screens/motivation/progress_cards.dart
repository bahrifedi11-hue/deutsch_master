import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';

/// في «تقدّمي»: مرحلة الرحلة اللي وصلها، والدروس والامتحانات في مستواها.
class JourneyProgressCard extends StatelessWidget {
  const JourneyProgressCard({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final code = progress.currentLevel.code;
    final level = progress.levels.firstWhere((l) => l.code == code);
    return JourneyStageBanner(
      key: const ValueKey('progress-journey'),
      levelCode: code,
      footer: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AppProgressBar(
            // كي الدروس يكملو، الباقي امتحانات المستوى.
            value: level.awaitingExams
                ? level.passedExams / level.totalExams
                : level.progress,
            onDark: true,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              LevelCodeBadge(code: code, onDark: true),
              Text(
                context.l10n.levelCounts(
                  level.completedLessons,
                  level.totalLessons,
                  level.passedExams,
                  level.totalExams,
                ),
                style: Theme.of(context).textTheme.bodySmall
                    ?.copyWith(color: AppColors.onDarkMuted),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// في «تقدّمي»: أربعة أرقام من أوّل ما بدا.
class StatsCard extends StatelessWidget {
  const StatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final progress = ProgressScope.of(context);
    final stats = [
      (Icons.bolt, progress.totalXp, l10n.statTotalXp, true),
      (Icons.local_fire_department, progress.streak, l10n.statStreak, false),
      (
        Icons.school_outlined,
        progress.completedLessonCount,
        l10n.statLessons,
        false,
      ),
      (
        Icons.menu_book_outlined,
        progress.learnedWordCount,
        l10n.statWords,
        false,
      ),
    ];
    return AppCard(
      key: const ValueKey('stats'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(icon: Icons.bar_chart, title: l10n.statsTitle),
          const SizedBox(height: 14),
          for (var i = 0; i < stats.length; i += 2) ...[
            if (i > 0) const SizedBox(height: 10),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _Stat(stats[i])),
                  const SizedBox(width: 10),
                  Expanded(child: _Stat(stats[i + 1])),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.stat);

  final (IconData, int, String, bool reward) stat;

  @override
  Widget build(BuildContext context) {
    final (icon, value, label, reward) = stat;
    final textTheme = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: reward ? AppColors.goldSoft : AppColors.lightGray,
          borderRadius: AppRadius.tileAll,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              size: 24,
              color: reward ? AppColors.reward : AppColors.red,
            ),
            const SizedBox(height: 6),
            Text(
              '$value',
              textDirection: TextDirection.ltr,
              style: textTheme.headlineSmall,
            ),
            Text(label, style: textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

/// XP كل نهار في الأسبوع ([values] من الاثنين). الرقم يظهر على أحسن نهار
/// وعلى اليوم برك، والباقي بضغطة على العمود. الأيام الجاية بلا عمود.
class WeekXpChart extends StatelessWidget {
  const WeekXpChart({super.key, required this.values, required this.today});

  final List<int> values;

  /// بلاصة اليوم في [values].
  final int today;

  static const _barHeight = 92.0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final best = values.reduce((a, b) => a > b ? a : b);
    // حرف لكل يوم (الأحد الأول في Material).
    final letters = MaterialLocalizations.of(context).narrowWeekdays;
    final duration = AppMotion.of(context, AppMotion.slow);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final (i, xp) in values.indexed)
          Expanded(
            child: Tooltip(
              message: l10n.weeklyChartDay(l10n.weekday(i + 1), xp),
              triggerMode: TooltipTriggerMode.tap,
              child: Column(
                key: ValueKey('week-xp-$i'),
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (xp > 0 && (i == today || i == values.indexOf(best)))
                    ExcludeSemantics(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          '$xp',
                          textDirection: TextDirection.ltr,
                          style: textTheme.titleSmall,
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: best == 0 ? 0 : xp / best),
                    duration: duration,
                    curve: AppMotion.curve,
                    builder: (_, t, _) => Container(
                      width: 22,
                      // نهار فيه نقاط قليلة يبان، ونهار فارغ ما عندوش عمود.
                      height: xp == 0 ? 0 : 4 + (_barHeight - 4) * t,
                      decoration: const BoxDecoration(
                        color: AppColors.red,
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  Container(height: 1, color: AppColors.divider),
                  const SizedBox(height: 6),
                  ExcludeSemantics(
                    child: Text(
                      letters[(i + 1) % 7],
                      style: textTheme.bodySmall?.copyWith(
                        color: i == today ? AppColors.textPrimary : null,
                        fontWeight: i == today ? FontWeight.w700 : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// في «تقدّمي»: قدّاش كمل من كل مهارة في مستواه.
class SkillsCard extends StatelessWidget {
  const SkillsCard({super.key});

  static IconData _icon(SkillArea area) => switch (area) {
    SkillArea.grammar => Icons.rule,
    SkillArea.vocabulary => Icons.style_outlined,
    SkillArea.listening => Icons.headphones_outlined,
    SkillArea.reading => Icons.description_outlined,
    SkillArea.writing => Icons.edit_outlined,
    SkillArea.conversation => Icons.forum_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final level = progress.currentLevel;
    return AppCard(
      key: const ValueKey('skills'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.donut_large,
            title: l10n.skillsTitle,
            subtitle: l10n.skillsSubtitle(GermanText.isolate(level.code)),
          ),
          for (final s in progress.skillProgress(level)) ...[
            const SizedBox(height: 14),
            MergeSemantics(
              key: ValueKey('skill-${s.area.name}'),
              child: Row(
                children: [
                  Icon(_icon(s.area), size: 24, color: AppColors.textPrimary),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.skillArea(s.area),
                                style: textTheme.titleSmall,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${s.done} / ${s.total}',
                              textDirection: TextDirection.ltr,
                              style: textTheme.bodySmall,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ExcludeSemantics(
                          child: AppProgressBar(value: s.done / s.total),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
