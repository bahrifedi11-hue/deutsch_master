import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/journey.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// مشهد المرحلة (2:1). [faded]: بألوان [AppJourneyColors.faded] الفاتحة،
/// للخلفيات والمراحل اللي مازالت.
class JourneyScene extends StatelessWidget {
  const JourneyScene({super.key, required this.stage, this.faded = false});

  static const aspectRatio = 2.0;

  final JourneyStage stage;
  final bool faded;

  @override
  Widget build(BuildContext context) => AspectRatio(
    aspectRatio: aspectRatio,
    child: SvgPicture.asset(
      stage.asset,
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      colorMapper: faded ? const _FadedColors() : null,
    ),
  );
}

class _FadedColors extends ColorMapper {
  const _FadedColors();

  @override
  Color substitute(String? id, String element, String attribute, Color color) =>
      AppJourneyColors.faded[color] ?? color;
}

/// خلفية المرحلة في شاشات المستوى ودروسو: المشهد فاتح برشا وثابت في أسفل
/// الشاشة، والمحتوى يتسكرول فوقو. الكتيبة تتقرا فوق أي لون منو
/// (`test/journey_test.dart` يتثبّت من التباين).
class JourneyBackdrop extends StatelessWidget {
  const JourneyBackdrop({
    super.key,
    required this.levelCode,
    required this.child,
  });

  final String levelCode;
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    children: [
      Align(
        alignment: Alignment.bottomCenter,
        child: RepaintBoundary(
          child: JourneyScene(stage: JourneyStage.of(levelCode), faded: true),
        ),
      ),
      child,
    ],
  );
}

/// لافتة المرحلة فوق المستوى: المشهد، و«المرحلة 2 من 6»، واسمها ووصفها.
class JourneyStageBanner extends StatelessWidget {
  const JourneyStageBanner({super.key, required this.levelCode, this.footer});

  final String levelCode;

  /// تحت الوصف (التقدّم في «تقدّمي»).
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final stage = JourneyStage.of(levelCode);
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      key: ValueKey('stage-banner-$levelCode'),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: AppRadius.cardAll,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ColoredBox(
            color: AppColors.goldSoft,
            child: JourneyScene(stage: stage),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 4, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.journeyStageOf(stage.number, JourneyStage.values.length),
                  style: textTheme.bodySmall?.copyWith(
                    color: AppColors.rewardOnDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  l10n.journeyStage(stage),
                  style: textTheme.titleLarge?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
                Text(
                  l10n.journeyStageBody(stage),
                  style: textTheme.bodyMedium?.copyWith(
                    color: AppColors.onDarkMuted,
                  ),
                ),
                if (footer case final footer?) ...[
                  const SizedBox(height: 14),
                  footer,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
