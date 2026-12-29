import 'dart:math';
import 'dart:ui' show PathMetric, Tangent;

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';

/// مشهد أوّل فتحة: طيّارة من تونس لألمانيا، ومن بعد بوّابة براندنبورغ.
/// مرسوم بالكود الكل: بلا صور ولا ملفات تتحمّل.
///
/// الخريطة ما تتقلبش في العربية: تونس في الجنوب وألمانيا في الشمال.
class JourneyIntro extends StatelessWidget {
  const JourneyIntro({super.key, required this.animation});

  /// من 0 لـ1 على وقت المقدّمة الكل.
  final Animation<double> animation;

  /// اللوغو يبدا يظهر هنا، والبوّابة تتنحّى.
  static const logoFrom = 0.66;

  static const _size = Size(360, 560);
  static const _tunis = Offset(118, 452);
  static const _germany = Offset(232, 118);

  static double _part(double t, double from, double to) =>
      AppMotion.curve.transform(((t - from) / (to - from)).clamp(0.0, 1.0));

  static double _routeOpacity(double t) =>
      _part(t, 0.02, 0.1) * (1 - _part(t, 0.42, 0.52));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // تحت تونس وفوق ألمانيا: الطيّارة ما تعدّيش فوق الكتيبة.
    Widget label(Offset at, double dy, String text) => Positioned(
      left: at.dx - 90,
      top: at.dy + dy,
      width: 180,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontFamily: 'Tajawal',
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: AppColors.onDark,
        ),
      ),
    );
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: FittedBox(
          child: SizedBox.fromSize(
            size: _size,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(painter: _IntroPainter(animation)),
                ),
                Positioned.fill(
                  child: FadeTransition(
                    opacity: _RouteOpacity(animation),
                    child: Stack(
                      children: [
                        label(_tunis, 14, l10n.introTunisia),
                        label(_germany, -54, l10n.introGermany),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RouteOpacity extends Animation<double>
    with AnimationWithParentMixin<double> {
  _RouteOpacity(this.parent);

  @override
  final Animation<double> parent;

  @override
  double get value => JourneyIntro._routeOpacity(parent.value);
}

class _IntroPainter extends CustomPainter {
  _IntroPainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  static final PathMetric _route =
      (Path()
            ..moveTo(JourneyIntro._tunis.dx, JourneyIntro._tunis.dy)
            ..cubicTo(
              40,
              330,
              300,
              270,
              JourneyIntro._germany.dx,
              JourneyIntro._germany.dy,
            ))
          .computeMetrics()
          .first;

  @override
  void paint(Canvas canvas, Size size) {
    final t = animation.value;
    final route = JourneyIntro._routeOpacity(t);
    if (route > 0) _paintRoute(canvas, t, route);
    final gate =
        JourneyIntro._part(t, 0.42, 0.58) *
        (1 -
            JourneyIntro._part(
              t,
              JourneyIntro.logoFrom,
              JourneyIntro.logoFrom + 0.08,
            ));
    if (gate > 0) _paintGate(canvas, t, gate);
  }

  void _paintRoute(Canvas canvas, double t, double opacity) {
    // الطيّارة تقلع وتهبط بالشوية.
    final flight = Curves.easeInOutSine.transform(
      ((t - 0.06) / 0.38).clamp(0.0, 1.0),
    );
    final done = _route.length * flight;
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3;
    for (var d = 0.0; d < _route.length; d += 14) {
      canvas.drawPath(
        _route.extractPath(d, min(d + 6, _route.length)),
        line
          ..color = d < done
              ? AppColors.gold.withValues(alpha: opacity)
              : AppColors.white.withValues(alpha: opacity * 0.25),
      );
    }
    void pin(Offset at, Color color) {
      canvas
        ..drawCircle(
          at,
          9,
          Paint()..color = AppColors.white.withValues(alpha: opacity),
        )
        ..drawCircle(at, 6, Paint()..color = color.withValues(alpha: opacity));
    }

    pin(JourneyIntro._tunis, AppColors.red);
    pin(JourneyIntro._germany, AppColors.gold);

    final Tangent? at = _route.getTangentForOffset(done);
    if (at == null) return;
    canvas
      ..save()
      ..translate(at.position.dx, at.position.dy)
      // الطيّارة مرسومة طالعة لفوق.
      ..rotate(atan2(at.vector.dy, at.vector.dx) + pi / 2)
      ..scale(1 + 0.35 * sin(pi * flight));
    final white = Paint()..color = AppColors.white.withValues(alpha: opacity);
    final red = Paint()..color = AppColors.red.withValues(alpha: opacity);
    canvas
      ..drawPath(_wings, white)
      ..drawPath(_tail, red)
      ..drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTRB(-4, -21, 4, 19),
          const Radius.circular(4),
        ),
        white,
      )
      ..restore();
  }

  static final _wings = Path()
    ..moveTo(0, -8)
    ..lineTo(22, 7)
    ..lineTo(22, 12)
    ..lineTo(0, 5)
    ..lineTo(-22, 12)
    ..lineTo(-22, 7)
    ..close();

  static final _tail = Path()
    ..moveTo(0, 10)
    ..lineTo(10, 18)
    ..lineTo(10, 22)
    ..lineTo(0, 19)
    ..lineTo(-10, 22)
    ..lineTo(-10, 18)
    ..close();

  void _paintGate(Canvas canvas, double t, double opacity) {
    final rise = JourneyIntro._part(t, 0.42, 0.6);
    final white = Paint()..color = AppColors.white.withValues(alpha: opacity);
    final gold = Paint()..color = AppColors.gold.withValues(alpha: opacity);
    final red = Paint()..color = AppColors.red.withValues(alpha: opacity);
    void bar(double l, double top, double w, double h, Paint paint) =>
        canvas.drawRect(Rect.fromLTWH(l, top, w, h), paint);

    canvas
      ..save()
      ..translate(180, 340)
      ..scale(2);
    // الأرض تتفتح من الوسط، والبوّابة تطلع منها.
    bar(-74 * rise, 0, 148 * rise, 2, gold);
    bar(-74 * rise, 3, 148 * rise, 2, red);
    canvas
      ..clipRect(const Rect.fromLTRB(-80, -100, 80, 0))
      ..translate(0, 90 * (1 - rise));
    bar(-59, -5, 118, 5, white);
    for (final x in const [-52.0, -32.0, -14.0, 6.0, 24.0, 44.0]) {
      bar(x, -42, 8, 37, white);
    }
    bar(-54, -52, 108, 9, white);
    bar(-48, -49, 96, 3, gold);
    bar(-60, -59, 120, 6, white);
    bar(-44, -69, 88, 9, white);
    // العربة والخيول فوقها، مبسّطة.
    for (final x in const [-12.0, -6.0, 0.0, 6.0]) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x, -76, 5, 7),
          topLeft: const Radius.circular(3),
          topRight: const Radius.circular(3),
        ),
        white,
      );
    }
    bar(-0.5, -84, 2, 8, red);
    canvas
      ..drawCircle(const Offset(0.5, -85), 2.6, red)
      ..restore();
  }

  @override
  bool shouldRepaint(_IntroPainter old) => old.animation != animation;
}
