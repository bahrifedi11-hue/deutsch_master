// يرسم أيقونة التطبيق وصور شاشة البداية واقتراحات الأيقونة بالكود.
//
//   flutter test tool/brand_assets_test.dart
//   dart run flutter_launcher_icons
//   dart run flutter_native_splash:create
//
// يكتب: assets/icon/ (الأيقونة المختارة: 1b بالإطار الذهبي B)،
// assets/splash/، docs/design/icons/ (الاقتراحات وcompare.png)، و
// docs/play_store/ (أيقونة 512 وfeature graphic).
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:deutsch_master/theme/app_colors.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const double s = 1024;

class Style {
  const Style({
    required this.bg,
    required this.cap,
    required this.capBody,
    required this.tassel,
    required this.page,
    required this.pageLine,
    required this.edgeOuter,
    required this.edgeInner,
    required this.outline,
    this.scale = 1,
    this.ribbon = false,
    this.frame,
    this.centerY = 522,
    this.stripeHalf,
    this.stripeTop = 856,
    this.stripeH = 30,
    this.stripeGap = 10,
    this.separator,
  });

  /// لون الخط اللي يفرّق لوح القبعة على جسمها (الخلفية كان null).
  final Color? separator;

  /// مركز الرسمة (بإحداثيات الرسم) اللي يجي في وسط الأيقونة.
  final double centerY;

  /// نصّ عرض خطوط العلم تحت الكتاب (null: ما فماش).
  final double? stripeHalf;
  final double stripeTop, stripeH, stripeGap;

  final Color bg, cap, capBody, tassel, page, pageLine, edgeOuter, edgeInner;
  final Color? outline, frame;
  final double scale;
  final bool ribbon;
}

Path leftPage(double dy) => Path()
  ..moveTo(512, 792 + dy)
  ..lineTo(512, 552 + dy)
  ..quadraticBezierTo(380, 500 + dy, 214, 532 + dy)
  ..lineTo(196, 772 + dy)
  ..quadraticBezierTo(380, 744 + dy, 512, 792 + dy)
  ..close();

Path mirror(Path p) => p.transform(
  (Matrix4.identity()
        ..translateByDouble(s, 0, 0, 1)
        ..scaleByDouble(-1, 1, 1, 1))
      .storage,
);

void paintIcon(Canvas c, Style st) {
  final p = Paint()..isAntiAlias = true;
  c.drawRect(const Rect.fromLTWH(0, 0, s, s), p..color = st.bg);

  if (st.ribbon) {
    // شريط صغير بألوان العلم في الزاوية الفوقانية اليمنى.
    c.save();
    c.clipPath(
      Path()
        ..moveTo(s - 300, 0)
        ..lineTo(s, 0)
        ..lineTo(s, 300)
        ..close(),
    );
    final colors = [AppColors.black, AppColors.red, AppColors.gold];
    for (var i = 0; i < 3; i++) {
      final d = 300.0 - i * 62;
      c.drawPath(
        Path()
          ..moveTo(s - d, 0)
          ..lineTo(s - d + 62, 0)
          ..lineTo(s, d - 62)
          ..lineTo(s, d)
          ..close(),
        p..color = colors[i],
      );
    }
    c.restore();
  }

  if (st.frame != null) {
    c.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(84, 84, s - 168, s - 168),
        const Radius.circular(170),
      ),
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 24
        ..color = st.frame!,
    );
  }

  c.save();
  // كل شي في الوسط، يكبر حول المركز.
  c.translate(s / 2, s / 2);
  c.scale(st.scale);
  c.translate(-s / 2, -st.centerY);

  // الكتاب: حافّة حمراء، حافّة ذهبية، ومن بعد الورق.
  for (final side in [leftPage, (double d) => mirror(leftPage(d))]) {
    c.drawPath(side(44), p..color = st.edgeOuter);
    c.drawPath(side(22), p..color = st.edgeInner);
    final page = side(0);
    c.drawPath(page, p..color = st.page);
    if (st.outline != null) {
      c.drawPath(
        page,
        Paint()
          ..isAntiAlias = true
          ..style = PaintingStyle.stroke
          ..strokeWidth = 14
          ..strokeJoin = StrokeJoin.round
          ..color = st.outline!,
      );
    }
  }
  // سطور في الصفحتين.
  final line = Paint()
    ..isAntiAlias = true
    ..strokeWidth = 16
    ..strokeCap = StrokeCap.round
    ..color = st.pageLine;
  for (var i = 0; i < 3; i++) {
    final y = 612.0 + i * 46;
    c.drawLine(Offset(262, y + 4), Offset(448, y - 10 + i * 2), line);
    c.drawLine(Offset(s - 262, y + 4), Offset(s - 448, y - 10 + i * 2), line);
  }

  // خطوط العلم: أسود، أحمر، ذهبي، تحت الكتاب.
  final half = st.stripeHalf;
  if (half != null) {
    const flag = [AppColors.black, AppColors.red, AppColors.gold];
    for (var i = 0; i < 3; i++) {
      final top = st.stripeTop + i * (st.stripeH + st.stripeGap);
      c.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTRB(512 - half, top, 512 + half, top + st.stripeH),
          Radius.circular(st.stripeH / 2),
        ),
        p..color = flag[i],
      );
    }
  }

  // القبعة: الجسم، اللوح، الشرّابة.
  c.drawPath(
    Path()
      ..moveTo(352, 360)
      ..lineTo(672, 360)
      ..lineTo(660, 520)
      ..quadraticBezierTo(512, 574, 364, 520)
      ..close(),
    p..color = st.capBody,
  );
  final board = Path()
    ..moveTo(512, 196)
    ..lineTo(820, 330)
    ..lineTo(512, 464)
    ..lineTo(204, 330)
    ..close();
  c.drawPath(board, p..color = st.cap);
  if (st.cap == st.capBody) {
    // القبعة بلون واحد: خط بلون الخلفية يفرّق اللوح على الجسم.
    c.drawPath(
      board,
      Paint()
        ..isAntiAlias = true
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..strokeJoin = StrokeJoin.round
        ..color = st.separator ?? st.bg,
    );
    c.drawPath(board, p..color = st.cap);
  }
  final cord = Paint()
    ..isAntiAlias = true
    ..strokeWidth = 18
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..style = PaintingStyle.stroke
    ..color = st.tassel;
  c.drawPath(
    Path()
      ..moveTo(512, 330)
      ..lineTo(742, 372)
      ..lineTo(742, 498),
    cord,
  );
  c.drawCircle(const Offset(512, 330), 20, p..color = st.tassel);
  c.drawPath(
    Path()
      ..moveTo(742, 486)
      ..lineTo(770, 576)
      ..lineTo(714, 576)
      ..close(),
    p..color = st.tassel,
  );
  c.restore();
}

