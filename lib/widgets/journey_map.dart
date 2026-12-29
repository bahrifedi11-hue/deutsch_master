import 'dart:math';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/journey.dart';
import '../models/level.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';
import 'app_card.dart';
import 'german_text.dart';
import 'journey_art.dart';

enum _StopKind { level, exams, destination }

/// محطّة في الطريق: مستوى، امتحاناتو الشاملة، ولا آخر الرحلة.
typedef _Stop = ({_StopKind kind, Level level});

/// خريطة الرحلة: طريق فيه محطّة لكل مستوى ومحطّة لامتحاناتو، والطالب واقف
/// وين وصل بالحق (الدروس المكتملة، ومن بعد الامتحانات الناجحة).
///
/// مسكّرة تورّي المرحلة الحالية وامتحاناتها والمرحلة اللي بعدها، والزرّ
/// يحلّ الرحلة الكل.
class JourneyMap extends StatefulWidget {
  const JourneyMap({super.key, required this.levels, required this.current});

  final List<Level> levels;

  /// رمز المستوى الحالي (`ProgressController.currentLevel`).
  final String current;

  @override
  State<JourneyMap> createState() => _JourneyMapState();
}

class _JourneyMapState extends State<JourneyMap> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final levels = widget.levels;
    final stops = <_Stop>[
      for (final level in levels) ...[
        (kind: _StopKind.level, level: level),
        (kind: _StopKind.exams, level: level),
      ],
      (kind: _StopKind.destination, level: levels.last),
    ];
    final at = levels.indexWhere((l) => l.code == widget.current);
    final level = levels[max(0, at)];
    // وين واقف الطالب، وقدّاش قطع من الطريق للمحطّة اللي بعدها.
    final (int student, double done) = level.isPassed && level == levels.last
        ? (stops.length - 1, 0)
        : level.awaitingExams || level.isPassed
        ? (
            max(0, at) * 2 + 1,
            level.totalExams == 0 ? 0 : level.passedExams / level.totalExams,
          )
        : (max(0, at) * 2, level.progress);
    final first = _expanded ? 0 : min(max(0, at) * 2, stops.length - 3);
    final last = _expanded ? stops.length - 1 : first + 2;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = first; i <= last; i++)
          _StopRow(
            key: ValueKey(
              'journey-${stops[i].kind.name}-${stops[i].level.code}',
            ),
            stop: stops[i],
            left: i.isEven,
            isFirst: i == first,
            isLast: i == last,
            // قطع الطريق هذا الكل، جزء منو، ولا مازال.
            travelled: i < student
                ? 1
                : i == student
                ? done
                : null,
            hasStudent: i == student,
          ),
        Align(
          child: TextButton.icon(
            key: const ValueKey('journey-toggle'),
            onPressed: () => setState(() => _expanded = !_expanded),
            icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more),
            label: Text(
              _expanded ? l10n.journeyShowLess : l10n.journeyShowAll,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }
}

/// الطريق في سطر واحد: يدخل من الوسط فوق ويخرج من الوسط تحت، وبيناتهم دورة
/// لجهة، فالسطور مع بعضهم طريق متعرّج واحد.
class _RoadShape {
  const _RoadShape({required this.left});

  static const width = 76.0;
  static const nodeY = 34.0;
  static const _bend = 14.0;

  final bool left;

  /// sin²: الطريق عمودي في طرفي السطر، فما فماش كسرة بين سطرين.
  double x(double y, double height) =>
      width / 2 + (left ? -1 : 1) * _bend * pow(sin(pi * y / height), 2);

  /// بلاصة الطالب بعد [done] من الطريق (من تحت المحطّة لآخر السطر).
  double studentY(double done, double height) {
    const start = nodeY + 50;
    return start + max(0, height - 26 - start) * done;
  }
}

class _StopRow extends StatelessWidget {
  const _StopRow({
    super.key,
    required this.stop,
    required this.left,
    required this.isFirst,
    required this.isLast,
    required this.travelled,
    required this.hasStudent,
  });

  final _Stop stop;
  final bool left;
  final bool isFirst;
  final bool isLast;

  /// null = مازال ما وصلهاش.
  final double? travelled;
  final bool hasStudent;

