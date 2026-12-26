import 'dart:math';

import '../l10n/generated/app_localizations.dart';
import '../l10n/labels.dart';
import '../models/exercise.dart';
import '../models/exercise_key.dart';
import '../models/lesson.dart';
import '../models/word.dart';

/// يولّد تمارين المفردات من كلمات الدرس: المعنى، الأداة، الجمع، الكتابة،
/// والسماع. كل تمرين [Exercise.topic] متاعو هو [Word.key]، باش الكلمات
/// الغالطة في الاختبار ترجع في تمارين الدعم.
///
/// التوليد ثابت (نفس الدرس ونفس المحاولة = نفس التمارين)، والتستات تعتمد
/// عليه. نصوص الأسئلة والتفسير من ARB بلغة الشرح ([l10n])، والمعاني من
/// الكلمات (مترجمة كان الدرس مترجم).
abstract final class VocabularyExercises {
  /// عدد تمارين التعلّم بعد قائمة الكلمات.
  static const practiceCount = 15;

  /// عدد أسئلة اختبار المفردات.
  static const quizCount = 10;

  /// أقل عدد تمارين دعم بين محاولتين.
  static const minSupport = 5;

  /// تمارين التعلّم، بالتفسير.
  static List<Exercise> practice(Lesson lesson, AppLocalizations l10n) {
    final random = Random(_seed(lesson.id));
    final words = [...lesson.words]..shuffle(random);
    return [
      for (var i = 0; i < min(practiceCount, words.length); i++)
        _build(
          l10n,
          lesson,
          words[i],
          _Kind.values[i % _Kind.values.length],
          random,
          explain: true,
        ),
    ];
  }

  /// اختبار المفردات رقم [attempt] (من 0): كل محاولة كلمات وأنواع مختلفة.
  static List<Exercise> quiz(
    Lesson lesson,
    int attempt,
    AppLocalizations l10n,
  ) {
    final random = Random(_seed(lesson.id) + 7919 * (attempt + 1));
    final words = [...lesson.words]..shuffle(random);
    return [
      for (var i = 0; i < min(quizCount, words.length); i++)
        _build(
          l10n,
          lesson,
          words[i],
          _Kind.values[random.nextInt(_Kind.values.length)],
          random,
          explain: false,
        ),
    ];
  }

  /// تمارين دعم على الكلمات [wordKeys] (اللي غلط فيها)، زوز لكل كلمة،
  /// بالتفسير. كان قلال، تتكمّل بكلمات أخرى من الدرس.
  static List<Exercise> support(
    Lesson lesson,
    List<String> wordKeys,
    AppLocalizations l10n,
  ) {
    final random = Random(_seed(lesson.id) + wordKeys.length);
    final weak = [
      for (final w in lesson.words)
        if (wordKeys.contains(w.key)) w,
    ];
    final others = [
      for (final w in lesson.words)
        if (!wordKeys.contains(w.key)) w,
    ]..shuffle(random);
    final result = <Exercise>[];
    for (final w in weak) {
      final kinds = [..._Kind.values]..shuffle(random);
      result
        ..add(_build(l10n, lesson, w, kinds[0], random, explain: true))
        ..add(_build(l10n, lesson, w, kinds[1], random, explain: true));
    }
    for (final w in others) {
      if (result.length >= minSupport) break;
      result.add(
        _build(
          l10n,
          lesson,
          w,
          _Kind.values[result.length % 6],
          random,
          explain: true,
        ),
      );
    }
    return result;
  }

  /// كل تمرين ممكن لكل كلمة (كل الأنواع، بلا تفسير)، بمفاتيحهم الثابتة.
  /// يتستعمل لتحويل مفاتيح دفتر الأخطاء القديمة: المفتاح القديم ما يتبدّلش
  /// مع الخيارات الغالطة، فيكفي تمرين واحد لكل كلمة ونوع. المفاتيح القديمة
  /// تتبنات من النص العربي: [l10n] يلزم يكون العربية.
  static List<Exercise> allVariants(Lesson lesson, AppLocalizations l10n) {
    final random = Random(_seed(lesson.id));
    return [
      for (final w in lesson.words)
        for (final kind in _Kind.values)
          _build(l10n, lesson, w, kind, random, explain: false),
    ];
  }

  /// سؤال تحدّي على كلمة: [kind] هو `translate` ولا `meaning` ولا
  /// `plural`، والخيارات الغالطة [wrong] مختارة قبل (`ChallengeCatalog`): في
  /// `meaning` مفاتيح كلمات من الدرس (يتعرض معناها)، وفي البقية الخيارات
  /// بنصّها.
  static Exercise challenge(
    Lesson lesson, {
    required String wordKey,
    required String kind,
    required List<String> wrong,
    required AppLocalizations l10n,
  }) {
    Word word(String key) => lesson.words.firstWhere((w) => w.key == key);
    final k = _Kind.values.firstWhere((k) => k.key == kind);
    return _build(
      l10n,
      lesson,
      word(wordKey),
      k,
      Random(0),
      explain: true,
      wrong: k == _Kind.meaningToArabic
          ? [for (final key in wrong) word(key).meaning]
          : wrong,
    );
  }

  // ── التوليد ──────────────────────────────────────────────────────────