Future<ui.Image> render(Style st, {double size = s, bool mask = false}) async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  final k = size / s;
  c.scale(k);
  if (mask) {
    // معاينة كيف تبان على الهاتف (شكل مربّع بزوايا مدوّرة).
    c.clipRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, s, s),
        const Radius.circular(230),
      ),
    );
  }
  paintIcon(c, st);
  return rec.endRecording().toImage(size.round(), size.round());
}

Future<void> save(ui.Image img, String path) async {
  final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
  File(path).writeAsBytesSync(bytes!.buffer.asUint8List());
}

const white1 = Style(
  bg: AppColors.white,
  cap: AppColors.black,
  capBody: AppColors.black,
  tassel: AppColors.gold,
  page: AppColors.white,
  pageLine: AppColors.neutralGray,
  edgeOuter: AppColors.red,
  edgeInner: AppColors.gold,
  outline: AppColors.black,
  ribbon: true,
);

// 1b و1c: من غير شريط الزاوية؛ حواف الكتاب رمادية باش ألوان العلم
// تجي في الخطوط برك. كل شي داخل المنطقة الآمنة.
const white1b = Style(
  bg: AppColors.white,
  cap: AppColors.black,
  capBody: AppColors.black,
  tassel: AppColors.gold,
  page: AppColors.white,
  pageLine: AppColors.neutralGray,
  edgeOuter: AppColors.textGray,
  edgeInner: AppColors.neutralGray,
  outline: AppColors.black,
  // الخطوط بعرض الكتاب (196..828).
  stripeHalf: 316,
  stripeTop: 856,
  stripeH: 30,
  stripeGap: 10,
  centerY: 581,
  scale: 0.62,
);

const white1c = Style(
  bg: AppColors.white,
  cap: AppColors.black,
  capBody: AppColors.black,
  tassel: AppColors.gold,
  page: AppColors.white,
  pageLine: AppColors.neutralGray,
  edgeOuter: AppColors.textGray,
  edgeInner: AppColors.neutralGray,
  outline: AppColors.black,
  // الخطوط أعرض برشا من الكتاب، والرسمة أصغر شوية باش يقعدو في الدائرة.
  stripeHalf: 470,
  stripeTop: 852,
  stripeH: 26,
  stripeGap: 8,
  centerY: 568,
  scale: 0.515,
);

/// نصّ قطر المنطقة الآمنة: 66dp من 108dp.
const safeRadius = s * 33 / 108;

