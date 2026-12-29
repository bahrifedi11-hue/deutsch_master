// أسئلة التحدّي (`ChallengeCatalog`): كل سؤال 4 خيارات مختلفة وجواب واحد
// صحيح، من تمارين الدروس برك، مقسّمة على أرباع المستوى، وبالثلاث لغات.
import 'dart:io';

import 'package:deutsch_master/content/content_localizer.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/l10n/generated/app_localizations.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/lesson.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter/widgets.dart' show Locale;
import 'package:flutter_test/flutter_test.dart';

final _arabic = RegExp(r'[\u0600-\u06FF]');

/// بلا ترقيم ولا حروف كبيرة.
String _plain(String s) => s
    .toLowerCase()
    .replaceAll(RegExp(r'[^a-zäöüß ]'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

/// الجمل الألمانية في سؤال (كاملة بالجواب، وبالفراغ).
List<String> _sentences(Exercise e) => switch (e) {
  FillBlankExercise() => [
    e.sentence,
    e.sentence.replaceFirst(FillBlankExercise.blank, e.answer),
  ],
  MultipleChoiceExercise() => [
    ?e.german,
    if (e.optionsAreGerman) e.answer,
    ?e.german?.replaceFirst(FillBlankExercise.blank, e.answer),
  ],
  WordOrderExercise() => [e.sentence],
  TypingExercise() => [e.answer],
  ListeningExercise() => [e.audio],
};

/// نوع الكلمة، من المعنى العربي (الفعل يبدا بـ«ي»).
String _kind(Word w) => w.isNoun
    ? 'noun'
    : w.meaning.startsWith('ي')
    ? 'verb'
    : 'other';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final lessons = {
    for (final level in Course.levels)
      for (final lesson in level.lessons) lesson.id: lesson,
  };

  test('20 مجموعة لكل مستوى، 5 لكل ربع، ومن دروس الربع برك', () {
    expect(ChallengeCatalog.all, hasLength(100));
    expect(ChallengeCatalog.all.map((s) => s.id).toSet(), hasLength(100));
    for (final code in challengeLevels) {
      final sets = ChallengeCatalog.forLevel(code);
      expect(sets, hasLength(20));
      final ids = [
        for (final l in Course.levels.firstWhere((l) => l.code == code).lessons)
          l.id,
      ];
      for (var q = 1; q <= challengeQuarters; q++) {
        final inQuarter = sets.where((s) => s.quarter == q);
        expect(inQuarter, hasLength(challengeSetsPerQuarter));
        final from = challengeQuarterEnd(ids.length, q - 1);
        final quarter = ids.sublist(from, challengeQuarterEnd(ids.length, q));
        for (final s in inQuarter) {
          expect(quarter, containsAll(s.lessonIds), reason: s.id);
        }
        // الربع الكل مغطّى.
        expect({for (final s in inQuarter) ...s.lessonIds}, quarter.toSet());
      }
    }
  });

  test('10 أسئلة: 7 قواعد و3 كلمات، وحتى سؤال ما يتعاود', () {
    final seen = <String>{};
    for (final set in ChallengeCatalog.all) {
      expect(set.items, hasLength(challengeQuestionCount), reason: set.id);
      final words = set.items.keys.where((k) => k.contains('/word/'));
      expect(words, hasLength(3), reason: set.id);
      for (final key in set.items.keys) {
        expect(seen.add(key), isTrue, reason: '$key يتعاود');
      }
    }
  });

  test('ما فماش أسئلة من اختبارات الدروس ولا الامتحانات الشاملة', () {
    final l10n = lookupAppLocalizations(const Locale('ar'));
    for (final code in challengeLevels) {
      final level = Course.levels.firstWhere((l) => l.code == code);
      final banned = {
        for (final lesson in level.lessons)
          for (final q in lesson.quiz)
            for (final s in _sentences(q))
              if (_plain(s).contains(' ')) _plain(s),
        for (final exam in level.levelExams)
          for (final section in exam.sections.whereType<GrammarSection>())
            for (final part in section.parts)
              for (final q in part.questions.whereType<ChoiceQuestion>()) ...[
                _plain(q.question),
                _plain(q.question.replaceFirst('___', q.options[q.answer])),
              ],
      };
      for (final set in ChallengeCatalog.forLevel(code)) {
        for (final key in set.items.keys) {
          expect(key, matches(r'^[a-z0-9-]+/(exercises|support|word)/'));
        }
        final questions = ChallengeCatalog.questions(set, Course.levels, l10n);
        for (final q in questions.where((q) => !q.key.contains('/word/'))) {
          for (final s in _sentences(q.exercise)) {
            if (!_plain(s).contains(' ')) continue;
            expect(banned, isNot(contains(_plain(s))), reason: q.key);
          }
        }
      }
    }
  });

  test('خيارات الكلمات من نفس النوع، وبلا أداة الاسم', () {
    for (final set in ChallengeCatalog.all) {
      for (final MapEntry(:key, value: wrong) in set.items.entries) {
        final parts = key.split('/');
        if (parts[1] != 'word') {
          // خيار رابع، ولا ثلاثة يعوّضو خيارات الدرس.
          expect(wrong.length, anyOf(1, 3), reason: key);
          continue;
        }
        expect(wrong, hasLength(3), reason: key);
        expect(['translate', 'meaning', 'plural'], contains(parts[3]));
        final Lesson lesson = lessons[parts.first]!;
        final word = lesson.words.firstWhere((w) => w.key == parts[2]);
        if (parts[3] == 'plural') {
          expect(wrong, isNot(contains(word.pluralDisplay)), reason: key);
          expect(wrong, everyElement(startsWith('die ')), reason: key);
          continue;
        }
        for (final other in wrong) {
          final o = lesson.words.firstWhere((w) => w.key == other);
          expect(_kind(o), _kind(word), reason: '$key: $other');
        }
      }
    }
  });

  test('الترتيب ثابت، والجواب الصحيح موزّع على البلايص الأربعة', () {
    final l10n = lookupAppLocalizations(const Locale('ar'));
    final counts = List.filled(challengeOptionCount, 0);
    for (final set in ChallengeCatalog.all) {
      final a = ChallengeCatalog.questions(set, Course.levels, l10n);
      final b = ChallengeCatalog.questions(set, Course.levels, l10n);
      for (final (i, q) in a.indexed) {
        expect(q.options, b[i].options);
        counts[q.answerIndex]++;
      }
    }
    for (final c in counts) {
      expect(c, inInclusiveRange(200, 300), reason: '$counts');
    }
  });

  for (final lang in ['ar', 'fr', 'en']) {
    test('$lang: 4 خيارات مختلفة، جواب واحد، والتفسير موجود', () async {
      final l10n = lookupAppLocalizations(Locale(lang));
      final source = LocalizedContent.source(Course.levels, const {});
      final content = lang == 'ar'
          ? source
          : ContentLocalizer(await ContentTranslations.load(rootBundle, lang))
                .localize(Course.levels);
      for (final set in ChallengeCatalog.all) {
        for (final id in set.lessonIds) {
          expect(content.isTranslated(id), isTrue, reason: '$lang $id');
        }
        final questions = ChallengeCatalog.questions(set, content.levels, l10n);
        final original = ChallengeCatalog.questions(
          set,
          Course.levels,
          lookupAppLocalizations(const Locale('ar')),
        );
        for (final (i, q) in questions.indexed) {
          final reason = '$lang ${set.id} ${q.key}: ${q.options}';
          expect(q.options, hasLength(challengeOptionCount), reason: reason);
          expect(
            {for (final o in q.options) o.trim()},
            hasLength(challengeOptionCount),
            reason: reason,
          );
          final answer = switch (q.exercise) {
            MultipleChoiceExercise(:final answer) => answer,
            FillBlankExercise(:final answer) => answer,
            _ => fail(reason),
          };
          expect(q.options.where((o) => o == answer), hasLength(1));
          expect(q.answer, answer, reason: reason);
          // نفس الرقم في كل لغة (الأجوبة في المعارك أرقام).
          expect(q.answerIndex, original[i].answerIndex, reason: reason);
          expect(q.exercise.explanation, isNotEmpty, reason: reason);
          if (lang != 'ar') {
            final texts = [
              q.exercise.explanation!,
              ...q.options,
              switch (q.exercise) {
                MultipleChoiceExercise(:final prompt) => prompt,
                FillBlankExercise(:final translation) => translation,
                _ => '',
              },
            ];
            expect(texts.where(_arabic.hasMatch), isEmpty, reason: reason);
          }
        }
      }
    });
  }

  test('ملفّ المراجعة موجود', () {
    // يتكتب بـ `flutter test tool/battle_questions_test.dart`.
    final doc = File('docs/battle_questions.md').readAsStringSync();
    for (final set in ChallengeCatalog.all) {
      expect(doc, contains('### ${set.id} '));
    }
  });
}
