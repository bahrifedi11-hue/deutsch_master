import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/daily_tasks.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';

/// قدّاش من مهمّة قادمة تظهر: البقية يقولها العدّاد.
const _upcomingShown = 3;

/// قائمة مهارة كيف تتعرض اليوم: «مهمّة اليوم»، ولا «المهمّة الجديدة غداً»،
/// ومن بعد القادمة (مقفولة) واللي كملت.
///
/// [tile] عنصر القائمة؛ `status` مكتوب كان المهمّة مقفولة، وقتها ما تتفتحش.
List<Widget> dailySections<T>(
  BuildContext context, {
  required DailyTasks<T> tasks,
  required Widget Function(T item, String? lockedStatus) tile,

  /// علاش المهمّة الجاية مقفولة كان السبب موش النهار (الدرس متاعها).
  String? Function(T item)? lockedBy,
}) {
  final l10n = context.l10n;
  final textTheme = Theme.of(context).textTheme;
  Widget heading(String text, String key) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 10),
    child: Text(text, key: ValueKey(key), style: textTheme.titleLarge),
  );
  Widget gap(Widget child) =>
      Padding(padding: const EdgeInsets.only(bottom: 10), child: child);

  String locked(int index, T item) =>
      lockedBy?.call(item) ??
      (index == 0 ? l10n.dailyOpensTomorrow : l10n.dailyLocked);

  final next = tasks.upcoming.firstOrNull;
  final waitsForLesson = next != null && lockedBy?.call(next) != null;
  return [
    if (tasks.today.isNotEmpty) ...[
      heading(l10n.dailyToday(tasks.today.length), 'daily-today'),
      for (final item in tasks.today) gap(tile(item, null)),
    ] else if (next != null && !waitsForLesson) ...[
      const SizedBox(height: 16),
      AppCard(
        key: const ValueKey('daily-tomorrow'),
        tone: CardTone.gold,
        child: Row(
          children: [
            const Icon(Icons.event_available_outlined, color: AppColors.reward),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.dailyTomorrow, style: textTheme.titleMedium),
                  Text(l10n.dailyTomorrowBody, style: textTheme.bodySmall),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
    if (next != null) ...[
      heading(l10n.dailyUpcoming, 'daily-upcoming'),
      for (final (i, item) in tasks.upcoming.take(_upcomingShown).indexed)
        gap(tile(item, locked(i, item))),
    ],
    if (tasks.done.isNotEmpty) ...[
      heading(l10n.dailyDone, 'daily-done'),
      for (final item in tasks.done) gap(tile(item, null)),
    ],
  ];
}

/// «المتبقّي: 44» في البطاقة الفوقانية.
class DailyRemaining extends StatelessWidget {
  const DailyRemaining(this.tasks, {super.key, this.color});

  final DailyTasks<Object?> tasks;
  final Color? color;

  @override
  Widget build(BuildContext context) => Text(
    context.l10n.dailyRemaining(tasks.remaining),
    key: const ValueKey('daily-remaining'),
    style: Theme.of(context).textTheme.bodyMedium
        ?.copyWith(color: color, fontWeight: FontWeight.w700),
  );
}

/// السطر الأخير في بطاقات «تعلّم»: مهمّة اليوم، ولا الجديدة غدوة، ولا
/// [allDone]. [title] عنوان المهمّة، ولا null كان ما تترجمتش بعد.
String dailySummary<T>(
  BuildContext context,
  DailyTasks<T> tasks, {
  required String? Function(T item) title,
  required String allDone,
  String? Function(T item)? lockedBy,
}) {
  final l10n = context.l10n;
  if (tasks.today.firstOrNull case final item?) {
    final name = title(item);
    return name == null ? l10n.inTranslation : l10n.dailyTodayNamed(name);
  }
  if (tasks.upcoming.firstOrNull case final item?) {
    return lockedBy?.call(item) ?? l10n.dailyTomorrow;
  }
  return allDone;
}