/// أبعد نقطة من المركز (بعد التحويل)، لازم تكون داخل المنطقة الآمنة.
double maxDistance(Style st) {
  final half = st.stripeHalf;
  final pts = <Offset>[
    const Offset(512, 196), // راس القبعة
    const Offset(204, 330), const Offset(820, 330), // طرفين اللوح
    const Offset(207, 525), const Offset(817, 525), // فوق الكتاب (مع الحدّ)
    const Offset(189, 860), const Offset(835, 860), // تحت الكتاب مع الحواف
    const Offset(770, 576), // الشرّابة
    if (half != null) ...[
      Offset(512 - half, st.stripeTop + 3 * st.stripeH + 2 * st.stripeGap),
      Offset(512 + half, st.stripeTop + 3 * st.stripeH + 2 * st.stripeGap),
    ],
  ];
  var m = 0.0;
  for (final pt in pts) {
    final d = (pt - Offset(512, st.centerY)).distance * st.scale;
    if (d > m) m = d;
  }
  return m;
}

/// معاينة كيف يوريها Android: الوسط 72/108 من الصورة، بشكل [circle] ولا
/// مربّع مدوّر. [guide]: يرسم المنطقة الآمنة.
Future<ui.Image> preview(
  Style st,
  double size, {
  required bool circle,
  bool guide = false,
}) async {
  final rec = ui.PictureRecorder();
  final c = Canvas(rec);
  final rect = Rect.fromLTWH(0, 0, size, size);
  c.clipRRect(
    RRect.fromRectAndRadius(
      rect,
      Radius.circular(circle ? size / 2 : size * 0.23),
    ),
  );
  const visible = s * 72 / 108;
  c.scale(size / visible);
  c.translate(-(s - visible) / 2, -(s - visible) / 2);
  paintIcon(c, st);
  if (guide) {
    c.drawCircle(
      const Offset(s / 2, s / 2),
      safeRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = AppColors.red.withValues(alpha: 0.6),
    );
  }
  return rec.endRecording().toImage(size.round(), size.round());
}

/// 1b بخلفية شفّافة: الطبقة الأمامية متاع Android (الخلفية بيضاء في
/// الإعدادات). الخط اللي يفرّق اللوح أبيض.
Style mark1b({
  Color bg = AppColors.transparent,
  double scale = 0.62,
  double centerY = 581,
}) => Style(
  bg: bg,
  cap: AppColors.black,
  capBody: AppColors.black,
  tassel: AppColors.gold,
  page: AppColors.white,
  pageLine: AppColors.neutralGray,
  edgeOuter: AppColors.textGray,
  edgeInner: AppColors.neutralGray,
  outline: AppColors.black,
  stripeHalf: 316,
  stripeTop: 856,
  stripeH: 30,
  stripeGap: 10,
  centerY: centerY,
  scale: scale,
  separator: AppColors.white,
);

/// يرسم سطر نصّ في الوسط، و[top] فوقو. يرجّع العرض والطول.
Size drawLine(
  Canvas c,
  List<(String, Color)> parts, {
  required double top,
  required double fontSize,
  double centerX = s / 2,
  FontWeight weight = FontWeight.w700,
  TextDirection dir = TextDirection.ltr,
  bool paint = true,
}) {
  // الـ builder يبني مرّة وحدة: واحد للقياس وواحد للرسم.
  ui.Paragraph build(double width) {
    final b = ui.ParagraphBuilder(
      ui.ParagraphStyle(
        textDirection: dir,
        textAlign: TextAlign.center,
        fontFamily: 'Tajawal',
        fontSize: fontSize,
        fontWeight: weight,
        height: 1.15,
      ),
    );
    for (final (text, color) in parts) {
      b.pushStyle(ui.TextStyle(color: color));
      b.addText(text);
      b.pop();
    }
    return b.build()..layout(ui.ParagraphConstraints(width: width));
  }

  final w = build(4000).maxIntrinsicWidth;
  final para2 = build(w + 2);
  if (paint) c.drawParagraph(para2, Offset(centerX - (w + 2) / 2, top));
  return Size(w, para2.height);
}

const brandParts = [('Deutsch ', AppColors.black), ('Master', AppColors.red)];

/// بلا كلمات: الصورة وحدة لكل لغات الشرح، وتظهر قبل ما نعرفو اللغة.
const levelsParts = [('A0 – C1', AppColors.textGray)];

/// 1d: 1b أصغر، وتحتها «Deutsch Master» و«A0–C1»، الكل في المنطقة الآمنة.
const mark1dScale = 0.40;
const mark1dCenterY = 700.0;
const name1dTop = 600.0, name1dSize = 70.0;
const levels1dTop = 690.0, levels1dSize = 58.0;

void paint1d(Canvas c, {bool guide = false}) {
  paintIcon(
    c,
    mark1b(bg: AppColors.white, scale: mark1dScale, centerY: mark1dCenterY),
  );
  drawLine(c, brandParts, top: name1dTop, fontSize: name1dSize);
  drawLine(
    c,
    [('A0–C1', AppColors.textGray)],
    top: levels1dTop,
    fontSize: levels1dSize,
  );
}

