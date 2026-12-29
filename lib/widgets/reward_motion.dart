import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../services/sfx.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'app_card.dart';

/// حركات المكافآت: قصار (أقلّ من 1.5 ثانية)، مرّة وحدة، وما تمنع حتى ضغطة.
const rewardMotion = Duration(milliseconds: 1200);

/// يحرّك القيمة من آخر وحدة **شافها الطالب** للجديدة. القيمة تتبدّل وهو في
/// الدرس: الحركة تستنّى حتى يرجع للشاشة (التبويب المخبّي والشاشة المغطّية
/// عندهم `TickerMode` مطفي). أوّل مرّة، ولا كي تنقص: بلا حركة.
class SeenChange extends StatefulWidget {
  const SeenChange({
    super.key,
    required this.value,
    required this.builder,
    this.onIncrease,
  });

  final double value;

  /// [t] من 0 لـ1؛ 1 = ما فماش حركة.
  final Widget Function(BuildContext context, double from, double to, double t)
  builder;
  final void Function(BuildContext context)? onIncrease;

  @override
  State<SeenChange> createState() => _SeenChangeState();
}

class _SeenChangeState extends State<SeenChange>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: rewardMotion,
    value: 1,
  );
  late double _from = widget.value;
  late double _to = widget.value;

  void _sync() {
    if (widget.value == _to || !TickerMode.valuesOf(context).enabled) return;
    final increased = widget.value > _to;
    _from = increased ? _to : widget.value;
    _to = widget.value;
    if (!increased) {
      _controller.value = 1;
      return;
    }
    widget.onIncrease?.call(context);
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward(from: 0);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(SeenChange old) {
    super.didUpdateWidget(old);
    _sync();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _controller,
    builder: (context, _) =>
        widget.builder(context, _from, _to, _controller.value),
  );
}

/// عدّاد XP: «+10 XP» الذهبية تطير ليه، والرقم يكبر بالشوية.
class XpCounter extends StatelessWidget {
  const XpCounter({super.key, required this.value, this.style});

  final int value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => SeenChange(
    value: value.toDouble(),
    onIncrease: (context) => playSfx(context, Sfx.reward),
    builder: (context, from, to, t) {
      // الطيران في الأوّل، ومن بعد العدّ.
      final fly = Curves.easeInCubic.transform((t / .55).clamp(0, 1));
      final count = Curves.easeOut.transform(((t - .45) / .55).clamp(0, 1));
      return Stack(
        clipBehavior: Clip.none,
        alignment: AlignmentDirectional.centerStart,
        children: [
          Text(
            '${(from + (to - from) * count).round()}',
            textDirection: TextDirection.ltr,
            style: style,
          ),
          if (t < .55)
            PositionedDirectional(
              start: 0,
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: Transform.translate(
                    offset: Offset(0, 56 * (1 - fly)),
                    child: Opacity(
                      opacity: t < .1 ? t * 10 : 1 - fly * .6,
                      child: Text(
                        context.l10n.conversationXp((to - from).round()),
                        key: const ValueKey('xp-fly'),
                        textDirection: TextDirection.ltr,
                        softWrap: false,
                        style: style?.copyWith(
                          color: AppColors.rewardOnDark,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

/// لهب السلسلة: يكبر ويرجع كي السلسلة تزيد (ولا تشعل اليوم).
class StreakFlame extends StatelessWidget {
  const StreakFlame({
    super.key,
    required this.days,
    required this.lit,
    required this.child,
  });

  final int days;
  final bool lit;
  final Widget child;

  @override
  Widget build(BuildContext context) => SeenChange(
    value: days * 2 + (lit ? 1 : 0),
    builder: (_, _, _, t) => Transform.scale(
      scale: 1 + .5 * sin(pi * t) * (1 - t * .4),
      alignment: Alignment.bottomCenter,
      child: child,
    ),
  );
}

/// «+20 XP» في آخر مهمّة: العدد يطلع من الصفر.
class EarnedXp extends StatelessWidget {
  const EarnedXp({super.key, required this.xp, this.style});

  final int xp;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppMotion.of(context, AppMotion.slow),
    curve: Curves.easeOutBack,
    builder: (context, t, _) => Transform.scale(
      scale: .6 + .4 * t,
      child: Text(
        context.l10n.conversationXp((xp * t.clamp(0, 1)).round()),
        // القارئ يقول العدد النهائي.
        semanticsLabel: context.l10n.conversationXp(xp),
        textDirection: TextDirection.ltr,
        style: style,
      ),
    ),
  );
}

/// كأس الربح: يكبر ومعاه لمعات ذهبية.
class WinCup extends StatefulWidget {
  const WinCup({super.key, this.size = 64});

  final double size;

  @override
  State<WinCup> createState() => _WinCupState();
}

class _WinCupState extends State<WinCup> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) playSfx(context, Sfx.win);
    });
  }

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: AppMotion.of(context, rewardMotion),
    builder: (_, t, child) => CustomPaint(
      painter: _SparklePainter(t),
      child: Transform.scale(
        scale: Curves.elasticOut.transform((t / .8).clamp(0, 1)),
        child: child,
      ),
    ),
    child: IconBubble(
      icon: Icons.emoji_events,
      background: AppColors.gold,
      foreground: AppColors.black,
      size: widget.size,
    ),
  );
}

class _SparklePainter extends CustomPainter {
  const _SparklePainter(this.t);

  final double t;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0 || t >= 1) return;
    final center = size.center(Offset.zero);
    final paint = Paint()
      ..color = AppColors.gold.withValues(alpha: sin(pi * t))
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 3;
    for (var i = 0; i < 10; i++) {
      final direction = Offset.fromDirection(i * pi / 5);
      final start = size.shortestSide * (.56 + .3 * t);
      canvas.drawLine(
        center + direction * start,
        center + direction * (start + 9 * sin(pi * t)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_SparklePainter old) => old.t != t;
}
