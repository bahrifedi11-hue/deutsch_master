// يرسم أيقونة التطبيق وصور شاشة البداية واقتراحات الأيقونة بالكود.
//
//   flutter test tool/brand_assets_test.dart
//   dart run flutter_launcher_icons
//   dart run flutter_native_splash:create
//
// يكتب: assets/icon/ (الأيقونة المختارة 1b)، assets/splash/، و
// docs/design/icons/ (الاقتراحات وcompare.png).
import 'dart:io';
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
const levelsParts = [('من A0 إلى C1', AppColors.textGray)];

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

void main() {
  testWidgets('brand assets', (tester) async {
    await tester.runAsync(() async {
      for (final f in ['Regular', 'Bold']) {
        final bytes = File('assets/fonts/Tajawal-$f.ttf').readAsBytesSync();
        await (FontLoader(
          'Tajawal',
        )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
      }

      // ── الأيقونة المختارة 1b ──
      expect(maxDistance(mark1b()), lessThanOrEqualTo(safeRadius));
      // الطبقة الأمامية لـ Android (الكل في المنطقة الآمنة).
      await save(await render(mark1b()), 'assets/icon/icon_foreground.png');
      // iOS وAndroid القديم: الصورة الكاملة (مربّع بزوايا مدوّرة)، فالرسمة
      // أكبر.
      await save(
        await render(mark1b(bg: AppColors.white, scale: 0.80)),
        'assets/icon/icon.png',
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
            dir: TextDirection.rtl,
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
            dir: TextDirection.rtl,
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

      // ── المقارنة: سطر لكل نسخة (1، 1b، 1c، 1d) ──
      // المنطقة الآمنة، دائرة، مربّع مدوّر، وصغار (96 و64 و48) على الغامق.
      const w = 1240.0, rowH = 300.0, h = rowH * 4;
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
      });
      await save(sheet, 'docs/design/icons/compare.png');
    });
  });
}
