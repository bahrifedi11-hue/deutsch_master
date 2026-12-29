import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/day.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/reward_motion.dart';

import '../reading/reading_list_screen.dart';
import '../vocabulary/review_screen.dart';
import '../subscription/plus_gate.dart';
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
    final state = progress.streakState;
    final streak = state.days;
    final shielded = state.shieldedOn;
    // الحماية خدمت البارح ولا قبلو: نقولولو علاش السلسلة ما وقفتش.
    final justShielded =
        shielded != null && progress.today.daysSince(shielded) <= 2;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _Stat(
              key: const ValueKey('home-streak'),
              // اللهب يشعل كي يتعلّم اليوم، ويكبر كي السلسلة تزيد.
              icon: StreakFlame(
                days: streak,
                lit: progress.activeToday,
                child: Icon(
                  Icons.local_fire_department,
                  color: progress.activeToday
                      ? AppColors.red
                      : AppColors.locked,
                  size: 34,
                ),
              ),
              color: progress.activeToday
                  ? AppColors.red
                  : AppColors.textPrimary,
              value: (style) => Text(
                '$streak',
                textDirection: TextDirection.ltr,
                style: style,
              ),
              label: streak == 0
                  ? context.l10n.streakStart
                  : progress.activeToday
                  ? context.l10n.countConsecutiveDaysWord(streak)
                  : context.l10n.streakKeep,
              note: justShielded
                  ? context.l10n.streakShieldUsed
                  : state.shield
                  ? context.l10n.streakShieldReady
                  : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _Stat(
              key: const ValueKey('home-xp'),
              icon: const Icon(
                Icons.bolt,
                color: AppColors.rewardOnDark,
                size: 34,
              ),
              color: AppColors.rewardOnDark,
              dark: true,
              value: (style) =>
                  XpCounter(value: progress.xpToday, style: style),
              // الجملة تبدا بالعربي باش «XP» والأرقام يقعدو في بلاصتهم
              // (ما فماش أقواس تتقلب)، والمجموع في سطر وحدو.
              label: context.l10n.xpToday(Xp.dailyCap, progress.totalXp),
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
    this.note,
    this.dark = false,
  });

  final Widget icon;

  /// لون الرقم.
  final Color color;
  final Widget Function(TextStyle? style) value;
  final String label;

  /// سطر حماية السلسلة، بأيقونة ذهبية.
  final String? note;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: dark ? CardTone.dark : CardTone.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Row(
        children: [
          icon,
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                value(textTheme.headlineSmall?.copyWith(color: color)),
                Text(
                  label,
                  style: textTheme.bodySmall?.copyWith(
                    color: dark ? AppColors.onDarkMuted : null,
                  ),
                ),
                if (note case final note?) ...[
                  const SizedBox(height: 6),
                  Row(
                    key: const ValueKey('streak-shield'),
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.shield_outlined,
                        size: 16,
                        color: AppColors.reward,
                      ),
                      const SizedBox(width: 4),
                      Expanded(child: Text(note, style: textTheme.bodySmall)),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// في «تقدّمي»: تقرير الأسبوع الحالي (من الاثنين لليوم).
class WeeklyReportCard extends StatelessWidget {
  const WeeklyReportCard({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final progress = ProgressScope.of(context);
    final report = progress.weeklyReport;
    final weakest = report.weakestSkill;
    return AppCard(
      key: const ValueKey('weekly-report'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.calendar_month_outlined,
            title: context.l10n.weeklyTitle,
            subtitle: context.l10n.weeklyRange(
              _shortDate(report.from),
              _shortDate(report.to),
            ),
          ),
          const SizedBox(height: 12),
          if (report.isEmpty)
            Text(context.l10n.weeklyEmpty, style: textTheme.bodyMedium)
          else ...[
            _row(context, context.l10n.weeklyLessons, '${report.lessons}'),
            _row(context, context.l10n.weeklyWords, '${report.words}'),
            _row(context, context.l10n.weeklyXp, '${report.xp}', reward: true),
            _row(
              context,
              context.l10n.weeklyActiveDays,
              context.l10n.weeklyActiveDaysValue(report.activeDays, 7),
            ),
            const SizedBox(height: 8),
            if (weakest != null) ...[
              Text(
                context.l10n.weeklyWeakest(
                  context.l10n.skill(weakest),
                  report.skills[weakest]!.percent,
                ),
                key: const ValueKey('weekly-weakest'),
                style: textTheme.bodyLarge,
              ),
              const SizedBox(height: 6),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: OutlinedButton(
                  key: const ValueKey('weekly-suggestion'),
                  onPressed: () => _suggest(context, weakest),
                  child: Padding(
                    // الجملة تولّي سطرين على الشاشات الصغار.
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      _suggestionLabel(context.l10n, weakest),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  static Widget _row(
    BuildContext context,
    String label,
    String value, {
    bool reward = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Text(
          value,
          // بالاتجاه متاع اللغة: القيمة تنجّم تكون «1 من 7».
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: reward ? AppColors.reward : AppColors.textPrimary,
          ),
        ),
      ],
    ),
  );

  static String _suggestionLabel(AppLocalizations l10n, Skill skill) =>
      switch (skill) {
        Skill.grammar => l10n.suggestGrammar,
        Skill.vocabulary => l10n.suggestVocabulary,
        Skill.reading => l10n.suggestReading,
        Skill.listening => l10n.suggestListening,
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

/// في «تقدّمي»: الشارات في عمودين. المحصّلة بالأحمر والذهبي، والمقفولة
/// بالرمادي مع قفل.
class BadgesCard extends StatelessWidget {
  const BadgesCard({super.key});

  static IconData _icon(AchievementIcon icon) => switch (icon) {
    AchievementIcon.lesson => Icons.play_arrow_rounded,
    AchievementIcon.streak => Icons.local_fire_department,
    AchievementIcon.words => Icons.menu_book_outlined,
    AchievementIcon.level => Icons.workspace_premium,
    AchievementIcon.reading => Icons.description_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final progress = ProgressScope.of(context);
    final badges = progress.achievements;
    return AppCard(
      key: const ValueKey('badges'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CardTitle(
            icon: Icons.emoji_events_outlined,
            title: context.l10n.badgesTitle(
              progress.earnedBadgeCount,
              badges.length,
            ),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              // عمودين، ولا عمود واحد في الشاشات الضيّقة برشا.
              final columns = constraints.maxWidth >= 300 ? 2 : 1;
              const gap = 10.0;
              final width =
                  (constraints.maxWidth - gap * (columns - 1)) / columns;
              return Wrap(
                spacing: gap,
                runSpacing: gap,
                children: [
                  for (final (i, b) in badges.indexed)
                    SizedBox(
                      width: width,
                      child: _BadgeTile(
                        key: ValueKey('badge-${b.id}'),
                        badge: b,
                        icon: _icon(b.icon),
                        on: progress.achievedOn(b),
                        // الأحمر والذهبي بالتداول.
                        gold: i.isEven,
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({
    super.key,
    required this.badge,
    required this.icon,
    required this.on,
    required this.gold,
  });

  final Achievement badge;
  final IconData icon;
  final Day? on;
  final bool gold;

  @override
  Widget build(BuildContext context) {
    final earned = on != null;
    final (Color bg, Color fg) = !earned
        ? (AppColors.neutralGray, AppColors.locked)
        : gold
        ? (AppColors.gold, AppColors.black)
        : (AppColors.red, AppColors.white);
    // شارة المستوى: رمز المستوى عوض الأيقونة.
    final level = badge.id.startsWith('level-')
        ? badge.id.substring('level-'.length)
        : null;
    return Tooltip(
      message: earned
          ? context.l10n.badgeEarnedOn(
              context.l10n.badgeDescription(badge),
              _shortDate(on!),
            )
          : context.l10n.badgeDescription(badge),
      child: Container(
        // تكبر مع النص: ما نقصّوش اسم طويل ولا خط مكبّر.
        constraints: const BoxConstraints(minHeight: 48),
        decoration: BoxDecoration(
          color: earned ? AppColors.surface : AppColors.lightGray,
          borderRadius: AppRadius.tileAll,
          border: Border.all(color: AppColors.divider),
        ),
        clipBehavior: Clip.antiAlias,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                width: 52,
                color: bg,
                alignment: Alignment.center,
                child: level != null
                    ? Text(
                        level,
                        textDirection: TextDirection.ltr,
                        style: TextStyle(
                          color: fg,
                          fontWeight: FontWeight.w700,
                          fontSize: 18,
                        ),
                      )
                    : Icon(icon, color: fg, size: 24),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  alignment: AlignmentDirectional.centerStart,
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    context.l10n.badgeTitle(badge),
                    style: TextStyle(
                      height: 1.15,
                      fontWeight: FontWeight.w700,
                      color: earned
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              if (!earned)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: 10),
                  child: Icon(
                    Icons.lock_outline,
                    size: 20,
                    color: AppColors.locked,
                    semanticLabel: context.l10n.locked,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// في «تقدّمي»: مدخل دفتر الأخطاء.
class MistakesTile extends StatelessWidget {
  const MistakesTile({super.key});

  @override
  Widget build(BuildContext context) {
    final count = openMistakes(context).length;
    return AppCard(
      key: const ValueKey('mistakes-tile'),
      onTap: () => MistakesScreen.open(context),
      child: CardTitle(
        icon: Icons.edit_note,
        title: context.l10n.mistakesTitle,
        subtitle: count == 0
            ? context.l10n.mistakesNone
            : context.l10n.mistakesToReview(context.l10n.countQuestions(count)),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
