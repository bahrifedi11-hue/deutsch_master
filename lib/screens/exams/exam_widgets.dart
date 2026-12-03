import 'package:material_ui/material_ui.dart';

import '../../models/exam.dart';
import '../../theme/app_colors.dart';
import '../../widgets/german_text.dart';

/// مدّة القسم بالدقائق (والثواني كان فما).
String examDurationLabel(Duration d) {
  final minutes = d.inMinutes;
  final seconds = d.inSeconds % 60;
  if (seconds == 0) return '$minutes دقيقة';
  if (minutes == 0) return '$seconds ثانية';
  return '$minutes دقيقة و$seconds ثانية';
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
      ChoiceQuestion(:final question) => question,
    };

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GermanText('$number. $text', style: textTheme.titleMedium),
        const SizedBox(height: 10),
        switch (q) {
          TrueFalseQuestion() => Row(
            textDirection: TextDirection.ltr,
            children: [
              for (final value in [true, false]) ...[
                Expanded(
                  child: _AnswerTile(
                    key: ValueKey('${q.id}-$value'),
                    label: value ? 'Richtig' : 'Falsch',
                    caption: value ? 'صحيح' : 'خطأ',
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
      color: selected ? AppColors.primarySoft : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? AppColors.primary : AppColors.divider,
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
                      ? AppColors.primary
                      : AppColors.primarySoft,
                  child: Text(
                    letter!,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : AppColors.primary,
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
    required this.isPlaying,
    required this.onPlay,
  });

  final int playsLeft;
  final bool isPlaying;

  /// null كان ما يجمش يشغّل توّا (تسجيل آخر يخدم، ولا كمّل المرّات).
  final VoidCallback? onPlay;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final label = isPlaying
        ? 'جارٍ التشغيل…'
        : playsLeft == 0
        ? 'استمعت إليه مرتين'
        : 'استمع';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.secondarySoft,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilledButton.icon(
                onPressed: onPlay,
                icon: Icon(isPlaying ? Icons.graphic_eq : Icons.volume_up),
                label: Text(label, overflow: TextOverflow.ellipsis),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            'المتبقي: $playsLeft',
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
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
                  color: AppColors.secondary,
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

/// مهمة كتابة: المطلوب + خانة كتابة + عدّاد كلمات.
class WritingTaskView extends StatelessWidget {
  const WritingTaskView({
    super.key,
    required this.task,
    required this.controller,
  });

  final WritingTask task;
  final TextEditingController controller;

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
        Card(
          child: Padding(
            padding: const EdgeInsets.all(14),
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
        ),
        const SizedBox(height: 12),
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
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
          ),
        ),
        const SizedBox(height: 6),
        ValueListenableBuilder(
          valueListenable: controller,
          builder: (context, value, _) => Text(
            'عدد الكلمات: ${countWords(value.text)} (المطلوب نحو '
            '${task.targetWords} كلمة)',
            style: textTheme.bodySmall,
          ),
        ),
      ],
    );
  }
}
