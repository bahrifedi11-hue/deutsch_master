// ContentLocalizer: المحتوى بلغة الشرح، من ملفات assets/content/<lang>/.

import 'package:deutsch_master/content/content_localizer.dart';
import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/exercise_keys.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/motivation.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

/// الدرس الأوّل برك مترجم (باش التستات ما تتبدّلش كي الترجمة تتقدّم).
ContentTranslations _french() => alphabetOnlyFrench();

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('ContentLocalizer', () {
    final source = Course.levels;
    final a0 = source.first;
    final alphabet = a0.lessons.first;
    final content = ContentLocalizer(_french())
        .localize(source, practiceExams: ExamCatalog.all);
    final fr = content.levels.first.lessons.first;

    test('الدرس المترجم: الشرح والتمارين والكلمات بالفرنسية', () {
      expect(content.isTranslated(alphabet.id), isTrue);
      expect(fr.id, alphabet.id);
      expect(fr.title, 'L’alphabet et la prononciation');
      expect(fr.titleGerman, alphabet.titleGerman);
      expect(fr.sections.first.body, startsWith('L’allemand s’écrit'));
      expect(fr.examples.first.german, alphabet.examples.first.german);
      expect(fr.examples.first.translation, 'l’eau');
      final mc = fr.exercises.first as MultipleChoiceExercise;
      expect(mc.answer, '[v], comme dans « vin »');
      expect(
        mc.german,
        (alphabet.exercises.first as MultipleChoiceExercise).german,
      );
      final water = fr.words.firstWhere((w) => w.german == 'Wasser');
      expect(water.meaning, 'l’eau');
      expect(water.key, 'das Wasser');
      expect(water.article, alphabet.words[1].article);
    });

    test('ما يبقى حتى نص عربي في الدرس المترجم', () {
      final strings = courseStrings([
        LevelDefinition(
          code: 'X',
          title: '',
          description: '',
          targetWeeks: 1,
          lessons: [fr],
        ),
      ]);
      expect(strings, isEmpty, reason: strings.keys.take(3).join(', '));
    });

    test('الدرس والامتحان الناقصين يتسجّلو ويقعدو بلغة المصدر', () {
      final greetings = a0.lessons[1];
      expect(content.isTranslated(greetings.id), isFalse);
      expect(content.levels.first.lessons[1].title, greetings.title);
      final exam = a0.levelExams.first;
      expect(content.isTranslated(exam.id), isFalse);
      expect(content.isTranslated('goethe-a1-01'), isFalse);
      expect(content.practiceExams['goethe-a1-01'], isNotNull);
      // الهيكل نفسو: نفس عدد الدروس والامتحانات والنصوص.
      for (var i = 0; i < source.length; i++) {
        expect(content.levels[i].lessons, hasLength(source[i].lessons.length));
        expect(
          content.levels[i].levelExams,
          hasLength(source[i].levelExams.length),
        );
        expect(
          content.levels[i].readings,
          hasLength(source[i].readings.length),
        );
      }
    });

    test('ترجمة قديمة (النص العربي تبدّل) = ناقصة', () {
      final entries = {..._french().entries};
      final key = '${alphabet.id}/title';
      entries[key] = TranslatedText('Ancien titre', sourceHash('نص قديم'));
      final stale = ContentLocalizer(ContentTranslations(entries))
          .localize(source);
      expect(stale.isTranslated(alphabet.id), isFalse);
      expect(stale.levels.first.lessons.first.title, alphabet.title);
    });

    test('مفاتيح التمارين (الدفتر وXP) نفسها في كل لغة', () {
      ExerciseKeys.register(source);
      ExerciseKeys.register(content.levels);
      for (final (i, e) in alphabet.quiz.indexed) {
        expect(exerciseKey(fr.quiz[i]), exerciseKey(e));
      }
      expect(exerciseKey(fr.support.last), '${alphabet.id}/support/14');
    });

    test('تمارين المفردات بالفرنسية: القوالب من ARB والمعاني مترجمة', () {
      final l10n = lookupAppLocalizations(const Locale('fr'));
      final all = [
        ...VocabularyExercises.practice(fr, l10n),
        for (var a = 0; a < 3; a++) ...VocabularyExercises.quiz(fr, a, l10n),
      ];
      final arabic = RegExp('[\u0600-\u06FF]');
      for (final e in all) {
        final json = exerciseToJson(e).toString();
        expect(arabic.hasMatch(json), isFalse, reason: json);
      }
      expect(
        all.map((e) => exerciseToJson(e)['prompt']),
        containsAll([l10n.vocabMeaningPrompt, l10n.vocabArticlePrompt]),
      );
      // نفس المفاتيح بالعربية والفرنسية (الدفتر وXP).
      final ar = VocabularyExercises.practice(alphabet, arL10n);
      expect(
        [
          for (final e in VocabularyExercises.practice(fr, l10n))
            exerciseKey(e),
        ],
        [for (final e in ar) exerciseKey(e)],
      );
    });

    test('بلا ترجمة: الكل ناقص، والمحتوى كيف ما هو', () {
      final none = const ContentLocalizer(ContentTranslations.empty)
          .localize(source);
      expect(none.isTranslated(alphabet.id), isFalse);
      expect(none.levels.first.title, a0.title);
    });
  });

  group('ProgressController بلغة الشرح', () {
    setUp(useAlphabetOnlyFrench);

    test('العربية: المحتوى من الكود كيف ما هو', () async {
      final c = await makeController();
      expect(c.levelDefinitions.first.lessons.first.title, 'الحروف والنطق');
      expect(c.isTranslated('a0-02-greetings'), isTrue);
    });

    test('الفرنسية (وضع المطوّر): المحتوى يتبدّل ويرجع', () async {
      useOpenLanguages({AppLanguage.arabic});
      final c = await makeController();
      c.developerMode = true;
      await c.setLanguage(AppLanguage.french);
      final lesson = c.levelDefinitions.first.lessons.first;
      expect(lesson.title, 'L’alphabet et la prononciation');
      expect(c.isTranslated('a0-01-alphabet'), isTrue);
      expect(c.isTranslated('a0-02-greetings'), isFalse);
      final exam = ExamCatalog.all.first;
      // الامتحان التدريبي ما تترجمش: يقعد هو نفسو (والواجهة تقفلو).
      expect(c.isTranslated(exam.id), isFalse);
      expect(c.localizedExam(exam), same(exam));

      // كي يتطفى وضع المطوّر، الفرنسية ما تتستعملش: العربية ترجع.
      c.developerMode = false;
      await c.refreshContent();
      expect(c.levelDefinitions.first.lessons.first.title, 'الحروف والنطق');
      expect(c.isTranslated('a0-02-greetings'), isTrue);
    });

    test('آخر اختيار يربح كي اللغة تتبدّل بسرعة', () async {
      final c = await makeController();
      c.developerMode = true;
      final french = c.setLanguage(AppLanguage.french);
      final arabic = c.setLanguage(AppLanguage.arabic);
      await Future.wait([french, arabic]);
      expect(c.language, AppLanguage.arabic);
      expect(c.levelDefinitions.first.lessons.first.title, 'الحروف والنطق');
    });

    test('ترجمة ما تحمّلتش: الدروس تتقفل وما يطيحش', () async {
      final old = ProgressController.loadContent;
      ProgressController.loadContent = (_) async => throw Exception('x');
      addTearDown(() => ProgressController.loadContent = old);
      final c = await makeController();
      c.developerMode = true;
      await c.setLanguage(AppLanguage.french);
      expect(c.isTranslated('a0-01-alphabet'), isFalse);
      expect(c.levelDefinitions.first.lessons.first.title, 'الحروف والنطق');
    });
  });

  // بالترجمة الحقيقية (assets/content/fr): A0 مترجم كامل.
  test('A0 بالفرنسية: الدروس والامتحانات الشاملة الكل تتفتح', () async {
    useUntranslatedA2();
    final c = await makeController();
    c.developerMode = true;
    await c.setLanguage(AppLanguage.french);
    final a0 = c.levelDefinitions.first;
    for (final l in a0.lessons) {
      expect(c.isTranslated(l.id), isTrue, reason: l.id);
    }
    for (final e in a0.levelExams) {
      expect(c.isTranslated(e.id), isTrue, reason: e.id);
      final grammar = c.localizedExam(e).sections.whereType<GrammarSection>();
      expect(grammar.first.parts.first.instruction, startsWith('Choisis'));
    }
    expect(a0.readings.first.titleTranslation, 'La maison');
    expect(a0.title, 'Les débuts');
    // مستوى عناوينو برك مترجمة (A2 هنا): المحتوى يقعد مقفول.
    final a2 = c.levelDefinitions[2];
    expect(a2.title, 'Élémentaire');
    expect(a2.lessons.first.title, 'Le datif : les articles');
    expect(
      a2.lessons.first.sections.first.title,
      Course.levels[2].lessons.first.sections.first.title,
    );
    expect(c.isTranslated(a2.lessons.first.id), isFalse);
    c.developerMode = false;
  });
}
