import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_tokens.dart';

/// عرض المحتوى على الشاشات الكبار (تابلات، هاتف بالعرض): السطور ما
/// تتمطّش، والمحتوى في الوسط. وبلايص الكاميرا والأزرار في الجنب تتحسب.
abstract final class PageWidth {
  static const max = 640.0;

  /// المسافة من كل جنب، على الأقل [min].
  static double side(BuildContext context, [double min = 0]) {
    final padding = MediaQuery.paddingOf(context);
    final inset = math.max(padding.left, padding.right);
    final width = MediaQuery.sizeOf(context).width;
    return math.max(min + inset, (width - max) / 2 + min);
  }

  /// الكلافيي محلول على شاشة قصيرة (هاتف بالعرض): البلاصة الباقية للخانة.
  /// يتسأل فوق الـ Scaffold ولا بـ [View]: جسم الـ Scaffold ما يشوفش الكلافيي.
  static bool shortKeyboard(BuildContext context) {
    final view = View.of(context);
    return view.viewInsets.bottom > 0 &&
        view.physicalSize.height / view.devicePixelRatio < 480;
  }
}

/// محتوى صفحة بعرض [PageWidth.max] على الأكثر. لداخلو، الشاشة بالعرض هذا.
class ContentWidth extends StatelessWidget {
  const ContentWidth({super.key, required this.child});

  /// عنصر في صفحة رأسها يعبّي العرض الكل: بمسافة الصفحة العادية.
  ContentWidth.page({Key? key, required Widget child})
    : this(
        key: key,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.pageHorizontal,
          ),
          child: child,
        ),
      );

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final side = PageWidth.side(context);
    final media = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: side),
      child: MediaQuery(
        data: media
            .removePadding(removeLeft: true, removeRight: true)
            .copyWith(
              size: Size(
                math.max(0, media.size.width - 2 * side),
                media.size.height,
              ),
            ),
        child: child,
      ),
    );
  }
}

/// [SafeArea] و[ContentWidth] مع بعضهم: جسم شاشة بلا رأس يعبّي العرض.
class PageBody extends StatelessWidget {
  const PageBody({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) =>
      ContentWidth(child: SafeArea(left: false, right: false, child: child));
}
