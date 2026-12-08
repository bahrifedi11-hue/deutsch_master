import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'brand.dart';

/// رأس الشاشات الرئيسية: شريط العلم في الزاوية، واللوغو، وعنوان الشاشة
/// (كان فمّا) بأيقونتو وخط أحمر تحتو.
///
/// شريط العلم يتحطّ هنا برك (أعلى الشاشة)، موش على البطاقات.
class BrandHeader extends StatelessWidget {
  const BrandHeader({super.key, this.title, this.icon});

  /// عنوان الشاشة. في الرئيسية null: اللوغو في الوسط وأكبر.
  final String? title;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final title = this.title;
    return Stack(
      children: [
        // في الرئيسية الشريط أصغر واللوغو تحتو، باش ما يغطّيش «Master».
        PositionedDirectional(
          top: 0,
          start: 0,
          child: title == null
              ? const FlagRibbon(width: 120, height: 58)
              : const FlagRibbon(),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (title == null)
                const Padding(
                  padding: EdgeInsets.only(top: 40, bottom: 8),
                  child: Center(child: BrandLogo(size: 28)),
                )
              else ...[
                const Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: BrandLogo(size: 20),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      Icon(icon, color: AppColors.red, size: 30),
                      const SizedBox(width: 10),
                    ],
                    Flexible(
                      child: Text(
                        title,
                        style: textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const _TitleUnderline(),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// تحت العنوان: خط أحمر ونقطة ذهبية.
class _TitleUnderline extends StatelessWidget {
  const _TitleUnderline();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 36,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.red,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
        ),
        const SizedBox(width: 4),
        Container(
          width: 10,
          height: 4,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(AppRadius.pill),
          ),
        ),
      ],
    );
  }
}

/// صفحة تبويب: الرأس ([BrandHeader]) يتسكرول مع المحتوى.
class TabPage extends StatelessWidget {
  const TabPage({super.key, this.title, this.icon, required this.children});

  final String? title;
  final IconData? icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            BrandHeader(title: title, icon: icon),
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
