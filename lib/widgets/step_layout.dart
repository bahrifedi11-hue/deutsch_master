import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'page_width.dart';

/// هيكل خطوة في الدرس: عنوان صغير، محتوى يتسكرول، وزرّ تحت.
///
/// كي فمّا محتوى مخبّي فوق (طلع تحت شريط العنوان) ولا تحت (قبل الأزرار)،
/// تبان في الحافة هاذيكا خط رقيق وتدرّج خفيف، باش النص المقصوص يذوب عوض ما
/// يبان مكسور، والطالب يعرف اللي فمّا ما يتقرا بالسكرول.
class StepLayout extends StatefulWidget {
  const StepLayout({
    super.key,
    required this.header,
    required this.child,
    required this.bottom,
  });

  final String header;
  final Widget child;
  final Widget bottom;

  @override
  State<StepLayout> createState() => _StepLayoutState();
}

class _StepLayoutState extends State<StepLayout> {
  final _hiddenAbove = ValueNotifier(false);
  final _hiddenBelow = ValueNotifier(false);
  final _scroll = ScrollController();

  // آخر طول للمنطقة، وهل كان آخر المحتوى ظاهر.
  double? _lastViewport;
  bool _sawEnd = true;

  @override
  void dispose() {
    _scroll.dispose();
    _hiddenAbove.dispose();
    _hiddenBelow.dispose();
    super.dispose();
  }

  bool _onMetrics(ScrollMetrics m) {
    if (m.axis != Axis.vertical) return false;
    // كي المنطقة تصغر (مثلاً التفسير يطلع تحت بعد «تحقّق») والطالب كان
    // يشوف آخر المحتوى، نسكروليو للآخر باش ما يتغطّاش (الجواب الصحيح).
    final last = _lastViewport;
    // الكلافيي موش من هنا: الخانة اللي يكتب فيها هي اللي تبان.
    final keyboard = View.of(context).viewInsets.bottom > 0;
    if (last != null &&
        m.viewportDimension < last - 0.5 &&
        _sawEnd &&
        !keyboard) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_scroll.hasClients) return;
        _scroll.animateTo(
          _scroll.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      });
    }
    _lastViewport = m.viewportDimension;
    _sawEnd = m.extentAfter < 0.5;
    final above = m.extentBefore > 0.5;
    final below = m.extentAfter > 0.5;
    void show() {
      if (!mounted) return;
      _hiddenAbove.value = above;
      _hiddenBelow.value = below;
    }

    // إشعار جا وسط الـ layout: ما ينجمش يبني توّا.
    if (WidgetsBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      WidgetsBinding.instance.addPostFrameCallback((_) => show());
    } else {
      show();
    }
    return false;
  }

  /// تحت الطول هذا (الكلافيي محلول، هاتف بالعرض) الأزرار تدخل في السكرول:
  /// ثابتة ما تخلّي شي للمحتوى.
  static const _compactHeight = 300.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) =>
        _layout(context, compact: constraints.maxHeight < _compactHeight),
  );

  Widget _layout(BuildContext context, {required bool compact}) {
    final side = PageWidth.side(context, 20);
    final below = MediaQuery.paddingOf(context).bottom;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: Stack(
            children: [
              // ScrollMetricsNotification: كي يتبدّل طول المحتوى بلا سكرول
              // (أول بناء، ولا محتوى يتزاد).
              NotificationListener<ScrollMetricsNotification>(
                onNotification: (n) => _onMetrics(n.metrics),
                child: NotificationListener<ScrollNotification>(
                  onNotification: (n) => _onMetrics(n.metrics),
                  child: ListView(
                    controller: _scroll,
                    padding: EdgeInsets.fromLTRB(
                      side,
                      16,
                      side,
                      compact ? 16 + below : 24,
                    ),
                    children: [
                      Text(
                        widget.header,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      widget.child,
                      if (compact) ...[
                        const SizedBox(height: 16),
                        widget.bottom,
                      ],
                    ],
                  ),
                ),
              ),
              PositionedDirectional(
                top: 0,
                start: 0,
                end: 0,
                child: _ScrollEdge(
                  key: const ValueKey('step-edge-top'),
                  visible: _hiddenAbove,
                  atTop: true,
                ),
              ),
              PositionedDirectional(
                bottom: 0,
                start: 0,
                end: 0,
                child: _ScrollEdge(
                  key: const ValueKey('step-edge-bottom'),
                  visible: _hiddenBelow,
                  atTop: false,
                ),
              ),
            ],
          ),
        ),
        if (!compact)
          Padding(
            padding: EdgeInsets.fromLTRB(side, 8, side, 16 + below),
            child: widget.bottom,
          ),
      ],
    );
  }
}

/// حافة منطقة السكرول: خط رقيق وتدرّج من لون الخلفية، يبانو كي فمّا
/// محتوى مخبّي من الجهة هاذي. ما يشدّش اللمس.
class _ScrollEdge extends StatelessWidget {
  const _ScrollEdge({super.key, required this.visible, required this.atTop});

  final ValueNotifier<bool> visible;
  final bool atTop;

  static const _fadeHeight = 20.0;

  @override
  Widget build(BuildContext context) {
    final line = Container(height: 1, color: AppColors.divider);
    final fade = Container(
      height: _fadeHeight,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: atTop ? Alignment.topCenter : Alignment.bottomCenter,
          end: atTop ? Alignment.bottomCenter : Alignment.topCenter,
          colors: [
            AppColors.background,
            AppColors.background.withValues(alpha: 0),
          ],
        ),
      ),
    );
    return IgnorePointer(
      child: ValueListenableBuilder(
        valueListenable: visible,
        builder: (context, visible, _) => AnimatedOpacity(
          opacity: visible ? 1 : 0,
          duration: const Duration(milliseconds: 150),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: atTop ? [line, fade] : [fade, line],
          ),
        ),
      ),
    );
  }
}

/// الزرّ الرئيسي تحت كل خطوة.
class StepButton extends StatelessWidget {
  const StepButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.large = false,
  });

  final String label;
  final VoidCallback? onPressed;

  /// أيقونة قبل النص (مثلاً الميكروفون في القراءة بالصوت).
  final IconData? icon;

  /// أكبر من العادي: الحاجة الوحيدة اللي يلزم يعملها توّا.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final style = FilledButton.styleFrom(
      minimumSize: Size.fromHeight(large ? 68 : 52),
      shape: RoundedRectangleBorder(borderRadius: AppRadius.buttonAll),
      textStyle: TextStyle(
        fontFamily: 'Tajawal',
        fontSize: large ? 21 : 17,
        fontWeight: FontWeight.w700,
      ),
    );
    final icon = this.icon;
    if (icon == null) {
      return FilledButton(
        onPressed: onPressed,
        style: style,
        child: Text(label, textAlign: TextAlign.center),
      );
    }
    return FilledButton.icon(
      onPressed: onPressed,
      style: style,
      icon: Icon(icon, size: large ? 30 : 24),
      label: Text(label),
    );
  }
}
