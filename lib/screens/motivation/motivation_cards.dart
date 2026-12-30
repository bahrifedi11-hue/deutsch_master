import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';
import '../../widgets/reward_motion.dart';
import '../reading/reading_list_screen.dart';
import '../vocabulary/review_screen.dart';
import '../subscription/plus_gate.dart';
import 'mistakes_screen.dart';
import 'progress_cards.dart';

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
    // شاشة صغيرة ولا خط كبير: الأيقونة فوق، باش الكلمات ما تتقسمش.
    final narrow =
        MediaQuery.sizeOf(context).width <
        MediaQuery.textScalerOf(context).scale(330);
    return AppCard(
      tone: dark ? CardTone.dark : CardTone.white,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Flex(
        direction: narrow ? Axis.vertical : Axis.horizontal,
        crossAxisAlignment: narrow
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 10),
          Flexible(
            fit: narrow ? FlexFit.loose : FlexFit.tight,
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
              report.from.shortLabel,
              report.to.shortLabel,
            ),
          ),
          const SizedBox(height: 12),
          if (report.isEmpty)
            Text(context.l10n.weeklyEmpty, style: textTheme.bodyMedium)
          else ...[
            _row(context, context.l10n.weeklyXp, '${report.xp}', reward: true),
            const SizedBox(height: 10),
            WeekXpChart(
              values: [
                for (var i = 0; i < 7; i++)
                  progress.xpOn(report.from.addDays(i)),
              ],
              today: report.to.daysSince(report.from),
            ),
            const SizedBox(height: 14),
            _row(context, context.l10n.weeklyLessons, '${report.lessons}'),
            _row(context, context.l10n.weeklyWords, '${report.words}'),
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
