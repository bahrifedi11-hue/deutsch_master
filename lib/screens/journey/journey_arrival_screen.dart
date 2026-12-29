import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/journey.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/step_layout.dart';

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
          SafeArea(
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
                            ClipRRect(
                              borderRadius: AppRadius.cardAll,
                              child: ColoredBox(
                                color: AppColors.goldSoft,
                                child: JourneyScene(
                                  stage: next ?? JourneyStage.arrival,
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
          const IgnorePointer(child: ExcludeSemantics(child: _Confetti())),
        ],
      ),
    );
  }
}

/// قصاصات بألوان العلم تطيح مرّة وحدة وتوفى. بلا حركة: ما تظهرش.
class _Confetti extends StatelessWidget {
  const _Confetti();

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppMotion.of(context, const Duration(milliseconds: 3200)),
    builder: (_, t, _) => CustomPaint(painter: _ConfettiPainter(t)),
  );
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter(this.t);

  final double t;

  static const _colors = [AppColors.gold, AppColors.red, AppColors.white];

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    // نفس الـ seed في كل صورة: كل قصاصة تكمّل طريقها.
    final random = Random(7);
    final paint = Paint();
    for (var i = 0; i < 70; i++) {
      final x = random.nextDouble();
      final late = random.nextDouble() * .35;
      final sway = random.nextDouble() * 2 * pi;
      final spin = random.nextDouble() * 8;
      final fall = (t - late) / (1 - .35);
      if (fall <= 0 || fall >= 1) continue;
      canvas
        ..save()
        ..translate(
          x * size.width + sin(sway + fall * 6) * 18,
          fall * (size.height + 40) - 20,
        )
        ..rotate(sway + spin * fall);
      canvas.drawRect(
        const Rect.fromLTWH(-4, -7, 8, 14),
        paint..color = _colors[i % _colors.length],
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
