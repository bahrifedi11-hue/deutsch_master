import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// قصاصات بألوان العلم تطيح مرّة وحدة وتوفى، وما تمنع حتى ضغطة. بلا حركة
/// (إعداد الهاتف): ما تظهرش.
class Confetti extends StatelessWidget {
  const Confetti({super.key, this.pieces = 60});

  final int pieces;

  static const duration = Duration(milliseconds: 1400);

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: ExcludeSemantics(
      child: RepaintBoundary(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: AppMotion.of(context, duration),
          builder: (_, t, _) => CustomPaint(
            painter: _ConfettiPainter(t, pieces),
            size: Size.infinite,
          ),
        ),
      ),
    ),
  );
}

class _ConfettiPainter extends CustomPainter {
  const _ConfettiPainter(this.t, this.pieces);

  final double t;
  final int pieces;

  static const _colors = [AppColors.gold, AppColors.red, AppColors.white];

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    // نفس الـ seed في كل صورة: كل قصاصة تكمّل طريقها.
    final random = Random(7);
    final paint = Paint();
    for (var i = 0; i < pieces; i++) {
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
        ..rotate(sway + spin * fall)
        ..drawRect(
          const Rect.fromLTWH(-4, -7, 8, 14),
          paint..color = _colors[i % _colors.length],
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.t != t;
}
