import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/daily_tasks.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'app_card.dart';
import 'brand.dart';
import 'daily_section.dart';
import 'german_text.dart';
import 'journey_art.dart';
import 'page_width.dart';
import 'whole_words.dart';

/// الشريط الأسود فوق شاشات الدرس والمهارات: العنوان، رمز المستوى
/// ([levelCode])، وشريط التقدّم الذهبي تحتو ([progress]).
class SkillAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SkillAppBar({
    super.key,
    required this.title,
    this.levelCode,
    this.progress,
    this.closeTooltip,
  });

  final Widget title;
  final String? levelCode;

  /// من 0 لـ1، ولا null: بلا شريط.
  final double? progress;

  /// ✗ بلاصة سهم الرجوع، بالوصف هذا.
  final String? closeTooltip;

  static const _barHeight = 18.0;

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight + (progress == null ? 0 : _barHeight));

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.darkCard,
      foregroundColor: AppColors.onDark,
      systemOverlayStyle: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColors.transparent,
      ),
      titleTextStyle: Theme.of(context).appBarTheme.titleTextStyle
          ?.copyWith(color: AppColors.onDark),
      leading: closeTooltip == null
          ? null
          : IconButton(
              icon: const Icon(Icons.close),
              tooltip: closeTooltip,
              onPressed: () => Navigator.of(context).pop(),
            ),
      // عنوان طويل يصغر، ما يتقصّش بـ«…».
      title: FittedBox(fit: BoxFit.scaleDown, child: title),
      actions: [
        if (levelCode case final code?)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 16),
            child: LevelCodeBadge(code: code, onDark: true),
          ),
      ],
      bottom: progress == null
          ? null
          : PreferredSize(
              preferredSize: const Size.fromHeight(_barHeight),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: AppProgressBar(value: progress!, onDark: true),
              ),
            ),
    );
  }
}

/// قائمة مهارة في مستوى (الاستماع، القراءة، الكتابة، المحادثة، المفردات):
/// لوحة سوداء بموجة العلم فيها الأيقونة وقدّاش كمل، ومن بعد المحتوى.
class SkillListPage extends StatelessWidget {
  const SkillListPage({
    super.key,
    required this.title,
    required this.levelCode,
    required this.icon,
    required this.summary,
    required this.summaryKey,
    required this.value,
    this.tasks,
    this.remaining,
    this.note,
    this.action,
    required this.children,
  });

  final String title;
  final String levelCode;
  final IconData icon;

  /// «أكملت 3 من 56 تمريناً».
  final String summary;
  final Key summaryKey;

  /// من 0 لـ1.
  final double value;

  /// المهام اليومية: «المتبقّي: 44».
  final DailyTasks<Object?>? tasks;

  /// كان النهار فيه أكثر من مهمّة (كتابة A1)، العدد بالمهام موش بالأيام.
  final int? remaining;
  final String? note;

  /// زرّ في آخر اللوحة (المراجعة اليومية).
  final Widget? action;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: SkillAppBar(title: Text(title)),
      body: JourneyBackdrop(
        levelCode: levelCode,
        child: ListView(
          // تحت: مسافة أزرار الهاتف، باش آخر عنصر ما يتغطّاش.
          padding: EdgeInsets.only(
            bottom: 24 + MediaQuery.paddingOf(context).bottom,
          ),
          children: [
            BrandPanel(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 52,
                        height: 52,
                        decoration: BoxDecoration(
                          color: AppColors.red,
                          borderRadius: AppRadius.buttonAll,
                        ),
                        child: Icon(icon, color: AppColors.white, size: 30),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          summary,
                          key: summaryKey,
                          style: textTheme.titleLarge?.copyWith(
                            color: AppColors.rewardOnDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  AppProgressBar(value: value, onDark: true),
                  if (tasks case final tasks?) ...[
                    const SizedBox(height: 12),
                    DailyRemaining(
                      remaining ?? tasks.remaining,
                      color: AppColors.onDark,
                    ),
                  ],
                  if (note case final note?) ...[
                    const SizedBox(height: 4),
                    Text(
                      note,
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColors.onDarkMuted,
                      ),
                    ),
                  ],
                  if (action case final action?) ...[
                    const SizedBox(height: 14),
                    action,
                  ],
                ],
              ),
            ),
            // كل عنصر وحدو: القوائم الطويلة ما تتبناش مرّة وحدة.
            for (final child in children) ContentWidth.page(child: child),
          ],
        ),
      ),
    );
  }
}

