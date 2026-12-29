import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/exam.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/german_text.dart';

/// مدّة القسم بالدقائق (والثواني كان فما).
String examDurationLabel(AppLocalizations l10n, Duration d) {
  final minutes = d.inMinutes;
  final seconds = d.inSeconds % 60;
  if (seconds == 0) return l10n.countMinutes(minutes);
  if (minutes == 0) return l10n.countSeconds(seconds);
  return l10n.durationMinutesSeconds(
    l10n.countMinutes(minutes),
    l10n.countSeconds(seconds),
  );
}

/// عنوان جزء من القسم (مثلاً «Teil 1») مع التعليمات بالعربية.
class ExamPartHeader extends StatelessWidget {
  const ExamPartHeader({
    super.key,
    required this.title,
    required this.instruction,
  });

  final String title;
  final String instruction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: 8, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GermanText(
            title,
            style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          MixedText(instruction, style: textTheme.bodyMedium),
        ],
      ),
    );
  }
}

/// سؤال (صحيح/خطأ ولا اختيار) مع رقمو.
class ExamQuestionView extends StatelessWidget {
  const ExamQuestionView({
    super.key,
    required this.number,
    required this.question,
    this.optionOrder,
    required this.selected,
    required this.onChanged,
  });

  final int number;
  final ExamQuestion question;

  /// ترتيب العرض: أرقام الخيارات الأصلية (null = بالترتيب الأصلي). الجواب
  /// المختار يقعد رقم الخيار الأصلي.
  final List<int>? optionOrder;
  final Object? selected;
  final ValueChanged<Object>? onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final q = question;
    final text = switch (q) {
      TrueFalseQuestion(:final statement) => statement,
      ChoiceQuestion(:final question) ||
      LetterQuestion(:final question) ||
      TextQuestion(:final question) => question,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GermanText('$number. $text', style: textTheme.titleMedium),
        const SizedBox(height: 10),
        switch (q) {
          LetterQuestion(:final letters) => _LetterRow(
            id: q.id,
            letters: letters,
            selected: selected,
            onChanged: onChanged,
          ),
          TextQuestion() => _ShortAnswer(
            key: ValueKey('${q.id}-text'),
            id: q.id,
            initial: selected is String ? selected! as String : '',
            onChanged: onChanged,
          ),
          TrueFalseQuestion() => Row(
            textDirection: TextDirection.ltr,
            children: [
              for (final value in [true, false]) ...[
                Expanded(
                  child: _AnswerTile(
                    key: ValueKey('${q.id}-$value'),
                    label: value ? 'Richtig' : 'Falsch',
                    caption: value
                        ? context.l10n.trueLabel
                        : context.l10n.falseLabel,
                    selected: selected == value,
                    onTap: onChanged == null ? null : () => onChanged!(value),
                  ),
                ),
                if (value) const SizedBox(width: 10),
              ],
            ],
          ),
          ChoiceQuestion(:final options) => Column(
            children: [
              for (final (i, o)
                  in (optionOrder ??
                          [for (var k = 0; k < options.length; k++) k])
                      .indexed) ...[
                _AnswerTile(
                  key: ValueKey('${q.id}-$o'),
                  letter: String.fromCharCode(0x61 + i),
                  label: options[o],
                  selected: selected == o,
                  onTap: onChanged == null ? null : () => onChanged!(o),
                ),
                const SizedBox(height: 8),
              ],
            ],
          ),
        },
      ],
    );
  }
}

/// حروف المطابقة، بترتيب ثابت من اليسار.
class _LetterRow extends StatelessWidget {
  const _LetterRow({
    required this.id,
    required this.letters,
    required this.selected,
    required this.onChanged,
  });

