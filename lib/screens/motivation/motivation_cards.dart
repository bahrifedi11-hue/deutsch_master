import 'package:material_ui/material_ui.dart';

import '../../models/day.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

import '../reading/reading_list_screen.dart';
import '../vocabulary/review_screen.dart';
import 'mistakes_screen.dart';

String _shortDate(Day day) {
  final [_, m, d] = '$day'.split('-');
  return '$d/$m';
}

/// في الرئيسية: السلسلة (بطاقة بيضاء بلهب أحمر) ونقاط اليوم (بطاقة سوداء
/// بأرقام ذهبية).
class MotivationBar extends StatelessWidget {
  const MotivationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final streak = progress.streak;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Stat(
              key: const ValueKey('home-streak'),
              icon: Icons.local_fire_department,
              // اللهب يشعل كي يتعلّم اليوم.
              color: progress.activeToday ? AppColors.red : AppColors.locked,
              value: '$streak',
              label: streak == 0
                  ? 'ابدأ سلسلتك اليوم'
                  : progress.activeToday
                  ? 'أيام متتالية'
                  : 'تعلّم اليوم حتى لا تنقطع',
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Stat(
              key: const ValueKey('home-xp'),
              icon: Icons.bolt,
              color: AppColors.rewardOnDark,
              dark: true,
              value: '${progress.xpToday}',
              label:
                  'XP اليوم (من ${Xp.dailyCap}) · المجموع ${progress.totalXp}',
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({
    super.key,
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
    this.dark = false,
  });

  final IconData icon;
  final Color color;
  final String value;
  final String label;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: dark ? CardTone.dark : CardTone.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          Icon(icon, color: color, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  value,
                  textDirection: TextDirection.ltr,
                  style: textTheme.headlineSmall?.copyWith(
                    color: color == AppColors.locked
                        ? AppColors.textPrimary
                        : color,
                  ),
                ),
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: dark ? AppColors.onDarkMuted : null,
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

/// في «حسابي»: تقرير الأسبوع اللي يوفى الجمعة.
class WeeklyReportCard extends StatelessWidget {
  const WeeklyReportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final report = progress.weeklyReport;
    final weakest = report.weakestSkill;
    return Card(
      key: const ValueKey('weekly-report'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('تقرير الجمعة', style: textTheme.titleMedium),
            Text(
              'من ${_shortDate(report.from)} إلى ${_shortDate(report.to)}',
              style: textTheme.bodySmall,
            ),
            const SizedBox(height: 10),
            if (report.isEmpty)
              Text(
                'لا يوجد نشاط في هذا الأسبوع. ابدأ اليوم!',
                style: textTheme.bodyMedium,
              )
            else ...[
              _row('الدروس المكتملة', '${report.lessons}'),
              _row('الكلمات الجديدة', '${report.words}'),
              _row('نقاط XP', '${report.xp}'),
              _row('أيام التعلّم', '${report.activeDays} من 7'),
              const SizedBox(height: 8),
              if (weakest != null) ...[
                Text(
                  'أضعف مهارة: ${weakest.label} '
                  '(${report.skills[weakest]!.percent}%)',
                  key: const ValueKey('weekly-weakest'),
                  style: textTheme.bodyLarge,
                ),
                const SizedBox(height: 6),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: OutlinedButton(
                    key: const ValueKey('weekly-suggestion'),
                    onPressed: () => _suggest(context, weakest),
                    child: Text(_suggestionLabel(weakest)),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  static Widget _row(String label, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(value, textDirection: TextDirection.ltr),
      ],
    ),
  );

  static String _suggestionLabel(Skill skill) => switch (skill) {
    Skill.grammar => 'تدرّب على أخطاء القواعد',
    Skill.vocabulary => 'راجع بطاقات الكلمات',
    Skill.reading => 'اقرأ نصاً',
    Skill.listening => 'تدرّب على الاستماع في دفتر الأخطاء',
  };

  static void _suggest(BuildContext context, Skill skill) {
    final level = ProgressScope.of(context).currentLevel;
    switch (skill) {
      case Skill.grammar || Skill.listening:
        MistakesScreen.open(context);
      case Skill.vocabulary:
        ReviewScreen.open(context, level);
      case Skill.reading:
        ReadingListScreen.open(context, level);
    }
  }
}

/// في «حسابي»: الشارات (المحصّلة ملوّنة).
class BadgesCard extends StatelessWidget {
  const BadgesCard({super.key});

  static IconData _icon(AchievementIcon icon) => switch (icon) {
    AchievementIcon.lesson => Icons.school,
    AchievementIcon.streak => Icons.local_fire_department,
    AchievementIcon.words => Icons.translate,
    AchievementIcon.level => Icons.workspace_premium,
    AchievementIcon.reading => Icons.auto_stories,
  };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final badges = progress.achievements;
    return Card(
      key: const ValueKey('badges'),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'الشارات (${progress.earnedBadgeCount} من ${badges.length})',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final b in badges)
                  _BadgeChip(
                    key: ValueKey('badge-${b.id}'),
                    badge: b,
                    icon: _icon(b.icon),
                    on: progress.achievedOn(b),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgeChip extends StatelessWidget {
  const _BadgeChip({
    super.key,
    required this.badge,
    required this.icon,
    required this.on,
  });

  final Achievement badge;
  final IconData icon;
  final Day? on;

  @override
  Widget build(BuildContext context) {
    final earned = on != null;
    return Tooltip(
      message: earned
          ? '${badge.description} (${_shortDate(on!)})'
          : badge.description,
      child: Chip(
        avatar: Icon(
          earned ? icon : Icons.lock_outline,
          size: 18,
          color: earned ? AppColors.reward : AppColors.locked,
        ),
        backgroundColor: earned ? AppColors.goldSoft : AppColors.lockedSurface,
        label: Text(
          badge.title,
          style: TextStyle(
            color: earned ? AppColors.textPrimary : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}

/// في «حسابي»: مدخل دفتر الأخطاء.
class MistakesTile extends StatelessWidget {
  const MistakesTile({super.key});

  @override
  Widget build(BuildContext context) {
    final count = ProgressScope.of(context).mistakes.length;
    return Card(
      child: ListTile(
        key: const ValueKey('mistakes-tile'),
        leading: const Icon(Icons.edit_note, color: AppColors.wrong),
        title: const Text('دفتر الأخطاء'),
        subtitle: Text(
          count == 0 ? 'لا توجد أخطاء الآن' : '$count سؤالاً للمراجعة',
        ),
        trailing: const Icon(Icons.chevron_left),
        onTap: () => MistakesScreen.open(context),
      ),
    );
  }
}
