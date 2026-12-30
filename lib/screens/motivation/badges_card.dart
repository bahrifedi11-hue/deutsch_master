import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/day.dart';
import '../../models/motivation.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';

/// في «تقدّمي»: الشارات كميداليات. المحصّلة ذهبية بتاريخها، والمقفولة رمادية
/// وتقول كيفاش تتربح ووين وصل.
class BadgesCard extends StatelessWidget {
  const BadgesCard({super.key});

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
              // عمودين، ولا واحد كي البلاصة ما تكفّيش (شاشة ضيّقة، خط كبير).
              final columns =
                  constraints.maxWidth /
                          MediaQuery.textScalerOf(context).scale(1) >=
                      270
                  ? 2
                  : 1;
              Widget tile(Achievement b) => _BadgeTile(
                key: ValueKey('badge-${b.id}'),
                badge: b,
                on: progress.achievedOn(b),
                progress: progress.badgeProgress(b),
              );
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < badges.length; i += columns) ...[
                    if (i > 0) const SizedBox(height: 10),
                    if (columns == 1)
                      IntrinsicHeight(child: tile(badges[i]))
                    else
                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(child: tile(badges[i])),
                            const SizedBox(width: 10),
                            Expanded(
                              child: i + 1 < badges.length
                                  ? tile(badges[i + 1])
                                  : const SizedBox.shrink(),
                            ),
                          ],
                        ),
                      ),
                  ],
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
    required this.on,
    required this.progress,
  });

  final Achievement badge;
  final Day? on;
  final ({int done, int total})? progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final on = this.on;
    final earned = on != null;
    return MergeSemantics(
      child: Container(
        padding: const EdgeInsets.fromLTRB(10, 14, 10, 12),
        decoration: BoxDecoration(
          color: earned ? AppColors.goldSoft : AppColors.lightGray,
          borderRadius: AppRadius.tileAll,
          border: Border.all(
            color: earned ? AppColors.gold : AppColors.divider,
          ),
        ),
        child: Column(
          children: [
            BadgeMedal(badge: badge, earned: earned),
            const SizedBox(height: 8),
            Text(
              l10n.badgeTitle(badge),
              textAlign: TextAlign.center,
              style: textTheme.titleSmall,
            ),
            const SizedBox(height: 2),
            Text(
              earned
                  ? l10n.badgeEarnedOn(
                      l10n.badgeDescription(badge),
                      '\u2066${on.shortLabel}\u2069',
                    )
                  : l10n.badgeHow(badge),
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
            if (progress case final p? when !earned) ...[
              const Spacer(),
              const SizedBox(height: 8),
              AppProgressBar(value: p.done / p.total, height: 6),
              const SizedBox(height: 4),
              Text(
                '${p.done} / ${p.total}',
                textDirection: TextDirection.ltr,
                style: textTheme.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// ميدالية بشريطين (أسود وأحمر) وقرص ذهبي مسنّن. المقفولة: رمادية بقفل.
class BadgeMedal extends StatelessWidget {
  const BadgeMedal({super.key, required this.badge, required this.earned});

  final Achievement badge;
  final bool earned;

  static const _width = 68.0;
  static const _height = 80.0;

  static IconData _icon(AchievementIcon icon) => switch (icon) {
    AchievementIcon.lesson => Icons.school,
    AchievementIcon.streak => Icons.local_fire_department,
    AchievementIcon.words => Icons.menu_book,
    AchievementIcon.level => Icons.workspace_premium,
    AchievementIcon.reading => Icons.description,
  };

  @override
  Widget build(BuildContext context) {
    final color = earned ? AppColors.gold : AppColors.locked;
    return SizedBox(
      width: _width,
      height: _height,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _MedalPainter(earned: earned)),
          ),
          SizedBox.square(
            dimension: _width,
            child: Center(
              child: badge.levelCode != null
                  // رمز المستوى عوض الأيقونة؛ الاسم تحتو يقولو.
                  ? ExcludeSemantics(
                      child: Text(
                        badge.levelCode!,
                        textDirection: TextDirection.ltr,
                        textScaler: TextScaler.noScaling,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w700,
                          fontSize: 20,
                        ),
                      ),
                    )
                  : Icon(_icon(badge.icon), color: color, size: 28),
            ),
          ),
          if (!earned)
            PositionedDirectional(
              end: 0,
              bottom: 8,
              child: Container(
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.divider),
                ),
                child: Icon(
                  Icons.lock_outline,
                  size: 16,
                  color: AppColors.locked,
                  semanticLabel: context.l10n.locked,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _MedalPainter extends CustomPainter {
  const _MedalPainter({required this.earned});

  final bool earned;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.width / 2);
    final radius = size.width / 2;
    final paint = Paint()..isAntiAlias = true;

    // الشريطان تحت القرص، بذيل مقصوص.
    for (final (direction, color) in [
      (-1.0, AppColors.black),
      (1.0, AppColors.red),
    ]) {
      final inner = center.dx + direction * 2;
      final outer = center.dx + direction * 21;
      final bottom = size.height;
      canvas.drawPath(
        Path()
          ..moveTo(inner, center.dy)
          ..lineTo(inner, bottom - 5)
          ..lineTo((inner + outer) / 2, bottom - 10)
          ..lineTo(outer, bottom)
          ..lineTo(outer, center.dy)
          ..close(),
        paint..color = earned ? color : AppColors.neutralGray,
      );
    }

    // القرص المسنّن.
    const teeth = 16;
    final edge = Path();
    for (var i = 0; i <= teeth * 2; i++) {
      final r = i.isEven ? radius : radius - 4;
      final p = center + Offset.fromDirection(i * pi / teeth, r);
      i == 0 ? edge.moveTo(p.dx, p.dy) : edge.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      edge..close(),
      paint..color = earned ? AppColors.gold : AppColors.neutralGray,
    );
    canvas.drawCircle(
      center,
      radius - 9,
      paint..color = earned ? AppColors.black : AppColors.lockedSurface,
    );
  }

  @override
  bool shouldRepaint(_MedalPainter old) => old.earned != earned;
}
