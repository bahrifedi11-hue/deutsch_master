// يولّد أيقونة التطبيق وصور شاشة البداية واللوغو متاع الشاشات من اللوغو
// الرسمي `assets/Branding/Deutsch_Master_Logo_No_Text_1024x1024.png`.
//
//   flutter test tool/brand_assets_test.dart
//   dart run flutter_launcher_icons
//   dart run flutter_native_splash:create
//
// «الشعار» = القبعة والكتاب والبوّابة وفقاعة العلم، بلا بنايات الخلفية ولا
// الموجة ولا الإطار، على شفّاف (يتحطّ على الأسود برك).
//
// يكتب: assets/brand/ (logo.png بزوايا شفّافة، mark.png)، assets/icon/،
// assets/splash/، وdocs/play_store/ (أيقونة 512 وfeature graphic)، ومعاينة
// الأيقونة في docs/design/icons/preview_black.png.
import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:deutsch_master/theme/app_colors.dart';
import 'package:deutsch_master/widgets/brand.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _source = 'assets/Branding/Deutsch_Master_Logo_No_Text_1024x1024.png';
const _n = 1024;
const double s = 1024;

/// نصّ قطر المنطقة الآمنة متاع Android: 66dp من 108dp.
const _safeRadius = s * 33 / 108;

/// الجزء اللي يبان من الطبقة على الهاتف: 72dp من 108dp.
const _visible = s * 72 / 108;

/// حدود الشعار في اللوغو: الكتاب والقبعة والفقاعة. الباقي برّا يتنحّى.
final _region = Path()
  ..addPolygon(const [
    Offset(505, 130),
    Offset(750, 232),
    Offset(745, 262),
    Offset(790, 268),
    Offset(850, 282),
    Offset(889, 320),
    Offset(889, 400),
    Offset(840, 446),
    Offset(797, 450),
    Offset(862, 712),
    Offset(852, 742),
    Offset(640, 736),
    Offset(512, 760),
    Offset(380, 736),
    Offset(172, 742),
    Offset(160, 712),
    Offset(238, 395),
    Offset(352, 370),
    Offset(352, 300),
    Offset(256, 246),
  ], true);

Future<ui.Image> _decode(String path) async {
  final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
  return (await codec.getNextFrame()).image;
}

Future<ui.Image> _fromPixels(Uint8List rgba) async {
  final buffer = await ui.ImmutableBuffer.fromUint8List(rgba);
  final codec = await ui.ImageDescriptor.raw(
    buffer,
    width: _n,
    height: _n,
    pixelFormat: ui.PixelFormat.rgba8888,
  ).instantiateCodec();
  return (await codec.getNextFrame()).image;
}

/// يقصّ الشعار: برّا [_region] شفّاف، والبنايات الرمادية اللي لاصقة في
/// الكتاب تتنحّى (الكتاب في الجنبين أصفر)، والأسود المتّصل بالخلفية كذلك.
Uint8List _markPixels(Uint8List source) {
  final px = Uint8List.fromList(source);
  void clear(int i) => px.fillRange(i * 4, i * 4 + 4, 0);
  int light(int i) =>
      math.max(px[i * 4], math.max(px[i * 4 + 1], px[i * 4 + 2]));

  for (var y = 0; y < _n; y++) {
    for (var x = 0; x < _n; x++) {
      final i = y * _n + x;
      final edge = x < 222 || (x > 800 && y > 452);
      final yellow = px[i * 4] - px[i * 4 + 2] > 24;
      if (!_region.contains(Offset(x + 0.5, y + 0.5)) || (edge && !yellow)) {
        clear(i);
      }
    }
  }
  // الخلفية السوداء من الحواف لداخل، حتى توصل لحدود ملوّنة ولا بيضاء.
  _flood(px, (i) => light(i) < 30);
  return px;
}

/// اللوغو بلا الزوايا البيضاء برّا الإطار الأصفر (الأصفر بلا أزرق).
Uint8List _withoutCorners(Uint8List source) {
  final px = Uint8List.fromList(source);
  _flood(px, (i) => px[i * 4 + 2] > 60);
  return px;
}

