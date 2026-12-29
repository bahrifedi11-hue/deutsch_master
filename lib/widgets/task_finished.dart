import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/daily_tasks.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'step_layout.dart';
import '../models/journey.dart';
import 'cheer.dart';

/// نهاية مهمّة يومية (محادثة، استماع): «أحسنت!»، الـXP اللي خذاهم بالحق،
/// والمهمّة التالية كان مازالت وحدة مفتوحة اليوم.
class TaskFinished extends StatelessWidget {
  const TaskFinished({
    super.key,
    required this.name,
    required this.levelCode,
    required this.id,
    required this.text,
    required this.earnedXp,
    required this.tasks,
    required this.allDone,
    required this.back,
    this.next,
    this.onNext,
  });

  /// بداية المفاتيح في التستات: `conversation`، `listening`.
  final String name;
  final String levelCode;

  /// معرّف المهمّة: يختار جملة التشجيع.
  final String id;
  final String text;

  /// 0 كي يعاود المهمّة ولا وصل للحدّ اليومي: ما يظهرش.
  final int earnedXp;
  final DailyTasks<Object?> tasks;

  /// كي تكمل مهام المستوى الكل.
  final String allDone;

  /// زرّ العودة للقائمة.
  final String back;

  /// زرّ المهمّة التالية، ولا null.
  final String? next;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    void leave() => Navigator.of(context).pop();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      const IconBubble(
                        icon: Icons.check,
                        background: AppColors.gold,
                        foreground: AppColors.black,
                        size: 88,
                      ),
                      const SizedBox(height: 20),
                      Text(
                        text,
                        key: ValueKey('$name-finished'),
                        textAlign: TextAlign.center,
                        style: textTheme.titleLarge,
                      ),
                      if (earnedXp > 0) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.conversationXp(earnedXp),
                          key: ValueKey('$name-xp'),
                          textDirection: TextDirection.ltr,
                          style: textTheme.headlineSmall?.copyWith(
                            color: AppColors.reward,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      CheerBanner(
                        levelCode: levelCode,
                        kind: CheerKind.exercise,
                        seed: CheerBanner.seedOf(id),
                      ),
                      if (tasks.remaining == 0) ...[
                        const SizedBox(height: 12),
                        Text(
                          allDone,
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      ] else if (next == null) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.dailyTomorrow,
                          key: const ValueKey('daily-tomorrow'),
                          textAlign: TextAlign.center,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (next case final next?) ...[
              StepButton(
                key: ValueKey('$name-next-topic'),
                label: next,
                onPressed: onNext,
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: leave,
                child: Text(back, textAlign: TextAlign.center),
              ),
            ] else
              StepButton(label: back, onPressed: leave),
          ],
        ),
      ),
    );
  }
}
