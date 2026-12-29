// تباين ألوان الـ tokens (WCAG): النص 4.5:1 على الأقل، في الوضعين.
import 'package:deutsch_master/theme/app_colors.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double _contrast(Color a, Color b) {
  final x = a.computeLuminance() + 0.05, y = b.computeLuminance() + 0.05;
  return x > y ? x / y : y / x;
}

void main() {
  const pairs = <String, (Color, Color)>{
    'نص على الصفحة': (AppColors.textPrimary, AppColors.background),
    'نص ثانوي على الصفحة': (AppColors.textSecondary, AppColors.background),
    'نص ثانوي على بطاقة': (AppColors.textSecondary, AppColors.surface),
    'مقفول': (AppColors.locked, AppColors.lockedSurface),
    'أحمر على بطاقة': (AppColors.primary, AppColors.surface),
    'أحمر على الصفحة': (AppColors.primary, AppColors.background),
    'أحمر على أحمر فاتح': (AppColors.wrong, AppColors.wrongSoft),
    'أبيض على أحمر': (AppColors.onPrimary, AppColors.primary),
    'ذهبي غامق على بطاقة': (AppColors.reward, AppColors.surface),
    'ذهبي غامق على الصفحة': (AppColors.reward, AppColors.background),
    'الصحيح': (AppColors.correct, AppColors.correctSoft),
    'ذهبي على الأسود': (AppColors.rewardOnDark, AppColors.darkCard),
    'أسود على الذهبي': (AppColors.black, AppColors.gold),
    'ليلي: نص': (AppDarkColors.textPrimary, AppDarkColors.surface),
    'ليلي: نص ثانوي': (AppDarkColors.textSecondary, AppDarkColors.surface),
    'ليلي: مقفول': (AppDarkColors.locked, AppDarkColors.lockedSurface),
    'ليلي: أحمر': (AppDarkColors.primaryText, AppDarkColors.surface),
    'ليلي: الغالط': (AppDarkColors.wrong, AppDarkColors.wrongSoft),
    'ليلي: الصحيح': (AppDarkColors.correct, AppDarkColors.correctSoft),
  };
  for (final MapEntry(key: name, value: (fg, bg)) in pairs.entries) {
    test('تباين $name', () {
      expect(_contrast(fg, bg), greaterThanOrEqualTo(4.5));
    });
  }
}
