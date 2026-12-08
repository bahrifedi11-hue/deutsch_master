import 'package:material_ui/material_ui.dart';

import '../models/level.dart';
import '../theme/app_colors.dart';

/// خريطة المستويات: مسار عمودي يربط بين المستويات بالترتيب.
class LevelMap extends StatelessWidget {
  const LevelMap({super.key, required this.levels, this.onLevelTap});

  final List<Level> levels;
  final ValueChanged<Level>? onLevelTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < levels.length; i++)
          _LevelNode(
            level: levels[i],
            isFirst: i == 0,
            isLast: i == levels.length - 1,
            onTap: onLevelTap == null ? null : () => onLevelTap!(levels[i]),
          ),
      ],
    );
  }
}

class _LevelNode extends StatelessWidget {
  const _LevelNode({
    required this.level,
    required this.isFirst,
    required this.isLast,
    this.onTap,
  });

  final Level level;
  final bool isFirst;
  final bool isLast;
  final VoidCallback? onTap;

  static const _nodeSize = 52.0;

  @override
  Widget build(BuildContext context) {
    final unlocked = level.isUnlocked;
    final lineColor = unlocked ? AppColors.primary : AppColors.divider;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // عمود المسار: خط + دائرة المستوى.
          SizedBox(
            width: _nodeSize,
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: 3,
                    color: isFirst ? AppColors.transparent : lineColor,
                  ),
                ),
                _LevelCircle(level: level, size: _nodeSize),
                Expanded(
                  child: Container(
                    width: 3,
                    color: isLast ? AppColors.transparent : AppColors.divider,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: _LevelCard(level: level, onTap: onTap),
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelCircle extends StatelessWidget {
  const _LevelCircle({required this.level, required this.size});

  final Level level;
  final double size;

  @override
  Widget build(BuildContext context) {
    final unlocked = level.isUnlocked;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          SizedBox.expand(
            child: CircularProgressIndicator(
              value: unlocked ? level.progress : 0,
              strokeWidth: 4,
              color: AppColors.primary,
              backgroundColor: unlocked
                  ? AppColors.primarySoft
                  : AppColors.lockedSurface,
            ),
          ),
          Container(
            width: size - 12,
            height: size - 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: unlocked ? AppColors.primary : AppColors.lockedSurface,
            ),
            alignment: Alignment.center,
            child: Text(
              level.code,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: unlocked ? AppColors.white : AppColors.locked,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LevelCard extends StatelessWidget {
  const _LevelCard({required this.level, this.onTap});

  final Level level;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final unlocked = level.isUnlocked;
    final mutedColor = unlocked ? null : AppColors.locked;

    return Card(
      color: unlocked ? AppColors.surface : AppColors.lockedSurface,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: unlocked ? onTap : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      level.title,
                      style: textTheme.titleMedium?.copyWith(color: mutedColor),
                    ),
                  ),
                  if (unlocked && !level.awaitingExams)
                    Text(
                      '${level.progressPercent}%',
                      style: textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                      ),
                    )
                  else if (!unlocked)
                    const Icon(
                      Icons.lock_outline,
                      size: 20,
                      color: AppColors.locked,
                      semanticLabel: 'مقفل',
                    ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                level.description,
                style: textTheme.bodySmall?.copyWith(color: mutedColor),
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  // المستوى المقفول ما يورّيش تقدّم، حتى كان دروسو كملت.
                  value: unlocked ? level.progress : 0,
                  minHeight: 6,
                  backgroundColor: unlocked
                      ? AppColors.primarySoft
                      : AppColors.divider,
                ),
              ),
              if (level.awaitingExams ||
                  (!unlocked && level.completedLessons > 0)) ...[
                const SizedBox(height: 6),
                Text(
                  level.countsLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: unlocked ? AppColors.primary : AppColors.locked,
                    fontWeight: unlocked ? FontWeight.w700 : null,
                  ),
                ),
              ],
              if (!unlocked) ...[
                const SizedBox(height: 6),
                Text(
                  'يُفتح بعد النجاح في امتحانات المستوى السابق',
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.locked,
                    fontSize: 11,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