/// يفرّغ البكسلات المتّصلة بزاوية الصورة ما دام [outside].
void _flood(Uint8List px, bool Function(int i) outside) {
  final seen = Uint8List(_n * _n);
  final stack = <int>[0];
  seen[0] = 1;
  while (stack.isNotEmpty) {
    final i = stack.removeLast();
    final x = i % _n, y = i ~/ _n;
    px.fillRange(i * 4, i * 4 + 4, 0);
    for (final (dx, dy) in const [(1, 0), (-1, 0), (0, 1), (0, -1)]) {
      final nx = x + dx, ny = y + dy;
      if (nx < 0 || ny < 0 || nx >= _n || ny >= _n) continue;
      final j = ny * _n + nx;
      if (seen[j] == 0 && outside(j)) {
        seen[j] = 1;
        stack.add(j);
      }
    }
  }
}

/// أصغر دائرة تقريبية حول الشعار: المركز ونصّ القطر.
({Offset center, double radius, Rect bounds}) _circle(Uint8List px) {
  final edge = <Offset>[];
  var l = s, t = s, r = 0.0, b = 0.0;
  for (var y = 0; y < _n; y++) {
    int? first, last;
    for (var x = 0; x < _n; x++) {
      if (px[(y * _n + x) * 4 + 3] == 0) continue;
      first ??= x;
      last = x;
    }
    if (first == null) continue;
    edge
      ..add(Offset(first.toDouble(), y.toDouble()))
      ..add(Offset(last! + 1, y.toDouble()));
    l = math.min(l, first.toDouble());
    r = math.max(r, last + 1);
    t = math.min(t, y.toDouble());
    b = math.max(b, y + 1);
  }
  var c = Offset((l + r) / 2, (t + b) / 2);
  Offset far() => edge.reduce(
    (a, p) => (p - c).distanceSquared > (a - c).distanceSquared ? p : a,
  );
  for (var i = 1; i <= 400; i++) {
    c += (far() - c) / (i + 1);
  }
  return (
    center: c,
    radius: (far() - c).distance,
    bounds: Rect.fromLTRB(l, t, r, b),
  );
}

Future<ui.Image> draw(double w, double h, void Function(Canvas) body) {
  final rec = ui.PictureRecorder();
  body(Canvas(rec));
  return rec.endRecording().toImage(w.round(), h.round());
}

Future<void> save(ui.Image img, String path) async {
  final bytes = await img.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsBytesSync(bytes!.buffer.asUint8List());
}

final _smooth = Paint()
  ..isAntiAlias = true
  ..filterQuality = FilterQuality.high;

void _text(
  Canvas c,
  List<(String, Color)> parts, {
  required double top,
  required double size,
  required double centerX,
  TextDirection dir = TextDirection.ltr,
}) {
  final text = TextPainter(
    text: TextSpan(
      children: [
        for (final (t, color) in parts)
          TextSpan(
            text: t,
            style: TextStyle(color: color),
          ),
      ],
      style: TextStyle(
        fontFamily: 'Tajawal',
        fontSize: size,
        fontWeight: FontWeight.w700,
        height: 1.15,
      ),
    ),
    textDirection: dir,
  )..layout();
  text.paint(c, Offset(centerX - text.width / 2, top));
}

