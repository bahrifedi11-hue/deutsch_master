import 'dart:math';
import 'dart:ui' show PathMetric;

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_colors.dart';

/// مشهد المقدّمة الكاملة: طيّارة من تونس لألمانيا، ومن بعد بوّابة
/// براندنبورغ. يعبّي الشاشة الكل، ومرسوم بالكود: بلا صور ولا ملفات.
///
/// الخريطة ما تتقلبش في العربية: تونس في الجنوب وألمانيا في الشمال.
class JourneyIntro extends StatelessWidget {
  const JourneyIntro({super.key, required this.animation});

  /// من 0 لـ1 على وقت المقدّمة الكل.
  final Animation<double> animation;

  /// اللوغو يبدا يظهر هنا، والكاميرا تعدّي من البوّابة.
  static const logoFrom = 0.68;

  /// جزء من الوقت، بداية ونهاية ناعمة.
  static Animation<double> part(
    Animation<double> parent,
    double from,
    double to, {
    Curve curve = Curves.easeInOutSine,
  }) => parent.drive(CurveTween(curve: Interval(from, to, curve: curve)));

  /// يظهر بين [a] و[b]، ويتلاشى بين [c] و[d].
  static Animation<double> _window(
    Animation<double> parent,
    double a,
    double b,
    double c,
    double d,
  ) => parent.drive(
    TweenSequence([
      if (a > 0) TweenSequenceItem(tween: ConstantTween(0.0), weight: a),
      TweenSequenceItem(tween: _fade(0, 1), weight: b - a),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: c - b),
      TweenSequenceItem(tween: _fade(1, 0), weight: d - c),
      TweenSequenceItem(tween: ConstantTween(0.0), weight: 1 - d),
    ]),
  );

  static Animatable<double> _fade(double from, double to) => Tween(
    begin: from,
    end: to,
  ).chain(CurveTween(curve: Curves.easeInOutSine));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ExcludeSemantics(
      child: RepaintBoundary(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            final route = _Route(size);
            Widget label(Offset at, double top, String text) => Positioned(
              left: at.dx - size.width * 0.25,
              top: top,
              width: size.width * 0.5,
              height: 44,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  text,
                  style: const TextStyle(
                    fontFamily: 'Tajawal',
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: AppColors.onDark,
                  ),
                ),
              ),
            );
            return Stack(
              fit: StackFit.expand,
              children: [
                FadeTransition(
                  opacity: _window(animation, 0.02, 0.1, 0.42, 0.52),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CustomPaint(
                        painter: _RoutePainter(
                          route,
                          part(
                            animation,
                            0.06,
                            0.43,
                            curve: Curves.easeInOutCubic,
                          ),
                        ),
                      ),
                      // تحت تونس وفوق ألمانيا: الطيّارة ما تعدّيش فوقهم.
                      label(
                        route.tunis,
                        route.tunis.dy + 48 * route.scale,
                        l10n.introTunisia,
                      ),
                      label(
                        route.germany,
                        route.germany.dy - 48 * route.scale - 44,
                        l10n.introGermany,
                      ),
                    ],
                  ),
                ),
                FadeTransition(
                  opacity: _window(animation, 0.43, 0.52, logoFrom, 0.78),
                  // الكاميرا تقرّب بالشوية، ومن بعد تعدّي من تحت البوّابة.
                  child: ScaleTransition(
                    alignment: const Alignment(0, 0.3),
                    scale: animation.drive(
                      Tween(begin: 1.0, end: 2.6).chain(
                        CurveTween(
                          curve: const Interval(
                            0.6,
                            0.8,
                            curve: Curves.easeInCubic,
                          ),
                        ),
                      ),
                    ),
                    child: CustomPaint(
                      painter: _GatePainter(
                        part(animation, 0.44, 0.62, curve: Curves.easeOutCubic),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// الطريق على قياس الشاشة، والشرطات محسوبة مرّة وحدة: الرسم يقعد خفيف.
class _Route {
  _Route(Size size)
    : scale = min(size.width / 360, size.height / 640),
      tunis = Offset(size.width * 0.27, size.height * 0.8),
      germany = Offset(size.width * 0.72, size.height * 0.25) {
    final w = size.width;
    final h = size.height;
    path = Path()
      ..moveTo(tunis.dx, tunis.dy)
      ..cubicTo(
        w * -0.12,
        h * 0.52,
        w * 1.08,
        h * 0.56,
        germany.dx,
        germany.dy,
      );
    metric = path.computeMetrics().first;
    dashes = Path();
    for (var d = 0.0; d < metric.length; d += 22) {
      dashes.addPath(
        metric.extractPath(d, min(d + 10, metric.length)),
        Offset.zero,
      );
    }
    final random = Random(7);
    stars = [
      for (var i = 0; i < 46; i++)
        (
          Offset(random.nextDouble() * w, random.nextDouble() * h),
          0.6 + random.nextDouble() * 1.2,
        ),
    ];
  }

  final double scale;
  final Offset tunis;
  final Offset germany;
  late final Path path;
  late final PathMetric metric;
  late final Path dashes;
  late final List<(Offset, double)> stars;
}

class _RoutePainter extends CustomPainter {
  _RoutePainter(this.route, this.flight) : super(repaint: flight);

  final _Route route;

  /// من 0 (تونس) لـ1 (ألمانيا).
  final Animation<double> flight;

  static final _white = Paint()..color = AppColors.white;
  static final _red = Paint()..color = AppColors.red;
  static final _gold = Paint()..color = AppColors.gold;
  static final _black = Paint()..color = AppColors.black;
  static final _star = Paint()..color = AppColors.white.withValues(alpha: 0.35);

  @override
  void paint(Canvas canvas, Size size) {
    final t = flight.value;
    for (final (at, radius) in route.stars) {
      canvas.drawCircle(at, radius, _star);
    }
    final line = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 5 * route.scale;
    canvas.drawPath(
      route.dashes,
      line..color = AppColors.white.withValues(alpha: 0.3),
    );
    final done = route.metric.length * t;
    if (done > 0) {
      canvas.drawPath(
        route.metric.extractPath(0, done),
        line..color = AppColors.gold,
      );
    }
    void pin(Offset at, Paint color) => canvas
      ..drawCircle(at, 15 * route.scale, _white)
      ..drawCircle(at, 10 * route.scale, color);
    pin(route.tunis, _red);
    pin(route.germany, _gold);

    final at = route.metric.getTangentForOffset(done);
    if (at == null) return;
    canvas
      ..save()
      ..translate(at.position.dx, at.position.dy)
      // الطيّارة مرسومة طالعة لفوق.
      ..rotate(atan2(at.vector.dy, at.vector.dx) + pi / 2)
      // تكبر كي تطلع، وترجع كي تهبط.
      ..scale(route.scale * (0.7 + 0.7 * sin(pi * t)));
    _plane(canvas);
    canvas.restore();
  }

  /// قرابة 120×130، والوسط في 0,0.
  static void _plane(Canvas canvas) {
    for (final x in const [-26.0, 26.0]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, -2), width: 9, height: 20),
          const Radius.circular(4),
        ),
        _gold,
      );
    }
    canvas
      ..drawPath(_wings, _white)
      ..drawPath(_wingTips, _red)
      ..drawPath(_tail, _red)
      ..drawPath(_body, _white)
      ..drawPath(_cockpit, _black);
  }

  static final _body = Path()
    ..moveTo(0, -66)
    ..cubicTo(7, -60, 9, -48, 9, -38)
    ..lineTo(9, 26)
    ..cubicTo(9, 42, 4, 56, 0, 64)
    ..cubicTo(-4, 56, -9, 42, -9, 26)
    ..lineTo(-9, -38)
    ..cubicTo(-9, -48, -7, -60, 0, -66)
    ..close();

  static final _cockpit = Path()
    ..moveTo(-5.5, -49)
    ..quadraticBezierTo(0, -57, 5.5, -49)
    ..lineTo(4.5, -45)
    ..quadraticBezierTo(0, -49, -4.5, -45)
    ..close();

  static final _wings = Path()
    ..moveTo(0, -20)
    ..lineTo(60, 18)
    ..lineTo(60, 27)
    ..lineTo(0, 11)
    ..lineTo(-60, 27)
    ..lineTo(-60, 18)
    ..close();

  static final _wingTips = Path()
    ..addPolygon(const [
      Offset(48, 10.4),
      Offset(60, 18),
      Offset(60, 27),
      Offset(48, 23.8),
    ], true)
    ..addPolygon(const [
      Offset(-48, 10.4),
      Offset(-60, 18),
      Offset(-60, 27),
      Offset(-48, 23.8),
    ], true);

  static final _tail = Path()
    ..moveTo(0, 38)
    ..lineTo(25, 56)
    ..lineTo(25, 63)
    ..lineTo(0, 56)
    ..lineTo(-25, 63)
    ..lineTo(-25, 56)
    ..close();

  @override
  bool shouldRepaint(_RoutePainter old) =>
      old.route != route || old.flight != flight;
}