/// يتثبّت اللي زوايا صندوق النصّ داخل المنطقة الآمنة.
double textMaxDistance(Size box, double top) {
  final x = box.width / 2, y1 = top - s / 2, y2 = top + box.height - s / 2;
  return [
    Offset(x, y1),
    Offset(x, y2),
  ].map((o) => o.distance).reduce((a, b) => a > b ? a : b);
}

Future<ui.Image> draw(double w, double h, void Function(Canvas) body) {
  final rec = ui.PictureRecorder();
  body(Canvas(rec));
  return rec.endRecording().toImage(w.round(), h.round());
}

/// معاينة Android لـ1d (نفس [preview] أما بالنصّ).
Future<ui.Image> preview1d(double size, {required bool circle}) =>
    draw(size, size, (c) {
      c.clipRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size, size),
          Radius.circular(circle ? size / 2 : size * 0.23),
        ),
      );
      const visible = s * 72 / 108;
      c.scale(size / visible);
      c.translate(-(s - visible) / 2, -(s - visible) / 2);
      paint1d(c);
    });

// ── الإطار الذهبي (اقتراحات A وB) ──

// درجات الذهبي المعدني (لمعة وظلّ حول #FFC928).
const goldHighlight = Color(0xFFFFF1C4);
const goldLight = Color(0xFFFFDE73);
const goldShade = Color(0xFFC99A1E);
const goldDark = Color(0xFF8E6512);
const goldEdge = Color(0xFF7A560F);
const shadowInk = Color(0xFF171717);

/// الجزء الظاهر من الطبقة في Android: 72dp من 108dp، في الوسط.
const visibleSize = s * 72 / 108;
const visibleHalf = visibleSize / 2;

/// إطار ذهبي معدني: حلقة بين [outer] و[outer] منقوص منها [t]، بلمعة
/// مايلة، حافّة فوقانية مضوّية، حافّة داخلية في الظلّ، وظلّ خفيف على
/// الأبيض باش يبان طالع شوية.
void paintGoldBorder(Canvas c, RRect outer, double t) {
  final inner = outer.deflate(t);
  final b = outer.outerRect;

  // ظلّ خفيف داخل الإطار (العمق).
  c.save();
  c.clipRRect(inner);
  c.drawRRect(
    inner.shift(const Offset(0, 3)),
    Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeWidth = t * 0.35
      ..color = shadowInk.withValues(alpha: 0.16)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, t * 0.22),
  );
  c.restore();

  // الحلقة: تدرّج مايل بانعكاسات.
  c.drawDRRect(
    outer,
    inner,
    Paint()
      ..isAntiAlias = true
      ..shader = ui.Gradient.linear(
        b.topLeft,
        b.bottomRight,
        const [
          goldLight,
          AppColors.gold,
          goldShade,
          goldLight,
          goldHighlight,
          AppColors.gold,
          goldShade,
          goldDark,
        ],
        const [0, 0.18, 0.34, 0.47, 0.52, 0.64, 0.82, 1],
      ),
  );

  // الحجم: الحافّة الخارجية مضوّية من فوق، والداخلية في الظلّ من فوق.
  final bevel = Paint()
    ..isAntiAlias = true
    ..style = PaintingStyle.stroke
    ..strokeWidth = t * 0.2;
  c.drawRRect(
    outer.deflate(t * 0.12),
    bevel
      ..shader = ui.Gradient.linear(b.topCenter, b.bottomCenter, [
        goldHighlight.withValues(alpha: 0.85),
        goldHighlight.withValues(alpha: 0),
      ]),
  );
  c.drawRRect(
    inner.inflate(t * 0.12),
    bevel
      ..shader = ui.Gradient.linear(b.topCenter, b.bottomCenter, [
        goldDark.withValues(alpha: 0.75),
        goldDark.withValues(alpha: 0.15),
      ]),
  );
  // خطّ لمعة رقيق في الوسط.
  c.drawRRect(
    outer.deflate(t * 0.42),
    Paint()
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeWidth = t * 0.07
      ..shader = ui.Gradient.linear(
        b.topLeft,
        b.bottomRight,
        [
          goldHighlight.withValues(alpha: 0.9),
          goldHighlight.withValues(alpha: 0.1),
          goldHighlight.withValues(alpha: 0.8),
          goldHighlight.withValues(alpha: 0.05),
        ],
        const [0, 0.35, 0.52, 1],
      ),
  );
  // حواف رقيقة باش الإطار يبان واضح حتى في الصغير.
  final edge = Paint()
    ..isAntiAlias = true
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5
    ..color = goldEdge.withValues(alpha: 0.8);
  c.drawRRect(outer.deflate(1.25), edge);
  c.drawRRect(inner.inflate(1.25), edge);
}

