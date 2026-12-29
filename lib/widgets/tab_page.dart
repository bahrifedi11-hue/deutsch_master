import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'brand.dart';

/// رأس التبويبات: لوحة سوداء بموجة العلم، فيها أيقونة الشاشة وعنوانها
/// واللوغو.
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, required this.title, this.icon});

  final String title;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BrandPanel(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Align(
            alignment: AlignmentDirectional.centerStart,
            child: BrandLogo(size: 17, onDark: true),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              if (icon != null) ...[
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.red,
                    borderRadius: AppRadius.tileAll,
                  ),
                  child: Icon(icon, color: AppColors.white, size: 26),
                ),
                const SizedBox(width: 12),
              ],
              Flexible(
                child: Text(
                  title,
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.onDark,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// صفحة تبويب: الرأس ([BrandHeader] ولا [header]) يتسكرول مع المحتوى،
/// وبلاصة شريط الهاتف (الساعة) تقعد سوداء فوقو.
class TabPage extends StatelessWidget {
  const TabPage({
    super.key,
    this.title,
    this.icon,
    this.header,
    required this.children,
  }) : assert(title != null || header != null);

  final String? title;
  final IconData? icon;

  /// رأس خاص عوض العنوان (الرئيسية).
  final Widget? header;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: AppColors.transparent,
      ),
      child: Scaffold(
        body: Column(
          children: [
            Container(
              height: MediaQuery.paddingOf(context).top,
              color: AppColors.darkCard,
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  header ?? BrandHeader(title: title!, icon: icon),
                  const SizedBox(height: 20),
                  for (final child in children)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.pageHorizontal,
                      ),
                      child: child,
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// عنوان قسم داخل الصفحة: خط أحمر عمودي في البداية، والعنوان بالأسود،
/// وأيقونة حمراء، وسطر صغير تحتو.
class SectionHeading extends StatelessWidget {
  const SectionHeading({
    super.key,
    required this.title,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 4,
              height: 26,
              decoration: BoxDecoration(
                color: AppColors.red,
                borderRadius: BorderRadius.circular(AppRadius.pill),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(child: Text(title, style: textTheme.titleLarge)),
            if (icon != null) ...[
              const SizedBox(width: 10),
              Icon(icon, color: AppColors.red, size: 26),
            ],
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 14),
            child: Text(subtitle!, style: textTheme.bodySmall),
          ),
        ],
      ],
    );
  }
}