void main() {
  testWidgets('brand assets', (tester) async {
    await tester.runAsync(() async {
      for (final f in ['Regular', 'Bold']) {
        final bytes = File('assets/fonts/Tajawal-$f.ttf').readAsBytesSync();
        await (FontLoader(
          'Tajawal',
        )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
      }
      final source = await _decode(_source);
      expect((source.width, source.height), (_n, _n));
      final raw = (await source.toByteData())!.buffer.asUint8List();
      final markPx = _markPixels(raw);
      final mark = await _fromPixels(markPx);
      final framed = await _fromPixels(_withoutCorners(raw));
      final (:center, :radius, :bounds) = _circle(markPx);
      // BrandAssets.markInLogo لازم تكون هي بالضبط.
      final inLogo = Rect.fromLTRB(
        bounds.left / s,
        bounds.top / s,
        bounds.right / s,
        bounds.bottom / s,
      );
      expect(
        (inLogo.topLeft - BrandAssets.markInLogo.topLeft).distance +
            (inLogo.bottomRight - BrandAssets.markInLogo.bottomRight).distance,
        lessThan(0.002),
        reason: '${[inLogo.left, inLogo.top, inLogo.right, inLogo.bottom]}',
      );

      // ── لوغو الشاشات ──
      // اللوغو كامل، والزوايا البيضاء برّا الإطار شفّافة.
      await save(
        await draw(720, 720, (c) {
          c.scale(720 / s);
          c.drawImage(framed, Offset.zero, _smooth);
        }),
        'assets/brand/logo.png',
      );
      const markWidth = 480.0;
      final markHeight = markWidth * bounds.height / bounds.width;
      await save(
        await draw(markWidth, markHeight, (c) {
          c.drawImageRect(
            mark,
            bounds,
            Rect.fromLTWH(0, 0, markWidth, markHeight),
            _smooth,
          );
        }),
        'assets/brand/mark.png',
      );

      // ── أيقونة التطبيق ──
      // الشعار كامل داخل الدائرة الآمنة: ما يتقصّ في حتى شكل.
      void layer(Canvas c) {
        c.save();
        c.translate(s / 2, s / 2);
        c.scale(_safeRadius / radius);
        c.translate(-center.dx, -center.dy);
        c.drawImage(mark, Offset.zero, _smooth);
        c.restore();
      }

      // الجزء اللي يبان على الهاتف، على الأسود.
      void visible(Canvas c, double size) {
        c.save();
        c.scale(size / _visible);
        c.translate(-(s - _visible) / 2, -(s - _visible) / 2);
        c.drawColor(AppColors.black, BlendMode.src);
        layer(c);
        c.restore();
      }

      await save(await draw(s, s, layer), 'assets/icon/icon_foreground.png');
      await save(
        await draw(s, s, (c) => visible(c, s)),
        'assets/icon/icon.png',
      );
      await save(
        await draw(512, 512, (c) => visible(c, 512)),
        'docs/play_store/icon_512.png',
      );
      // معاينة: دائرة، مربّع مدوّر، وحجم صغير.
      await save(
        await draw(900, 340, (c) {
          c.drawColor(AppColors.neutralGray, BlendMode.src);
          for (final (x, size, r) in [
            (30.0, 280.0, 140.0),
            (340.0, 280.0, 64.0),
            (660.0, 96.0, 48.0),
            (780.0, 96.0, 22.0),
          ]) {
            c.save();
            c.translate(x, 30);
            c.clipRRect(
              RRect.fromRectAndRadius(
                Rect.fromLTWH(0, 0, size, size),
                Radius.circular(r),
              ),
            );
            visible(c, size);
            c.restore();
          }
        }),
        'docs/design/icons/preview_black.png',
      );

      // ── شاشة البداية متاع النظام: الشعار على الأسود، بنفس حجمو
      // وبلاصتو في أوّل لقطة من `SplashScreen` (اللوغو بعرض 220dp) ──
      void centered(Canvas c, double canvas, double logo) {
        c.translate((canvas - logo) / 2, (canvas - logo) / 2);
        c.scale(logo / s);
        c.drawImage(mark, Offset.zero, _smooth);
      }

      // Android 12+: الأيقونة 288dp والدائرة الظاهرة 192dp.
      final farthest = (center - const Offset(s / 2, s / 2)).distance + radius;
      expect(farthest * 220 / s, lessThanOrEqualTo(96));
      await save(
        await draw(1152, 1152, (c) => centered(c, 1152, 880)),
        'assets/splash/splash_android12.png',
      );
      await save(
        await draw(880, 880, (c) => centered(c, 880, 880)),
        'assets/splash/splash.png',
      );

      // ── Google Play feature graphic: 1024×500 ──
      final logo = await _decode('assets/brand/logo.png');
      await save(
        await draw(1024, 500, (c) {
          c.drawColor(AppColors.black, BlendMode.src);
          const flag = [AppColors.blackRaised, AppColors.red, AppColors.gold];
          for (var i = 0; i < 3; i++) {
            c.drawRect(
              Rect.fromLTWH(0, 458.0 + i * 14, 1024, 14),
              Paint()..color = flag[i],
            );
          }
          c.drawImageRect(
            logo,
            const Rect.fromLTWH(0, 0, 720, 720),
            const Rect.fromLTWH(70, 60, 340, 340),
            _smooth,
          );
          const cx = 712.0;
          _text(
            c,
            [('Deutsch ', AppColors.white), ('Master', AppColors.gold)],
            top: 120,
            size: 80,
            centerX: cx,
          );
          _text(
            c,
            [('تعلّم الألمانية بالعربية', AppColors.white)],
            top: 235,
            size: 46,
            centerX: cx,
            dir: TextDirection.rtl,
          );
          _text(
            c,
            [('من A0 إلى C1', AppColors.onDarkMuted)],
            top: 308,
            size: 40,
            centerX: cx,
            dir: TextDirection.rtl,
          );
        }),
        'docs/play_store/feature_graphic.png',
      );
    });
  });
}