RRect centered(double half, double radius) => RRect.fromRectAndRadius(
  Rect.fromCenter(
    center: const Offset(s / 2, s / 2),
    width: half * 2,
    height: half * 2,
  ),
  Radius.circular(radius),
);

/// A: الإطار على حافّة الجزء الظاهر، والشعار كيف 1b بالضبط.
const goldAThickness = 44.0;
final goldAOuter = centered(visibleHalf, visibleSize * 0.23);
const goldAScale = 0.62;

/// B: الإطار كامل داخل المنطقة الآمنة (يقعد كامل في كل شكل)، والشعار
/// أصغر شوية باش يدخل داخلو، بنفس النِّسب.
const goldBThickness = 34.0;
const goldBHalf = 255.0, goldBRadius = 120.0;
final goldBOuter = centered(goldBHalf, goldBRadius);
const goldBScale = 0.51;

/// أبعد نقطة في الرسمة على المحورين (بعد التحويل): نصّ العرض ونصّ الطول.
Offset logoHalfExtent(double scale) => Offset(316 * scale, (966 - 581) * scale);

/// B2: الإطار على حدود الجزء الظاهر (72dp)، بزوايا مدوّرة برشا باش يقعد
/// كامل حتى في الدائرة: أبعد نقطة فيه على [goldB2Reach] من الوسط (الدائرة
/// الظاهرة نصّ قطرها 341). الشعار أكبر، ومحطوط بالحساب ([fitLogo]).
const goldB2Reach = 335.0;
const goldB2Flat = 70.0; // الجزء المستقيم من كل جنب، من الوسط.
const goldB2Radius = goldB2Reach - goldB2Flat * math.sqrt2;
const goldB2Half = goldB2Flat + goldB2Radius;
const goldB2Thickness = 40.0;
final goldB2Outer = centered(goldB2Half, goldB2Radius);

/// أقلّ فراغ بين الشعار والإطار من الداخل.
const goldB2Gap = 16.0;

/// نقاط حدود الشعار 1b (بإحداثيات الرسم): القبعة، الشرّابة، الكتاب بحوافو،
/// وأطراف خطوط العلم.
const logoOutline = <Offset>[
  Offset(512, 196), // راس القبعة
  Offset(204, 330), Offset(820, 330), // طرفين اللوح
  Offset(770, 576), Offset(714, 576), // الشرّابة
  Offset(207, 525), Offset(817, 525), // فوق الكتاب (مع الحدّ)
  Offset(196, 816), Offset(828, 816), // تحت الكتاب مع الحواف
  Offset(512, 836), // وسط الكتاب من تحت
  Offset(196, 856), Offset(828, 856), // أطراف الخطوط
  Offset(196, 966), Offset(828, 966),
  Offset(512, 966),
];

/// النقطة [p] (من الوسط) داخل مربّع مدوّر نصّو [half] وزاويتو [radius]،
/// بفراغ [gap].
bool insideRRect(Offset p, double half, double radius, double gap) {
  final x = p.dx.abs(), y = p.dy.abs();
  if (x > half - gap || y > half - gap) return false;
  final flat = half - radius;
  if (x <= flat || y <= flat) return true;
  return (Offset(x, y) - Offset(flat, flat)).distance <= radius - gap;
}

/// أكبر حجم للشعار (والمركز متاعو) اللي يدخل كامل داخل الإطار.
({double scale, double centerY}) fitLogo({
  required double half,
  required double radius,
  required double gap,
}) {
  var best = (scale: 0.0, centerY: 581.0);
  for (var cy = 520.0; cy <= 660; cy += 1) {
    for (var k = 0.40; k <= 0.90; k += 0.002) {
      final fits = logoOutline.every(
        (p) => insideRRect(
          Offset((p.dx - 512) * k, (p.dy - cy) * k),
          half,
          radius,
          gap,
        ),
      );
      if (!fits) break;
      final better =
          k > best.scale + 1e-9 ||
          ((k - best.scale).abs() < 1e-9 &&
              (cy - 581).abs() < (best.centerY - 581).abs());
      if (better) best = (scale: k, centerY: cy);
    }
  }
  return best;
}

final goldB2Fit = fitLogo(
  half: goldB2Half - goldB2Thickness,
  radius: goldB2Radius - goldB2Thickness,
  gap: goldB2Gap,
);

/// B2 بالخلفية [bg].
void paintGoldB2(Canvas c, {Color bg = AppColors.white}) {
  paintIcon(
    c,
    mark1b(bg: bg, scale: goldB2Fit.scale, centerY: goldB2Fit.centerY),
  );
  paintGoldBorder(c, goldB2Outer, goldB2Thickness);
}

/// الشعار 1b بالخلفية [bg] والإطار (A ولا B).
void paintGold(Canvas c, {required bool inner, Color bg = AppColors.white}) {
  paintIcon(c, mark1b(bg: bg, scale: inner ? goldBScale : goldAScale));
  paintGoldBorder(
    c,
    inner ? goldBOuter : goldAOuter,
    inner ? goldBThickness : goldAThickness,
  );
}

