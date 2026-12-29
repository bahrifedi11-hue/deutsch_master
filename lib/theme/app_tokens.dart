import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// الزوايا المدوّرة.
abstract final class AppRadius {
  /// رأس الشاشة والبطاقات الكبار.
  static const hero = 28.0;
  static const card = 22.0;
  static const button = 16.0;
  static const tile = 14.0;
  static const pill = 999.0;

  static final cardAll = BorderRadius.circular(card);
  static final buttonAll = BorderRadius.circular(button);
  static final tileAll = BorderRadius.circular(tile);
}

/// المسافات (سلّم 4: 4، 8، 12، 16، 20، 28).
abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const gap = 12.0;
  static const md = 16.0;
  static const pageHorizontal = 20.0;
  static const section = 28.0;
  static const page = EdgeInsets.fromLTRB(20, 8, 20, 24);
  static const card = EdgeInsets.all(18);
}

/// أحجام الخط (Tajawal).
abstract final class AppFontSize {
  static const display = 30.0;
  static const headline = 26.0;
  static const headlineSmall = 22.0;
  static const title = 20.0;
  static const subtitle = 16.0;
  static const button = 16.0;
  static const nav = 12.5;
}

/// الحركة: قصيرة، وتتنحّى كي الطالب ينقّص الحركة من إعدادات الهاتف.
abstract final class AppMotion {
  static const fast = Duration(milliseconds: 160);
  static const normal = Duration(milliseconds: 260);
  static const slow = Duration(milliseconds: 600);
  static const curve = Curves.easeOutCubic;

  static Duration of(BuildContext context, Duration duration) =>
      MediaQuery.disableAnimationsOf(context) ? Duration.zero : duration;
}

/// الظلال الخفيفة.
abstract final class AppShadows {
  static const card = [
    BoxShadow(color: AppColors.shadow, blurRadius: 18, offset: Offset(0, 6)),
  ];
  static const raised = [
    BoxShadow(
      color: AppColors.shadowStrong,
      blurRadius: 22,
      offset: Offset(0, 8),
    ),
  ];
}