  final String id;
  final String letters;
  final Object? selected;
  final ValueChanged<Object>? onChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Wrap(
      textDirection: TextDirection.ltr,
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final letter in letters.split(''))
          Semantics(
            selected: selected == letter,
            button: true,
            child: Material(
              color: selected == letter
                  ? AppColors.selected
                  : AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: selected == letter
                      ? AppColors.selected
                      : AppColors.divider,
                  width: 1.5,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                key: ValueKey('$id-$letter'),
                onTap: onChanged == null ? null : () => onChanged!(letter),
                child: SizedBox(
                  width: 48,
                  height: 48,
                  child: Center(
                    child: Text(
                      letter == 'x' ? 'X' : letter,
                      style: textTheme.titleMedium?.copyWith(
                        color: selected == letter ? AppColors.white : null,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// خانة جواب قصير، بلا نسخ ولا لصق.
class _ShortAnswer extends StatelessWidget {
  const _ShortAnswer({
    super.key,
    required this.id,
    required this.initial,
    required this.onChanged,
  });

  final String id;
  final String initial;
  final ValueChanged<Object>? onChanged;

  @override
  Widget build(BuildContext context) => TextFormField(
    key: ValueKey('$id-field'),
    initialValue: initial,
    enableInteractiveSelection: false,
    autocorrect: false,
    enableSuggestions: false,
    textDirection: TextDirection.ltr,
    onChanged: onChanged,
    decoration: const InputDecoration(
      hintText: 'Antwort',
      hintTextDirection: TextDirection.ltr,
      filled: true,
      fillColor: AppColors.surface,
    ),
  );
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({
    super.key,
    required this.label,
    this.letter,
    this.caption,
    required this.selected,
    this.onTap,
  });

  final String label;
  final String? letter;
  final String? caption;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: selected ? AppColors.selectedSoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? AppColors.selected : AppColors.divider,
          width: 1.5,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            // الخيارات ألمانية: من اليسار لليمين كيف ورقة الامتحان.
            textDirection: TextDirection.ltr,
            mainAxisAlignment: letter == null
                ? MainAxisAlignment.center
                : MainAxisAlignment.start,
            children: [
              if (letter != null) ...[
                CircleAvatar(
                  radius: 13,
                  backgroundColor: selected
                      ? AppColors.selected
                      : AppColors.neutralGray,
                  child: Text(
                    letter!,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: selected ? AppColors.white : AppColors.black,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(child: GermanText(label, style: textTheme.bodyLarge)),
              ] else
                Flexible(
                  child: Column(
                    children: [
                      GermanText(label, style: textTheme.titleMedium),
                      if (caption != null)
                        Text(caption!, style: textTheme.bodySmall),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// زرّ تشغيل تسجيل الاستماع مع عدد المرّات المتبقية.
class ListeningPlayer extends StatelessWidget {
  const ListeningPlayer({
    super.key,
    required this.playsLeft,
    this.maxPlays = 2,
    required this.isPlaying,
    required this.onPlay,
  });

  final int playsLeft;

  /// قدّاش مرّة يتسمع التسجيل في المجموع.
  final int maxPlays;
  final bool isPlaying;

  /// null كان ما يجمش يشغّل توّا (تسجيل آخر يخدم، ولا كمّل المرّات).
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final label = isPlaying
        ? context.l10n.playing
        : playsLeft == 0
        ? (maxPlays == 1 ? context.l10n.playedOnce : context.l10n.playedTwice)
        : context.l10n.speakListen;
    // مشغّل الصوت: الزرّ أسود، وأحمر وقت التشغيل؛ المرّات الباقية نقاط
    // ذهبية.
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppRadius.tileAll,
        border: Border.all(color: AppColors.divider),
        boxShadow: AppShadows.card,
      ),
      // على شاشة صغيرة، المرّات الباقية تنزل تحت الزرّ.
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        runSpacing: 8,
        children: [
          FilledButton.icon(
            onPressed: onPlay,
            style: FilledButton.styleFrom(
              backgroundColor: isPlaying ? AppColors.red : AppColors.black,
              foregroundColor: AppColors.white,
              disabledBackgroundColor: isPlaying
                  ? AppColors.red
                  : AppColors.neutralGray,
              disabledForegroundColor: isPlaying
                  ? AppColors.white
                  : AppColors.textGray,
            ),
            icon: Icon(isPlaying ? Icons.graphic_eq : Icons.play_arrow),
            label: Text(label),
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (var i = 0; i < maxPlays; i++)
                Container(
                  width: 10,
                  height: 10,
                  margin: const EdgeInsetsDirectional.only(end: 4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: i < playsLeft
                        ? AppColors.gold
                        : AppColors.neutralGray,
                  ),
                ),
              const SizedBox(width: 4),
              Text(
                context.l10n.playsLeft(playsLeft),
                style: textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// نص قراءة ألماني داخل بطاقة.
class ReadingTextCard extends StatelessWidget {
  const ReadingTextCard({super.key, required this.text});

  final ReadingText text;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (text.heading != null) ...[
              GermanText(
                text.heading!,
                style: textTheme.titleSmall?.copyWith(
                  color: AppColors.reward,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
            ],
            GermanText(
              text.body,
              style: textTheme.bodyLarge?.copyWith(height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

/// مهمة كتابة: المطلوب + خانة كتابة + عدّاد كلمات، ولا استمارة بخاناتها.
class WritingTaskView extends StatelessWidget {
  const WritingTaskView({
    super.key,
    required this.task,
    required this.controller,
    this.answers = const {},
    this.onField,
  });

  final WritingTask task;
  final TextEditingController controller;

  /// أجوبة الاستمارة، بـ`id` الخانة.
  final Map<String, Object> answers;
  final void Function(String id, Object value)? onField;

  static int countWords(String text) =>
      text.trim().isEmpty ? 0 : text.trim().split(RegExp(r'\s+')).length;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GermanText(
          task.title,
          style: textTheme.titleLarge?.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        MixedText(task.instruction, style: textTheme.bodyMedium),
        const SizedBox(height: 12),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              GermanText(task.prompt, style: textTheme.bodyLarge),
              const SizedBox(height: 8),
              for (final p in task.points)
                GermanText('•  $p', style: textTheme.bodyLarge),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (task.fields.isNotEmpty)
          for (final (i, f) in task.fields.indexed) ...[
            ExamQuestionView(
              number: i + 1,
              question: f,
              selected: answers[f.id],
              onChanged: (v) => onField?.call(f.id, v),
            ),
            const SizedBox(height: 14),
          ]
        else ...[
          TextField(
            key: ValueKey('writing-${task.id}'),
            // ما فماش نسخ ولا لصق (ضدّ الغش).
            enableInteractiveSelection: false,
            controller: controller,
            textDirection: TextDirection.ltr,
            keyboardType: TextInputType.multiline,
            minLines: 6,
            maxLines: 12,
            decoration: InputDecoration(
              hintText: 'Schreiben Sie hier …',
              hintTextDirection: TextDirection.ltr,
              filled: true,
              fillColor: AppColors.surface,
            ),
          ),
          const SizedBox(height: 6),
          ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, _) {
              final count = countWords(value.text);
              // كي يوصل للعدد المطلوب يولّي ذهبي.
              final reached = count >= task.targetWords;
              return Text(
                context.l10n.writingWordCount(
                  count,
                  context.l10n.countWords(task.targetWords),
                ),
                style: textTheme.bodySmall?.copyWith(
                  color: reached ? AppColors.reward : null,
                  fontWeight: reached ? FontWeight.w700 : null,
                ),
              );
            },
          ),
        ],
      ],
    );
  }
}