enum IconShape { circle, rounded, squircle }

/// شكل الماسك متاع الـ launcher في مربّع [size].
Path shapePath(IconShape shape, double size) {
  final rect = Rect.fromLTWH(0, 0, size, size);
  switch (shape) {
    case IconShape.circle:
      return Path()..addOval(rect);
    case IconShape.rounded:
      return Path()
        ..addRRect(RRect.fromRectAndRadius(rect, Radius.circular(size * 0.23)));
    case IconShape.squircle:
      // superellipse |x|^5 + |y|^5 = 1.
      final p = Path();
      const n = 5.0, steps = 240;
      final r = size / 2;
      for (var i = 0; i <= steps; i++) {
        final a = i / steps * 2 * math.pi;
        final cx = math.cos(a), sy = math.sin(a);
        final x = r + r * cx.sign * math.pow(cx.abs(), 2 / n);
        final y = r + r * sy.sign * math.pow(sy.abs(), 2 / n);
        i == 0 ? p.moveTo(x, y) : p.lineTo(x, y);
      }
      return p..close();
  }
}

/// معاينة Android: الجزء الظاهر (72dp) في الشكل [shape].
Future<ui.Image> previewShape(
  void Function(Canvas) painter,
  double size,
  IconShape shape, {
  bool guide = false,
}) => draw(size, size, (c) {
  c.clipPath(shapePath(shape, size));
  c.scale(size / visibleSize);
  c.translate(-(s - visibleSize) / 2, -(s - visibleSize) / 2);
  painter(c);
  if (guide) {
    c.drawCircle(
      const Offset(s / 2, s / 2),
      safeRadius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = AppColors.red.withValues(alpha: 0.6),
    );
  }
});