  @override
  Widget build(BuildContext context) {
    final shape = _RoadShape(left: left);
    final reached = travelled != null;
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: hasStudent ? 132 : 84),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: _RoadShape.width + 8,
              bottom: 14,
            ),
            child: _StopCard(
              stop: stop,
              isCurrent: hasStudent,
              reached: reached,
            ),
          ),
          PositionedDirectional(
            start: 0,
            top: 0,
            bottom: 0,
            width: _RoadShape.width,
            child: ExcludeSemantics(
              // الطالب يمشي على الطريق لوين وصل.
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: travelled ?? 0),
                duration: AppMotion.of(
                  context,
                  hasStudent ? AppMotion.slow : Duration.zero,
                ),
                curve: AppMotion.curve,
                builder: (context, done, _) => CustomPaint(
                  painter: _RoadPainter(
                    shape: shape,
                    isFirst: isFirst,
                    isLast: isLast,
                    travelled: reached ? done : null,
                    stopsAtStudent: hasStudent,
                  ),
                  child: CustomMultiChildLayout(
                    delegate: _RoadLayout(shape, done),
                    children: [
                      LayoutId(
                        id: _RoadChild.node,
                        child: _StopNode(stop: stop, reached: reached),
                      ),
                      if (hasStudent)
                        LayoutId(
                          id: _RoadChild.student,
                          child: SvgPicture.asset(
                            'assets/journey/student.svg',
                            key: const ValueKey('journey-student'),
                            width: 32,
                            height: 50,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _RoadChild { node, student }

class _RoadLayout extends MultiChildLayoutDelegate {
  _RoadLayout(this.shape, this.done);

  final _RoadShape shape;
  final double done;

  @override
  void performLayout(Size size) {
    void place(_RoadChild id, double y) {
      if (!hasChild(id)) return;
      final child = layoutChild(id, const BoxConstraints());
      positionChild(
        id,
        Offset(shape.x(y, size.height) - child.width / 2, y - child.height / 2),
      );
    }

    place(_RoadChild.node, _RoadShape.nodeY);
    place(_RoadChild.student, shape.studentY(done, size.height));
  }

  @override
  bool shouldRelayout(_RoadLayout old) =>
      old.done != done || old.shape.left != shape.left;
}

class _RoadPainter extends CustomPainter {
  const _RoadPainter({
    required this.shape,
    required this.isFirst,
    required this.isLast,
    required this.travelled,
    required this.stopsAtStudent,
  });

  final _RoadShape shape;
  final bool isFirst;
  final bool isLast;
  final double? travelled;
  final bool stopsAtStudent;

  @override
  void paint(Canvas canvas, Size size) {
    final h = size.height;
    final top = isFirst ? _RoadShape.nodeY : 0.0;
    final bottom = isLast ? _RoadShape.nodeY : h;
    Path road(double from, double to) {
      final path = Path()..moveTo(shape.x(from, h), from);
      for (var y = from + 3; y < to; y += 3) {
        path.lineTo(shape.x(y, h), y);
      }
      return path..lineTo(shape.x(to, h), to);
    }

    Paint stroke(Color color, double width) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = width
      ..color = color;

    void dashes(double from, double to, Color color) {
      for (var y = from + 4; y + 8 <= to; y += 16) {
        canvas.drawPath(road(y, y + 8), stroke(color, 2.5));
      }
    }

    if (bottom > top) {
      canvas.drawPath(road(top, bottom), stroke(AppColors.neutralGray, 18));
      dashes(top, bottom, AppColors.white);
    }
    final travelled = this.travelled;
    if (travelled == null) {
      return;
    }
    final to = min(
      bottom,
      stopsAtStudent ? shape.studentY(travelled, h) : bottom,
    );
    if (to > top) {
      canvas.drawPath(road(top, to), stroke(AppColors.black, 18));
      dashes(top, to, AppColors.gold);
    }
  }

  @override
  bool shouldRepaint(_RoadPainter old) =>
      old.travelled != travelled ||
      old.isFirst != isFirst ||
      old.isLast != isLast ||
      old.shape.left != shape.left ||
      old.stopsAtStudent != stopsAtStudent;
}

class _StopNode extends StatelessWidget {
  const _StopNode({required this.stop, required this.reached});

  final _Stop stop;
  final bool reached;

  @override
  Widget build(BuildContext context) {
    final level = stop.level;
    final (Color background, Color foreground) = switch (stop.kind) {
      _StopKind.level when level.isPassed => (AppColors.gold, AppColors.black),
      _StopKind.level when reached || level.isUnlocked => (
        AppColors.red,
        AppColors.white,
      ),
      _StopKind.exams when level.isPassed => (AppColors.gold, AppColors.black),
      _StopKind.exams when reached => (AppColors.black, AppColors.gold),
      _StopKind.destination when reached => (AppColors.gold, AppColors.black),
      _ => (AppColors.lockedSurface, AppColors.locked),
    };
    final small = stop.kind == _StopKind.exams;
    return Container(
      width: small ? 38 : 50,
      height: small ? 38 : 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: background,
        border: Border.all(color: AppColors.white, width: 3),
        boxShadow: AppShadows.card,
      ),
      child: switch (stop.kind) {
        _StopKind.level => Text(
          level.code,
          textDirection: TextDirection.ltr,
          textScaler: TextScaler.noScaling,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 16,
            height: 1.2,
            color: foreground,
          ),
        ),
        _StopKind.exams => Icon(
          Icons.assignment_outlined,
          size: 20,
          color: foreground,
        ),
        _StopKind.destination => Icon(
          Icons.flag_outlined,
          size: 26,
          color: foreground,
        ),
      },
    );
  }
}

class _StopCard extends StatelessWidget {
  const _StopCard({
    required this.stop,
    required this.isCurrent,
    required this.reached,
  });

  final _Stop stop;
  final bool isCurrent;
  final bool reached;

  @override
  Widget build(BuildContext context) => switch (stop.kind) {
    _StopKind.level => _level(context),
    _StopKind.exams => _exams(context),
    _StopKind.destination => AppCard(
      tone: reached ? CardTone.gold : CardTone.locked,
      padding: const EdgeInsets.all(14),
      child: _titled(
        context,
        context.l10n.journeyDestination,
        context.l10n.journeyDestinationBody(GermanText.isolate('C1')),
        muted: !reached,
      ),
    ),
  };

  Widget _titled(
    BuildContext context,
    String title,
    String body, {
    required bool muted,
    Widget? trailing,
  }) {
    final textTheme = Theme.of(context).textTheme;
    final color = muted ? AppColors.locked : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: textTheme.titleMedium?.copyWith(color: color),
              ),
            ),
            ?trailing,
          ],
        ),
        const SizedBox(height: 2),
        Text(body, style: textTheme.bodySmall?.copyWith(color: color)),
      ],
    );
  }

  Widget _lock(BuildContext context) => Icon(
    Icons.lock_outline,
    size: 20,
    color: AppColors.locked,
    semanticLabel: context.l10n.locked,
  );

  Widget _level(BuildContext context) {
    final level = stop.level;
    final stage = JourneyStage.of(level.code);
    final unlocked = level.isUnlocked;
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: unlocked ? CardTone.white : CardTone.locked,
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppRadius.card),
            ),
            child: ColoredBox(
              color: unlocked ? AppColors.goldSoft : AppColors.background,
              child: JourneyScene(stage: stage, faded: !unlocked),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _titled(
                  context,
                  l10n.journeyStage(stage),
                  '${GermanText.isolate(level.code)} · ${level.title}',
                  muted: !unlocked,
                  trailing: !unlocked
                      ? _lock(context)
                      : level.isPassed
                      ? Icon(
                          Icons.check_circle,
                          size: 22,
                          color: AppColors.reward,
                          semanticLabel: l10n.levelPassed,
                        )
                      : level.awaitingExams
                      ? null
                      : Text(
                          '${level.progressPercent}%',
                          textDirection: TextDirection.ltr,
                          style: textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                ),
                if (isCurrent) ...[
                  const SizedBox(height: 4),
                  Text(level.description, style: textTheme.bodySmall),
                ],
                if (unlocked) ...[
                  const SizedBox(height: 10),
                  AppProgressBar(value: level.progress),
                ],
                if (level.awaitingExams ||
                    (!unlocked && level.completedLessons > 0)) ...[
                  const SizedBox(height: 6),
                  Text(
                    l10n.levelCounts(
                      level.completedLessons,
                      level.totalLessons,
                      level.passedExams,
                      level.totalExams,
                    ),
                    style: textTheme.bodySmall?.copyWith(
                      color: unlocked ? AppColors.primary : AppColors.locked,
                      fontWeight: unlocked ? FontWeight.w700 : null,
                    ),
                  ),
                ],
                if (!unlocked) ...[
                  const SizedBox(height: 4),
                  Text(
                    l10n.levelUnlocksAfterPrevious,
                    style: textTheme.bodySmall?.copyWith(
                      color: AppColors.locked,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _exams(BuildContext context) {
    final level = stop.level;
    final l10n = context.l10n;
    // نفس قاعدة «تعلّم»: الامتحانات تتفتح بعد دروس المستوى الكل.
    final open = level.isUnlocked && (level.awaitingExams || level.isPassed);
    return AppCard(
      tone: level.isPassed
          ? CardTone.gold
          : open
          ? CardTone.white
          : CardTone.locked,
      padding: const EdgeInsets.all(14),
      child: _titled(
        context,
        l10n.journeyExams(GermanText.isolate(level.code)),
        l10n.examsPassedOf(level.passedExams, level.totalExams),
        muted: !open,
        trailing: open ? null : _lock(context),
      ),
    );
  }
}
