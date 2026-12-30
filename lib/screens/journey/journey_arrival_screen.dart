import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/journey.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/confetti.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/reward_motion.dart';
import '../../widgets/step_layout.dart';
import '../../widgets/page_width.dart';

/// الاحتفال الكبير: الطالب نجح في امتحانات المستوى الكل ووصل لمرحلة
/// جديدة (ولا لبرلين، بعد C1). يجي مرّة وحدة، فوق نتيجة الامتحان.
class JourneyArrivalScreen extends StatelessWidget {
  const JourneyArrivalScreen({super.key, required this.passedLevel});

  final String passedLevel;

  static Future<void> open(BuildContext context, String passedLevel) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => JourneyArrivalScreen(passedLevel: passedLevel),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final next = JourneyStage.of(passedLevel).next;
    return Scaffold(
      key: const ValueKey('journey-arrival'),
      backgroundColor: AppColors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          PageBody(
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
                            const WinCup(
                              key: ValueKey('arrival-cup'),
                              size: 84,
                            ),
                            const SizedBox(height: 24),
                            _SceneReveal(
                              child: ClipRRect(
                                borderRadius: AppRadius.cardAll,
                                child: ColoredBox(
                                  color: AppColors.goldSoft,
                                  child: JourneyScene(
                                    stage: next ?? JourneyStage.arrival,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 28),
                            Text(
                              l10n.arrivalPassed(
                                GermanText.isolate(passedLevel),
                              ),
                              textAlign: TextAlign.center,
                              style: textTheme.titleMedium?.copyWith(
                                color: AppColors.rewardOnDark,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              next == null
                                  ? l10n.arrivalEndTitle
                                  : l10n.arrivalNewStage(
                                      l10n.journeyStage(next),
                                    ),
                              key: const ValueKey('arrival-title'),
                              textAlign: TextAlign.center,
                              style: textTheme.headlineMedium?.copyWith(
                                color: AppColors.onDark,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              next == null
                                  ? l10n.arrivalEndBody
                                  : l10n.journeyStageBody(next),
                              textAlign: TextAlign.center,
                              style: textTheme.bodyLarge?.copyWith(
                                color: AppColors.onDarkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  StepButton(
                    key: const ValueKey('arrival-continue'),
                    label: l10n.proceed,
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),
          ),
          const Confetti(pieces: 130),
        ],
      ),
    );
  }
}

/// المرحلة الجديدة تكبر وتطلع بعد الكأس.
class _SceneReveal extends StatelessWidget {
  const _SceneReveal({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppMotion.of(context, rewardMotion),
    curve: const Interval(.25, 1, curve: Curves.easeOutBack),
    builder: (_, t, child) => Opacity(
      opacity: t.clamp(0, 1),
      child: Transform.scale(scale: .7 + .3 * t, child: child),
    ),
    child: child,
  );
}
