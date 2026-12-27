// فحص محتوى B1 وB2 وC1 بالثلاث لغات (`support/content_audit.dart`): ما فماش
// غلطة أكيدة. الحاجات اللي يراجعها إنسان في `docs/content_audit.md`.
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/content/content_walker.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/content_audit.dart';

LevelDefinition _level(String code) =>
    Course.levels.firstWhere((l) => l.code == code);

/// درس واحد من B1 فيه غلطات مزروعة.
LevelDefinition _planted({List<Exercise>? exercises, List<Word>? words}) {
  final l = _level('B1').lessons.first;
  return LevelDefinition(
    code: 'B1',
    title: 'x',
    description: 'x',
    targetWeeks: 1,
    lessons: [
      Lesson(
        id: l.id,
        levelCode: l.levelCode,
        title: l.title,
        titleGerman: l.titleGerman,
        sections: l.sections,
        examples: l.examples,
        exercises: exercises ?? l.exercises,
        quiz: l.quiz,
        support: l.support,
        words: words ?? l.words,
      ),
    ],
  );
}

Set<String> _errors(List<Finding> findings) => {
  for (final f in findings)
    if (f.severity == Severity.error) f.kind,
};

void main() {
  final french = readTranslations(AppLanguage.french);
  final english = readTranslations(AppLanguage.english);
  final nouns = NounTable(Course.levels);
  final known = knownSentences(Course.levels);

  for (final code in ['B1', 'B2', 'C1']) {
    test('$code: ما فماش غلطة أكيدة', () {
      final findings = auditLevel(
        _level(code),
        french: french,
        english: english,
        nouns: nouns,
        known: known,
      );
      expect(findings.where((f) => f.severity == Severity.error), isEmpty);
    });
  }

  test('ما فماش تمرين يتعاود بين الدروس', () {
    final levels = [
      for (final c in ['B1', 'B2', 'C1']) _level(c),
    ];
    expect(
      auditDuplicates(levels).where((f) => f.severity == Severity.error),
      isEmpty,
    );
  });

  group('الفاحص يشدّ الغلطة المزروعة', () {
    test('درس ناقص', () {
      expect(_errors(auditStructure(_planted(exercises: const []))), {
        'structure',
      });
    });

    test('ترجمة ناقصة ولا فارغة ولا «Traduction en cours»', () {
      final level = _planted();
      for (final (value, kind) in [
        (null, 'missing'),
        ('', 'missing'),
        ('Traduction en cours', 'placeholder'),
        ('نص عربي', 'arabic-left'),
      ]) {
        final keys = french.entries.keys;
        final key = keys.firstWhere(
          (k) => k == '${level.lessons.first.id}/title',
        );
        final entries = {...french.entries};
        if (value == null) {
          entries.remove(key);
        } else {
          entries[key] = TranslatedText(value, entries[key]!.sourceHash);
        }
        expect(
          _errors(
            auditTranslations(
              level,
              AppLanguage.french,
              ContentTranslations(entries),
              english,
            ),
          ),
          contains(kind),
          reason: '$value',
        );
      }
    });

    test('زوز خيارات كيف كيف، وترتيب بكلمات أخرى', () {
      final errors = _errors(
        auditAnswers(
          _planted(
            exercises: const [
              FillBlankExercise(
                sentence: 'Ich ___ da.',
                translation: 'x',
                answer: 'bin',
                distractors: ['bin', 'ist'],
              ),
              WordOrderExercise(
                sentence: 'Er kommt heute.',
                translation: 'x',
                alsoCorrect: ['Heute kommt sie.'],
              ),
            ],
          ),
        ),
      );
      expect(errors, containsAll(['same-option', 'other-order']));
    });

    test('اسم بحرف صغير، وأداة غالطة', () {
      final errors = _errors(
        auditWords(
          _planted(
            words: const [
              Word.noun(Article.der, 'Zeitung', 'Zeitungen', 'جريدة', 'x', 'x'),
              Word.noun(Article.das, 'haus', 'Häuser', 'بيت', 'x', 'x'),
            ],
          ),
        ),
      );
      expect(errors, {'article', 'capital'});
    });

    test('الترجمة تتطبّق على النصوص اللي يفحصهم', () {
      final translated = ContentWalker((k, v) => french.lookup(k, v) ?? v)
          .level(_level('B1'));
      expect(translated.lessons.first.title, isNot(contains('الماضي')));
    });
  });
}
