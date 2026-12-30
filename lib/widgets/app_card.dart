import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'reward_motion.dart';
import 'whole_words.dart';

/// نوع البطاقة.
enum CardTone {
  /// بيضاء بظلّ خفيف (العادية).
  white,

  /// سوداء مميّزة (البطاقة الرئيسية، أدوات المطوّر، XP).
  dark,

  /// حمراء فاتحة (المفردات، التقدّم والإكمال).
  red,

  /// ذهبية فاتحة (القراءة، المكافآت).
  gold,

  /// رمادية (مقفولة ولا غير متاحة).
  locked,
}

/// بطاقة بزوايا مدوّرة وظلّ خفيف. كان [onTap] موجود
/// تولّي تتنزل.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.tone = CardTone.white,
    this.onTap,
    this.padding = AppSpacing.card,
  });

  final Widget child;
  final CardTone tone;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;

  static Color background(CardTone tone) => switch (tone) {
    CardTone.white => AppColors.surface,
    CardTone.dark => AppColors.darkCard,
    CardTone.red => AppColors.redSoft,
    CardTone.gold => AppColors.goldSoft,
    CardTone.locked => AppColors.lockedSurface,
  };

  @override
  Widget build(BuildContext context) {
    final dark = tone == CardTone.dark;
    final content = Padding(padding: padding, child: child);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: AppRadius.cardAll,
        boxShadow: switch (tone) {
          CardTone.locked => null,
          CardTone.dark => AppShadows.raised,
          _ => AppShadows.card,
        },
      ),
      child: Material(
        color: background(tone),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.cardAll,
          side: switch (tone) {
            CardTone.dark || CardTone.white => BorderSide.none,
            _ => const BorderSide(color: AppColors.divider),
          },
        ),
        clipBehavior: Clip.antiAlias,
        child: dark
            ? DefaultTextStyle.merge(
                style: const TextStyle(color: AppColors.onDark),
                child: IconTheme.merge(
                  data: const IconThemeData(color: AppColors.onDark),
                  child: _tappable(content),
                ),
              )
            : _tappable(content),
      ),
    );
  }

  Widget _tappable(Widget content) =>
      onTap == null ? content : InkWell(onTap: onTap, child: content);
}

/// أيقونة في دائرة ملوّنة (في رأس البطاقات وسطور الدروس).
class IconBubble extends StatelessWidget {
  const IconBubble({
    super.key,
    required this.icon,
    this.background = AppColors.red,
    this.foreground = AppColors.white,
    this.size = 44,
    this.semanticLabel,
  });

  final IconData icon;
  final Color background;
  final Color foreground;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: background, shape: BoxShape.circle),
      alignment: Alignment.center,
      child: Icon(
        icon,
        color: foreground,
        size: size * 0.52,
        semanticLabel: semanticLabel,
      ),
    );
  }
}

/// شارة رمز المستوى (A0، B1…): ذهبية على الأسود، ولا حمراء على الأبيض.
class LevelCodeBadge extends StatelessWidget {
  const LevelCodeBadge({super.key, required this.code, this.onDark = false});

  final String code;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: onDark ? AppColors.gold : AppColors.red,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        code,
        // رمز المستوى لاتيني، فيُعرض من اليسار لليمين.
        textDirection: TextDirection.ltr,
        style: TextStyle(
          fontWeight: FontWeight.w700,
          color: onDark ? AppColors.black : AppColors.white,
        ),
      ),
    );
  }
}

/// شريط تقدّم بزوايا مدوّرة: أحمر، وذهبي على الأسود (الأحمر ما يبانش
/// مليح عليه).
class AppProgressBar extends StatelessWidget {
  const AppProgressBar({
    super.key,
    required this.value,
    this.height = 8,
    this.onDark = false,
    this.animate = true,
  });

  final double value;
  final double height;
  final bool onDark;

  /// false: القيمة تتبدّل وحدها في كل لقطة (العدّ التنازلي).
  final bool animate;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: TweenAnimationBuilder<double>(
        tween: Tween(end: value),
        duration: animate
            ? AppMotion.of(context, AppMotion.slow)
            : Duration.zero,
        curve: AppMotion.curve,
        builder: (context, value, _) => LinearProgressIndicator(
          value: value,
          minHeight: height,
          color: onDark ? AppColors.gold : AppColors.red,
          backgroundColor: onDark
              ? AppColors.onDarkFaint
              : AppColors.neutralGray,
        ),
      ),
    );
  }
}

/// عنوان داخل البطاقة: أيقونة حمراء في مربّع فاتح، والعنوان بالأسود، وسطر صغير تحتو.
class CardTitle extends StatelessWidget {
  const CardTitle({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.redSoft,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.red, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WholeWords(child: Text(title, style: textTheme.titleLarge)),
              if (subtitle != null) Text(subtitle!, style: textTheme.bodySmall),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}

/// نتيجة قصيرة: ذهبي مع ✓ كان ناجح، وأحمر مع ✗ كان لا.
class ResultBanner extends StatelessWidget {
  const ResultBanner({
    super.key,
    required this.good,
    required this.text,
    this.textKey,
  });

  final bool good;
  final String text;

  /// مفتاح النص (للتستات).
  final Key? textKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: good ? AppColors.correctSoft : AppColors.wrongSoft,
        borderRadius: AppRadius.tileAll,
        border: Border.all(
          color: good ? AppColors.correctBorder : AppColors.wrong,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            good ? Icons.check_circle : Icons.cancel,
            color: good ? AppColors.correct : AppColors.wrong,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              key: textKey,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

/// حلقة تقدّم (هدف اليوم): [child] في وسطها.
class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    required this.child,
    this.size = 68,
    this.strokeWidth = 7,
  });

  final double value;
  final Widget child;
  final double size;
  final double strokeWidth;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned.fill(
          // تتعمّر قدّام الطالب، موش وهو في شاشة أخرى.
          child: SeenChange(
            value: value,
            builder: (context, from, to, t) => Transform.scale(
              // هدف كامل: الحلقة تكبر شوية وترجع.
              scale: to >= 1 ? 1 + .12 * sin(pi * t) : 1,
              child: CircularProgressIndicator(
                value: from + (to - from) * AppMotion.curve.transform(t),
                strokeWidth: strokeWidth,
                strokeCap: StrokeCap.round,
                color: AppColors.gold,
                backgroundColor: AppColors.neutralGray,
              ),
            ),
          ),
        ),
        child,
      ],
    ),
  );
}
