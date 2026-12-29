import '../l10n/generated/app_localizations.dart';
import '../models/exam.dart';
import '../models/placement.dart';
import 'course.dart';

/// أسئلة اختبار تحديد المستوى، من محتوى المستويات الموجودة: القواعد والقراءة
/// والاستماع من الامتحانات الشاملة، والمفردات من كلمات المستوى. تعليمة
/// أسئلة المفردات بلغة الشرح ([l10n]).
List<PlacementItem> placementBank(
  AppLocalizations l10n, [
  List<LevelDefinition> levels = Course.levels,
]) => [
  for (final level in placementLevels(levels)) ..._levelItems(level, l10n),
];

/// المستويات اللي عندها امتحانات شاملة (منها تتولّد الأسئلة).
List<LevelDefinition> placementLevels([
  List<LevelDefinition> levels = Course.levels,
]) => [
  for (final l in levels)
    if (l.levelExams.isNotEmpty && l.words.isNotEmpty) l,
];

/// قسم Grammatik & Wortschatz فيه جزئين: «Teil 1 · Grammatik» و«Teil 2 ·
/// Wortschatz». المهارة تتحدّد من عنوان الجزء (التستات تتثبّت إلّي كل جزء
/// عندو وحدة من الزوز).
PlacementSkill grammarPartSkill(String title) =>
    title.contains(PlacementSkill.wortschatz.germanName)
    ? PlacementSkill.wortschatz
    : PlacementSkill.grammatik;

/// نص القراءة الطويل برشا ما يصلحش لاختبار قصير.
const _maxReadingWords = 130;

const _trueFalse = ['richtig', 'falsch'];

List<PlacementItem> _levelItems(LevelDefinition level, AppLocalizations l10n) {
  final code = level.code;
  final items = <PlacementItem>[];

  (String, List<String>, int) parts(ExamQuestion q) => switch (q) {
    ChoiceQuestion(:final question, :final options, :final answer) => (
      question,
      options,
      answer,
    ),
    TrueFalseQuestion(:final statement, :final answer) => (
      statement,
      _trueFalse,
      answer ? 0 : 1,
    ),
    // في الامتحانات التدريبية برك.
    LetterQuestion() || TextQuestion() => throw ArgumentError(q.id),
  };

  for (final exam in level.levelExams) {
    for (final section in exam.sections) {
      switch (section) {
        case GrammarSection(parts: final ps):
          for (final part in ps) {
            final skill = grammarPartSkill(part.title);
            for (final q in part.questions) {
              final (prompt, options, answer) = parts(q);
              items.add(
                PlacementItem(
                  id: '${exam.id}.${q.id}',
                  levelCode: code,
                  skill: skill,
                  instruction: part.instruction,
                  prompt: prompt,
                  options: options,
                  answer: answer,
                ),
              );
            }
          }
        case ReadingSection(parts: final ps):
          for (final part in ps) {
            final text = [
              for (final t in part.texts)
                t.heading == null ? t.body : '${t.heading}\n${t.body}',
            ].join('\n\n');
            if (text.split(RegExp(r'\s+')).length > _maxReadingWords) continue;
            for (final q in part.questions) {
              final (prompt, options, answer) = parts(q);
              items.add(
                PlacementItem(
                  id: '${exam.id}.${q.id}',
                  levelCode: code,
                  skill: PlacementSkill.lesen,
                  instruction: part.instruction,
                  prompt: prompt,
                  options: options,
                  answer: answer,
                  text: text,
                ),
              );
            }
          }
        case ListeningSection(parts: final ps):
          for (final part in ps) {
            for (final item in part.items) {
              final (prompt, options, answer) = parts(item.question);
              items.add(
                PlacementItem(
                  id: '${exam.id}.${item.question.id}',
                  levelCode: code,
                  skill: PlacementSkill.hoeren,
                  instruction: part.instruction,
                  prompt: prompt,
                  options: options,
                  answer: answer,
                  listening: item.lines,
                ),
              );
            }
          }
        case WritingSection() || SpeakingSection():
          break;
      }
    }
  }

  // المفردات: معنى الكلمة بالعربي من ثلاث خيارات (الخيارات الغالطة معاني
  // كلمات أخرى من نفس المستوى، ثابتة).
  final words = level.words;
  for (var i = 0; i < words.length; i++) {
    final word = words[i];
    final wrong = <String>[];
    for (final step in [7, 13, 19, 29, 31]) {
      final other = words[(i + step) % words.length].meaning;
      if (other != word.meaning && !wrong.contains(other)) wrong.add(other);
      if (wrong.length == 2) break;
    }
    final answer = i % 3;
    final options = [...wrong]..insert(answer, word.meaning);
    items.add(
      PlacementItem(
        id: '$code.word.${word.key}',
        levelCode: code,
        skill: PlacementSkill.wortschatz,
        instruction: l10n.placementChooseMeaning,
        prompt: word.display,
        options: options,
        optionsAreGerman: false,
        answer: answer,
      ),
    );
  }
  return items;
}
