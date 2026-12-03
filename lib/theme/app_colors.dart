import 'package:material_ui/material_ui.dart';

/// لوحة ألوان هادئة: أخضر مائل للرمادي مع خلفية رملية فاتحة.
abstract final class AppColors {
  static const primary = Color(0xFF4F7C77); // أخضر بحري هادئ
  static const primarySoft = Color(0xFFDCE8E5);
  static const secondary = Color(0xFFC9A77C); // رملي دافئ
  static const secondarySoft = Color(0xFFF3EADF);
  static const background = Color(0xFFF7F5F0);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF2E3A39);
  static const textSecondary = Color(0xFF6E7B79);
  static const locked = Color(0xFFB8BFBD);
  static const lockedSurface = Color(0xFFEDEDEA);
  static const divider = Color(0xFFE4E1D9);

  // ألوان النتيجة في التمارين.
  static const success = Color(0xFF3F8F5F);
  static const successSoft = Color(0xFFE1F1E6);
  static const error = Color(0xFFC0564B);
  static const errorSoft = Color(0xFFF8E3E0);
}
