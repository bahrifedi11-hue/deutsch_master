import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// الزوايا المدوّرة.
abstract final class AppRadius {
  static const card = 20.0;
  static const button = 16.0;
  static const tile = 12.0;
  static const pill = 999.0;

  static final cardAll = BorderRadius.circular(card);
  static final buttonAll = BorderRadius.circular(button);
  static final tileAll = BorderRadius.circular(tile);
}

/// المسافات.
abstract final class AppSpacing {
  static const pageHorizontal = 20.0;
  static const page = EdgeInsets.fromLTRB(20, 8, 20, 24);
  static const card = EdgeInsets.all(16);
  static const gap = 12.0;
  static const section = 28.0;
}

/// الظلال الخفيفة.
abstract final class AppShadows {
  static const card = [
    BoxShadow(color: AppColors.shadow, blurRadius: 16, offset: Offset(0, 4)),
  ];
  static const raised = [
    BoxShadow(
      color: AppColors.shadowStrong,
      blurRadius: 20,
      offset: Offset(0, 6),
    ),
  ];
}

/// زخارف البطاقات المشتركة.
abstract final class AppDecorations {
  /// بطاقة بيضاء بظلّ خفيف.
  static final card = BoxDecoration(
    color: AppColors.surface,
    borderRadius: AppRadius.cardAll,
    border: Border.all(color: AppColors.divider),
    boxShadow: AppShadows.card,
  );

  /// بطاقة سوداء مميّزة.
  static final dark = BoxDecoration(
    color: AppColors.darkCard,
    borderRadius: AppRadius.cardAll,
    boxShadow: AppShadows.raised,
  );

  /// بطاقة مقفولة: رمادي من غير ظلّ.
  static final locked = BoxDecoration(
    color: AppColors.lockedSurface,
    borderRadius: AppRadius.cardAll,
    border: Border.all(color: AppColors.divider),
  );
}