class _GatePainter extends CustomPainter {
  _GatePainter(this.rise) : super(repaint: rise);

  /// من 0 (تحت الأرض) لـ1 (واقفة).
  final Animation<double> rise;

  /// قياس الرسم: 120 عرض، و[_height] علوّ.
  static const _height = 132.0;
  static const _columns = 78.0;

  @override
  void paint(Canvas canvas, Size size) {
    final t = rise.value;
    final white = Paint()..color = AppColors.white;
    final gold = Paint()..color = AppColors.gold;
    final red = Paint()..color = AppColors.red;
    final shade = Paint()..color = AppColors.black.withValues(alpha: 0.18);
    void bar(double l, double top, double w, double h, Paint paint) =>
        canvas.drawRect(Rect.fromLTWH(l, top, w, h), paint);

    // تعبّي العرض، وفي شاشة عريضة العلوّ هو اللي يحدّد.
    final scale = min(size.width * 0.94 / 120, size.height * 0.62 / _height);
    final half = size.width / 2 / scale;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2 + _height * scale * 0.52)
      ..scale(scale);
    // الأرض تتفتح من الوسط لطرفي الشاشة، والبوّابة تطلع منها.
    bar(-half * t, 0, 2 * half * t, 3, gold);
    bar(-half * t, 4.5, 2 * half * t, 3, red);
    canvas
      ..clipRect(Rect.fromLTRB(-half, -_height - 20, half, 0))
      ..translate(0, (_height + 4) * (1 - t));
    bar(-59, -5, 118, 5, white);
    for (final x in const [-54.0, -34.0, -15.0, 6.0, 25.0, 45.0]) {
      bar(x, -5 - _columns, 9, _columns, white);
      bar(x + 6, -5 - _columns, 3, _columns, shade);
      bar(x - 1.5, -5 - _columns, 12, 3, white);
      bar(x - 1.5, -8, 12, 3, white);
    }
    canvas.translate(0, -5 - _columns);
    bar(-57, -11, 114, 11, white);
    bar(-51, -7.5, 102, 3.5, gold);
    bar(-60, -17, 120, 6, white);
    bar(-44, -28, 88, 11, white);
    bar(-60, -11, 120, 1.2, shade);
    bar(-44, -17, 88, 1.2, shade);
    // العربة والخيول فوقها، مبسّطة.
    for (final x in const [-14.0, -7.0, 0.0, 7.0]) {
      canvas.drawRRect(
        RRect.fromRectAndCorners(
          Rect.fromLTWH(x + 0.5, -37, 6, 9),
          topLeft: const Radius.circular(3.5),
          topRight: const Radius.circular(3.5),
        ),
        white,
      );
    }
    bar(-1, -47, 2, 10, red);
    canvas
      ..drawCircle(const Offset(0, -48), 3, red)
      ..restore();
  }

  @override
  bool shouldRepaint(_GatePainter old) => old.rise != rise;
}