/// عنصر في قائمة مهارة: مفتوح (أيقونة حمراء)، كامل (✓)، ولا مقفول (رمادي).
class SkillTile extends StatelessWidget {
  const SkillTile({
    super.key,
    required this.icon,
    this.number,
    required this.titleGerman,
    this.title,
    this.details,
    this.status,
    required this.open,
    required this.locked,
    required this.done,
    required this.onTap,
  });

  final IconData icon;

  /// بلاصة الأيقونة (رقم النص).
  final int? number;
  final String titleGerman;
  final String? title;
  final String? details;
  final String? status;

  /// مترجم وموش مقفول.
  final bool open;
  final bool locked;
  final bool done;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (background, foreground) = !open
        ? (AppColors.neutralGray, AppColors.locked)
        : done
        ? (AppColors.doneSoft, AppColors.done)
        : (AppColors.red, AppColors.white);
    return AppCard(
      tone: open ? CardTone.white : CardTone.locked,
      padding: const EdgeInsets.all(14),
      onTap: onTap,
      child: Row(
        children: [
          if (number != null && open && !done)
            CircleAvatar(
              radius: 24,
              backgroundColor: background,
              child: Text(
                '$number',
                style: textTheme.titleMedium?.copyWith(color: foreground),
              ),
            )
          else
            IconBubble(
              icon: locked
                  ? Icons.lock_outline
                  : done
                  ? Icons.check
                  : icon,
              background: background,
              foreground: foreground,
              size: 48,
            ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GermanText(titleGerman, style: textTheme.titleMedium),
                if (title case final title?)
                  WholeWords(child: Text(title, style: textTheme.bodyMedium)),
                if (details case final details?)
                  Text(details, style: textTheme.bodySmall),
                if (status case final status?)
                  Text(
                    status,
                    style: textTheme.bodySmall?.copyWith(
                      color: open && done ? AppColors.done : null,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
              ],
            ),
          ),
          if (onTap != null) const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

/// خطوات مهمّة (المحادثة، الكتابة): الطالب ينقّز لأيّ وحدة، والحالية حمراء.
/// [iconsOnly] (خطوات الكتابة): أيقونات برك، والاسم بضغطة طويلة.
class SkillStepBar<T> extends StatelessWidget {
  const SkillStepBar({
    super.key,
    required this.steps,
    required this.current,
    required this.onSelect,
    this.iconsOnly = false,
  });

  /// الخطوة، ومفتاحها، وأيقونتها، واسمها.
  final List<(T step, Key key, IconData icon, String label)> steps;
  final T current;
  final ValueChanged<T> onSelect;
  final bool iconsOnly;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.darkCard,
      padding: EdgeInsets.fromLTRB(
        PageWidth.side(context, 20),
        4,
        PageWidth.side(context, 20),
        14,
      ),
      child: Row(
        children: [
          for (final (i, (step, key, icon, label)) in steps.indexed) ...[
            if (i > 0) const SizedBox(width: 8),
            Expanded(
              child: Tooltip(
                message: label,
                child: Semantics(
                  button: true,
                  selected: step == current,
                  child: Material(
                    color: step == current
                        ? AppColors.red
                        : AppColors.blackRaised,
                    borderRadius: AppRadius.tileAll,
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      key: key,
                      onTap: () => onSelect(step),
                      child: SizedBox(
                        height: 46,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              children: [
                                Icon(icon, size: 22, color: AppColors.onDark),
                                if (!iconsOnly) ...[
                                  const SizedBox(width: 6),
                                  Text(
                                    label,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall
                                        ?.copyWith(color: AppColors.onDark),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