void main() {
  testWidgets('brand assets', (tester) async {
    await tester.runAsync(() async {
      for (final f in ['Regular', 'Bold']) {
        final bytes = File('assets/fonts/Tajawal-$f.ttf').readAsBytesSync();
        await (FontLoader(
          'Tajawal',
        )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
      }

      // ── الأيقونة المختارة: 1b بالإطار الذهبي B ──
      expect(maxDistance(mark1b()), lessThanOrEqualTo(safeRadius));
      // الطبقة الأمامية لـ Android: الشعار والإطار على شفّاف، الكل في
      // المنطقة الآمنة (الخلفية بيضاء في الإعدادات).
      await save(
        await draw(
          s,
          s,
          (c) => paintGold(c, inner: true, bg: AppColors.transparent),
        ),
        'assets/icon/icon_foreground.png',
      );
      // iOS وAndroid القديم وGoogle Play: الجزء الظاهر كيف يبان في الهاتف
      // (مربّع أبيض، المنصّة تدوّر الزوايا).
      void visibleB(Canvas c, double size) {
        c.scale(size / visibleSize);
        c.translate(-(s - visibleSize) / 2, -(s - visibleSize) / 2);
        paintGold(c, inner: true);
      }

      await save(
        await draw(s, s, (c) => visibleB(c, s)),
        'assets/icon/icon.png',
      );
      Directory('docs/play_store').createSync(recursive: true);
      await save(
        await draw(512, 512, (c) => visibleB(c, 512)),
        'docs/play_store/icon_512.png',
      );
      // Google Play feature graphic: 1024×500، الأيقونة على اليسار، والاسم
      // والجملة على اليمين، وخطوط العلم تحت.
      await save(
        await draw(1024, 500, (c) {
          c.drawRect(
            const Rect.fromLTWH(0, 0, 1024, 500),
            Paint()..color = AppColors.white,
          );
          // خطوط العلم على عرض الصورة، في الأسفل.
          const flag = [AppColors.black, AppColors.red, AppColors.gold];
          for (var i = 0; i < 3; i++) {
            c.drawRect(
              Rect.fromLTWH(0, 458.0 + i * 14, 1024, 14),
              Paint()..color = flag[i],
            );
          }
          // الأيقونة (كيف تبان على الهاتف) بظلّ خفيف.
          const box = Rect.fromLTWH(84, 78, 300, 300);
          final rr = RRect.fromRectAndRadius(box, const Radius.circular(69));
          c.drawRRect(
            rr.shift(const Offset(0, 10)),
            Paint()
              ..color = shadowInk.withValues(alpha: 0.18)
              ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
          );
          c.save();
          c.clipRRect(rr);
          c.translate(box.left, box.top);
          visibleB(c, box.width);
          c.restore();
          // الاسم والجملة، في وسط الجزء اليمين.
          const cx = 712.0;
          drawLine(c, brandParts, top: 130, fontSize: 84, centerX: cx);
          drawLine(
            c,
            [('تعلّم الألمانية بالعربية', AppColors.black)],
            top: 250,
            fontSize: 46,
            centerX: cx,
            dir: TextDirection.rtl,
          );
          drawLine(
            c,
            [('من A0 إلى C1', AppColors.textGray)],
            top: 322,
            fontSize: 40,
            centerX: cx,
            weight: FontWeight.w500,
            dir: TextDirection.rtl,
          );
        }),
        'docs/play_store/feature_graphic.png',
      );
      await save(
        await render(mark1b(bg: AppColors.white)),
        'docs/design/icons/icon_1b.png',
      );

      // ── شاشة البداية ──
      // Android 12+ والصورة في دائرة (2/3 من 1152): الشعار برك.
      await save(
        await draw(1152, 1152, (c) {
          c.scale(1152 / s);
          paintIcon(c, mark1b(scale: 0.67));
        }),
        'assets/splash/splash_android12.png',
      );
      // iOS وAndroid القديم: الشعار كبير، وتحتو الاسم والمستويات.
      await save(
        await draw(1000, 1240, (c) {
          c.save();
          c.translate(-12, -40);
          paintIcon(c, mark1b(scale: 0.86, centerY: 560));
          c.restore();
          drawLine(c, brandParts, top: 900, fontSize: 118, centerX: 500);
          drawLine(
            c,
            levelsParts,
            top: 1070,
            fontSize: 72,
            centerX: 500,
            weight: FontWeight.w500,
          );
        }),
        'assets/splash/splash.png',
      );
      // Android 12+: الاسم والمستويات تحت الشاشة (branding، 200×80dp).
      await save(
        await draw(800, 320, (c) {
          drawLine(c, brandParts, top: 30, fontSize: 104, centerX: 400);
          drawLine(
            c,
            levelsParts,
            top: 180,
            fontSize: 76,
            centerX: 400,
            weight: FontWeight.w500,
          );
        }),
        'assets/splash/branding.png',
      );

      // ── اقتراح 1d ──
      final probe = ui.PictureRecorder();
      final pc = Canvas(probe);
      final nameBox = drawLine(
        pc,
        brandParts,
        top: name1dTop,
        fontSize: name1dSize,
        paint: false,
      );
      final levelsBox = drawLine(
        pc,
        [('A0–C1', AppColors.textGray)],
        top: levels1dTop,
        fontSize: levels1dSize,
        paint: false,
      );
      probe.endRecording();
      final d1 = maxDistance(
        mark1b(scale: mark1dScale, centerY: mark1dCenterY),
      );
      final d2 = textMaxDistance(nameBox, name1dTop);
      final d3 = textMaxDistance(levelsBox, levels1dTop);
      // ignore: avoid_print
      print(
        '1d: mark ${d1.round()}, name ${d2.round()}, levels ${d3.round()}'
        ' / safe ${safeRadius.round()}',
      );
      for (final d in [d1, d2, d3]) {
        expect(d, lessThanOrEqualTo(safeRadius));
      }
      await save(await draw(s, s, paint1d), 'docs/design/icons/icon_1d.png');

      // ── اقتراحات الإطار الذهبي A وB ──
      // A: الإطار على حافّة الجزء الظاهر، والشعار ما يمسّوش.
      final aHalf = logoHalfExtent(goldAScale);
      expect(aHalf.dy, lessThan(visibleHalf - goldAThickness - 30));
      // B: زوايا الإطار داخل المنطقة الآمنة.
      final bCorner = (goldBHalf - goldBRadius) * math.sqrt2 + goldBRadius;
      expect(bCorner, lessThanOrEqualTo(safeRadius));
      // والشعار داخل الإطار بفراغ.
      final bHalf = logoHalfExtent(goldBScale);
      expect(bHalf.dy, lessThan(goldBHalf - goldBThickness - 20));
      // ignore: avoid_print
      print(
        'gold A: logo ${aHalf.dy.round()} / inner '
        '${(visibleHalf - goldAThickness).round()}; '
        'gold B: corner ${bCorner.round()} / safe ${safeRadius.round()}, '
        'logo ${bHalf.dy.round()} / inner ${(goldBHalf - goldBThickness).round()}',
      );
      // B2: الإطار كامل داخل الدائرة الظاهرة، والشعار داخلو بفراغ.
      final b2Reach = (goldB2Half - goldB2Radius) * math.sqrt2 + goldB2Radius;
      expect(b2Reach, lessThanOrEqualTo(visibleHalf - 5));
      expect(goldB2Fit.scale, greaterThan(goldBScale));
      for (final p in logoOutline) {
        expect(
          insideRRect(
            Offset(
              (p.dx - 512) * goldB2Fit.scale,
              (p.dy - goldB2Fit.centerY) * goldB2Fit.scale,
            ),
            goldB2Half - goldB2Thickness,
            goldB2Radius - goldB2Thickness,
            goldB2Gap - 0.01,
          ),
          isTrue,
        );
      }
      // ignore: avoid_print
      print(
        'gold B2: ring ${b2Reach.round()} / visible ${visibleHalf.round()}, '
        'half ${goldB2Half.round()}, radius ${goldB2Radius.round()}; '
        'logo scale ${goldB2Fit.scale.toStringAsFixed(3)} '
        '(B ${goldBScale.toStringAsFixed(2)}, 1b 0.62), '
        'centerY ${goldB2Fit.centerY.round()}',
      );
      await save(
        await draw(s, s, (c) {
          c.scale(s / visibleSize);
          c.translate(-(s - visibleSize) / 2, -(s - visibleSize) / 2);
          paintGoldB2(c);
        }),
        'docs/design/icons/icon_gold_b2.png',
      );

      // الصورة كيف تبان (الجزء الظاهر، مربّع).
      for (final (inner, name) in [(false, 'a'), (true, 'b')]) {
        await save(
          await draw(s, s, (c) {
            c.scale(s / visibleSize);
            c.translate(-(s - visibleSize) / 2, -(s - visibleSize) / 2);
            paintGold(c, inner: inner);
          }),
          'docs/design/icons/icon_gold_$name.png',
        );
      }

      // ── المقارنة: سطر لكل نسخة (1، 1b، 1c، 1d) ──
      // المنطقة الآمنة، دائرة، مربّع مدوّر، وصغار (96 و64 و48) على الغامق.
      // ومن بعد A وB وB2: دائرة، مربّع مدوّر، squircle، كبار وفي 48.
      const w = 1240.0, rowH = 300.0, h = rowH * 7;
      final rows = <List<ui.Image>>[];
      for (final st in [white1, white1b, white1c]) {
        rows.add([
          await preview(st, 220, circle: true, guide: true),
          await preview(st, 220, circle: true),
          await preview(st, 220, circle: false),
          await preview(st, 96, circle: true),
          await preview(st, 64, circle: false),
          await preview(st, 48, circle: true),
        ]);
      }
      final d1dGuide = await draw(220, 220, (c) {
        c.clipRRect(
          RRect.fromRectAndRadius(
            const Rect.fromLTWH(0, 0, 220, 220),
            const Radius.circular(110),
          ),
        );
        const visible = s * 72 / 108;
        c.scale(220 / visible);
        c.translate(-(s - visible) / 2, -(s - visible) / 2);
        paint1d(c);
        c.drawCircle(
          const Offset(s / 2, s / 2),
          safeRadius,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 4
            ..color = AppColors.red.withValues(alpha: 0.6),
        );
      });
      rows.add([
        d1dGuide,
        await preview1d(220, circle: true),
        await preview1d(220, circle: false),
        await preview1d(96, circle: true),
        await preview1d(64, circle: false),
        await preview1d(48, circle: true),
      ]);
      final goldRows = <List<ui.Image>>[];
      final goldPainters = <void Function(Canvas)>[
        (c) => paintGold(c, inner: false),
        (c) => paintGold(c, inner: true),
        paintGoldB2,
      ];
      for (final painter in goldPainters) {
        goldRows.add([
          for (final shape in IconShape.values)
            await previewShape(painter, 180, shape, guide: false),
          for (final shape in IconShape.values)
            await previewShape(painter, 48, shape),
        ]);
      }
      final sheet = await draw(w, h, (c) {
        c.drawRect(
          const Rect.fromLTWH(0, 0, w / 2, h),
          Paint()..color = AppColors.lightGray,
        );
        c.drawRect(
          const Rect.fromLTWH(w / 2, 0, w / 2, h),
          Paint()..color = const Color(0xFF3A3A3A),
        );
        const xs = [30.0, 300.0, 650.0, 900.0, 1030.0, 1130.0];
        for (var r = 0; r < rows.length; r++) {
          for (var i = 0; i < 6; i++) {
            final img = rows[r][i];
            final y = r * rowH + 40 + (220 - img.height) / 2;
            c.drawImage(img, Offset(xs[i], y), Paint());
          }
        }
        const gx = [25.0, 220.0, 415.0, 700.0, 790.0, 880.0];
        for (var r = 0; r < goldRows.length; r++) {
          final top = (rows.length + r) * rowH + 40;
          for (var i = 0; i < 6; i++) {
            final img = goldRows[r][i];
            c.drawImage(
              img,
              Offset(gx[i], top + (220 - img.height) / 2),
              Paint(),
            );
          }
          drawLine(
            c,
            [
              (const ['A', 'B', 'B2'][r], AppColors.white),
            ],
            top: top + 70,
            fontSize: 72,
            centerX: 1110,
          );
        }
      });
      await save(sheet, 'docs/design/icons/compare.png');
    });
  });
}
