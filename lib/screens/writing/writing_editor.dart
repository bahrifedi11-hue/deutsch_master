import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/writing.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';
import '../../widgets/step_layout.dart';
import 'writing_exercises.dart';
import 'writing_list_screen.dart';

/// وقت المهمّة: يبدا كي يحبّ الطالب، وكي يوفى ينبّه وما يسكّرش (تدريب).
/// يتحسب من الساعة، فالخروج من التطبيق ما يوقفوش.
class WritingTimer extends ChangeNotifier {
  /// في التستات تتعوّض بساعة وهمية.
  static DateTime Function() clock = DateTime.now;

  Timer? _ticker;
  DateTime? _end;

  bool get started => _end != null;

  Duration get left {
    final left = _end?.difference(clock()) ?? Duration.zero;
    return left.isNegative ? Duration.zero : left;
  }

  bool get isOver => started && left == Duration.zero;

  void start(Duration duration) {
    _end = clock().add(duration);
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
      if (isOver) _ticker?.cancel();
      notifyListeners();
    });
    notifyListeners();
  }

  void stop() {
    _ticker?.cancel();
    _end = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }
}

/// الكتابة: المطلوب، الوقت، خانة النص بعدّاد الكلمات، وقائمة التثبّت.
/// المسودّة تتحفظ وحدها.
class WritingEditor extends StatefulWidget {
  const WritingEditor({
    super.key,
    required this.part,
    required this.unit,
    required this.timer,
    required this.onDone,
  });

  final WritingPart part;
  final WritingUnit unit;
  final WritingTimer timer;
  final ValueChanged<String> onDone;

  @override
  State<WritingEditor> createState() => _WritingEditorState();
}

class _WritingEditorState extends State<WritingEditor> {
  late final ProgressController _progress;
  TextEditingController? _text;
  Timer? _save;
  final _ticked = <int>{};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_text != null) return;
    _progress = ProgressScope.of(context);
    _text = TextEditingController(text: _progress.writingDraft(widget.unit));
  }

  @override
  void dispose() {
    // تبديل ما تحفظش بعد (الطالب خرج في الحين).
    if (_save?.isActive ?? false) {
      _save!.cancel();
      _saveNow();
    }
    _text?.dispose();
    super.dispose();
  }

  void _saveNow() =>
      _progress.saveWritingDraft(widget.unit, _text!.text).ignore();

  void _changed(String _) {
    _save?.cancel();
    _save = Timer(const Duration(seconds: 1), _saveNow);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final part = widget.part;
    final words = countWords(_text!.text);
    final enough = words >= part.requiredWords;
    final target = part.minWords == part.maxWords
        ? '${part.maxWords}'
        : '${part.minWords}–${part.maxWords}';
    final checks = [
      for (final p in widget.unit.points) l10n.writingCheckPoint(p.translation),
      ...part.checklist,
    ];
    return StepLayout(
      header: '${l10n.writingStepWrite} · ${writingTarget(context, part)}',
      bottom: StepButton(
        key: const ValueKey('writing-finish'),
        label: l10n.writingFinish,
        onPressed: enough
            ? () {
                FocusScope.of(context).unfocus();
                widget.onDone(_text!.text.trim());
              }
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          WritingTaskCard(unit: widget.unit),
          _TimerRow(timer: widget.timer, minutes: part.minutes),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('writing-text'),
            controller: _text,
            onChanged: _changed,
            // بلا قائمة لصق: الطالب يكتب وحدو، أما التحديد باش يصلّح يقعد.
            contextMenuBuilder: null,
            autocorrect: false,
            enableSuggestions: false,
            textCapitalization: TextCapitalization.sentences,
            maxLength: writingMaxText,
            buildCounter: (
              _, {
              required currentLength,
              required isFocused,
              required maxLength,
            }) => null,
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.multiline,
            minLines: 8,
            maxLines: null,
            style: textTheme.bodyLarge?.copyWith(height: 1.5),
            decoration: InputDecoration(
              hintText: l10n.writingEditorHint,
              hintTextDirection: Directionality.of(context),
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(borderRadius: AppRadius.buttonAll),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '$words / $target',
                key: const ValueKey('writing-count'),
                textDirection: TextDirection.ltr,
                style: textTheme.titleMedium?.copyWith(
                  color: words >= part.minWords ? AppColors.reward : null,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: AppProgressBar(value: min(1, words / part.minWords)),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            enough
                ? l10n.writingDraftSaved
                : l10n.writingTooShort(
                    l10n.countWordsOblique(part.requiredWords),
                  ),
            style: textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CardTitle(icon: Icons.checklist, title: l10n.writingChecklist),
                const SizedBox(height: 6),
                for (final (i, check) in checks.indexed)
                  CheckboxListTile(
                    key: ValueKey('writing-check-$i'),
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: MixedText(check, style: textTheme.bodyMedium),
                    value: _ticked.contains(i),
                    onChanged: (on) => setState(
                      () => on == true ? _ticked.add(i) : _ticked.remove(i),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TimerRow extends StatelessWidget {
  const _TimerRow({required this.timer, required this.minutes});

  final WritingTimer timer;
  final int minutes;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: timer,
      builder: (context, _) {
        if (!timer.started) {
          return OutlinedButton.icon(
            key: const ValueKey('writing-timer-start'),
            onPressed: () => timer.start(Duration(minutes: minutes)),
            icon: const Icon(Icons.timer_outlined),
            label: Text(
              l10n.writingTimerStart(l10n.countMinutes(minutes)),
              textAlign: TextAlign.center,
            ),
          );
        }
        if (timer.isOver) {
          return AppCard(
            key: const ValueKey('writing-timer-over'),
            tone: CardTone.red,
            child: Text(l10n.writingTimerDone, style: textTheme.bodyMedium),
          );
        }
        // تتقرّب للفوق: 15:00 تبان كي يبدا.
        final seconds = (timer.left.inMilliseconds / 1000).ceil();
        String two(int n) => '$n'.padLeft(2, '0');
        return AppCard(
          tone: CardTone.dark,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              const Icon(Icons.timer_outlined),
              const SizedBox(width: 10),
              Expanded(child: Text(l10n.writingTimerLeft)),
              Text(
                '${two(seconds ~/ 60)}:${two(seconds % 60)}',
                key: const ValueKey('writing-timer'),
                textDirection: TextDirection.ltr,
                style: textTheme.titleLarge?.copyWith(
                  color: AppColors.rewardOnDark,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