  /// hash ثابت (String.hashCode موش مضمون يبقى نفسو).
  static int _seed(String text) =>
      text.codeUnits.fold(17, (h, c) => (h * 31 + c) & 0x7fffffff);

  static Exercise _build(
    AppLocalizations l10n,
    Lesson lesson,
    Word w,
    _Kind kind,
    Random random, {
    required bool explain,
    List<String>? wrong,
  }) {
    // الأداة والجمع للأسماء برك: البقية ياخذو المعنى.
    var k = kind;
    if (k == _Kind.article && (!w.isNoun || w.pluralOnly || w.feminineToo)) {
      k = _Kind.meaningToArabic;
    }
    if (k == _Kind.plural && !w.hasPlural) k = _Kind.meaningToGerman;
    final e = explain ? _explanation(l10n, w, k) : null;
    final exercise = switch (k) {
      _Kind.meaningToArabic => MultipleChoiceExercise(
        prompt: l10n.vocabMeaningPrompt,
        german: w.display,
        answer: w.meaning,
        distractors:
            wrong ??
            _pick([for (final o in lesson.words) o.meaning], w.meaning, random),
        explanation: e,
        topic: w.key,
      ),
      _Kind.meaningToGerman => MultipleChoiceExercise(
        prompt: l10n.vocabTranslatePrompt(w.meaning),
        answer: w.display,
        distractors:
            wrong ??
            _pick([for (final o in lesson.words) o.display], w.display, random),
        optionsAreGerman: true,
        explanation: e,
        topic: w.key,
      ),
      _Kind.article => MultipleChoiceExercise(
        prompt: l10n.vocabArticlePrompt,
        german: w.german,
        answer: w.article!.name,
        distractors: [
          for (final a in Article.values)
            if (a != w.article) a.name,
        ],
        optionsAreGerman: true,
        explanation: e,
        topic: w.key,
      ),
      _Kind.plural => MultipleChoiceExercise(
        prompt: l10n.vocabPluralPrompt,
        german: w.display,
        answer: w.pluralDisplay!,
        distractors: wrong ?? _wrongPlurals(w, random),
        optionsAreGerman: true,
        explanation: e,
        topic: w.key,
      ),
      _Kind.typing => TypingExercise(
        prompt: w.isNoun
            ? l10n.vocabTypeNounPrompt(w.meaning)
            : l10n.vocabTypePrompt(w.meaning),
        answer: w.german,
        explanation: e,
        topic: w.key,
      ),
      _Kind.listening => ListeningExercise(
        prompt: l10n.vocabListeningPrompt,
        audio: w.display,
        answer: w.display,
        distractors: _pick(
          [for (final o in lesson.words) o.display],
          w.display,
          random,
        ),
        explanation: e,
        topic: w.key,
      ),
    };
    assignExerciseKey(exercise, '${lesson.id}/word/${w.key}/${k.key}');
    return exercise;
  }

  /// خيارين غالطين من [pool]، مختلفين على [answer] وعلى بعضهم.
  ///
  /// الخيارات اللي تتكتب كيف الجواب (كيف [[sie]] و[[Sie]]) تتنحّى، باش ما
  /// يكونش فما جوابين صحاح (خاصة في السماع).
  static List<String> _pick(List<String> pool, String answer, Random random) {
    final same = TypingExercise.normalize(answer);
    final options = {
      for (final o in pool)
        if (TypingExercise.normalize(o) != same) o,
    };
    final list = options.toList()..shuffle(random);
    return list.take(2).toList();
  }

  /// جموع غالطة قريبة من الصحيح (نهايات منتشرة في الألمانية).
  static List<String> _wrongPlurals(Word w, Random random) {
    final s = w.german;
    final candidates = {
      s,
      '${s}e',
      '${s}en',
      '${s}er',
      '${s}s',
      if (s.endsWith('e')) '${s}n',
    }..remove(w.plural);
    final list = candidates.toList()..shuffle(random);
    return [for (final p in list.take(2)) 'die $p'];
  }

  static String _explanation(AppLocalizations l10n, Word w, _Kind kind) {
    final example = l10n.vocabExample(w.example, w.exampleTranslation);
    return switch (kind) {
      _Kind.meaningToArabic ||
      _Kind.meaningToGerman ||
      _Kind.listening => '${l10n.vocabMeans(w.display, w.meaning)}\n$example',
      _Kind.article => l10n.vocabArticleExplanation(
        w.german,
        l10n.articleGender(w.article!),
        w.article!.name,
        w.display,
      ),
      _Kind.plural => l10n.vocabPluralExplanation(w.display, w.pluralDisplay!),
      _Kind.typing =>
        w.isNoun
            ? '${l10n.vocabTypingNounExplanation(w.german, w.display)}\n$example'
            : '${l10n.vocabTypingExplanation(w.german, w.meaning)}\n$example',
    };
  }
}

/// أنواع تمارين المفردات. [key] جزء من مفتاح التمرين المحفوظ: ما يتبدّلش.
enum _Kind {
  meaningToArabic('meaning'),
  article('article'),
  typing('typing'),
  meaningToGerman('translate'),
  plural('plural'),
  listening('listening');

  const _Kind(this.key);

  final String key;
}
