import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/a2_lesson_ids.dart';
import 'package:deutsch_master/data/exams/b1_lesson_ids.dart';
import 'package:deutsch_master/data/exams/b2_lesson_ids.dart';
import 'package:deutsch_master/data/exams/c1_lesson_ids.dart';
import 'package:deutsch_master/data/lesson_exercises.dart';
import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_pronouns.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/l10n/labels.dart';
import 'package:deutsch_master/models/day.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/word.dart';
import 'package:deutsch_master/models/word_review.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

Future<void> passVocabulary(ProgressController c, int lessons) async {
  for (final lesson in Course.levels.first.lessons.take(lessons)) {
    await c.recordStudy(lesson, LessonPart.vocabulary);
    await c.recordQuizAttempt(
      lesson,
      LessonPart.vocabulary,
      const QuizResult(correct: 10, total: 10, passPercent: 70),
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final a0 = Course.levels.first;

  group('محتوى الدروس', () {
    for (final lesson in [for (final l in Course.levels) ...l.lessons]) {
      group(lesson.id, () {
        test('5 تمارين تعلّم متنوّعة، كلها بتفسير', () {
          expect(lesson.exercises, hasLength(5));
          expect(
            lesson.exercises.map((e) => e.runtimeType).toSet().length,
            greaterThanOrEqualTo(3),
          );
          for (final e in lesson.exercises) {
            expect(e.explanation, isNotNull);
          }
        });

        test('اختبار 5 أسئلة، كل سؤال مربوط بنقطة', () {
          expect(lesson.quiz, hasLength(5));
          for (final q in lesson.quiz) {
            expect(q.topic, isNotNull);
          }
        });

        test('15 تمرين دعم مربوطين بقواعد الدرس، بتفسير', () {
          expect(lesson.support, hasLength(15));
          for (final e in lesson.support) {
            expect(e.topic, isNotNull);
            expect(e.explanation, isNotNull);
          }
          final supportTopics = lesson.support.map((e) => e.topic).toList();
          for (final q in lesson.quiz) {
            expect(
              supportTopics.where((t) => t == q.topic).length,
              greaterThanOrEqualTo(2),
              reason: 'نقطة ${q.topic} تحتاج تمرينين دعم على الأقل',
            );
          }
        });

        test('الفراغ في الجملة واحد برك', () {
          for (final e in [
            ...lesson.exercises,
            ...lesson.quiz,
            ...lesson.support,
          ]) {
            if (e is FillBlankExercise) {
              expect(
                FillBlankExercise.blank.allMatches(e.sentence),
                hasLength(1),
                reason: e.sentence,
              );
            }
          }
        });

        test('أجوبة الخيارات موجودة وما تتكرّرش', () {
          for (final e in [
            ...lesson.exercises,
            ...lesson.quiz,
            ...lesson.support,
          ]) {
            switch (e) {
              case MultipleChoiceExercise(:final answer, :final distractors):
              case FillBlankExercise(:final answer, :final distractors):
              case ListeningExercise(:final answer, :final distractors):
                expect(distractors, isNot(contains(answer)), reason: answer);
                expect(distractors.toSet(), hasLength(distractors.length));
              case WordOrderExercise() || TypingExercise():
                break;
            }
          }
        });

        test('كلمات الدرس (A0: 30، A1 وA2: 23، B1: 18، B2 وC1: 15)، بأداتها، والمعاني ما '
            'تتكرّرش', () {
          final count = switch (lesson.levelCode) {
            'A0' => 30,
            'B1' => 18,
            'B2' || 'C1' => 15,
            _ => 23,
          };
          expect(lesson.words, hasLength(count));
          expect(lesson.words.map((w) => w.key).toSet(), hasLength(count));
          expect(lesson.words.map((w) => w.meaning).toSet(), hasLength(count));
          for (final w in lesson.words) {
            expect(w.example, isNotEmpty);
            expect(w.exampleTranslation, isNotEmpty);
            if (w.isNoun) expect(w.display, startsWith(w.article!.name));
          }
        });
      });
    }

    test('كلمة ما تتعاودش بين دروس المستويات الكل', () {
      String bare(Word w) => w.key;
      final seen = <String, String>{};
      for (final level in Course.levels) {
        for (final lesson in level.lessons) {
          expect(lesson.levelCode, level.code);
          for (final w in lesson.words) {
            final other = seen[bare(w)];
            expect(other, isNull, reason: '${w.display}: $other و${lesson.id}');
            seen[bare(w)] = lesson.id;
          }
        }
      }
    });

    for (final code in ['A1', 'A2', 'B1', 'B2', 'C1']) {
      test('معرّفات دروس $code حسب البرنامج', () {
        final lessons = Course.levels.firstWhere((l) => l.code == code).lessons;
        final prefix = code.toLowerCase();
        for (var i = 0; i < lessons.length; i++) {
          expect(
            lessons[i].id,
            startsWith('$prefix-${'${i + 1}'.padLeft(2, '0')}-'),
          );
        }
      });
    }

    test('دروس A2 بنفس معرّفات A2Lesson وبالترتيب', () {
      final a2 = Course.levels[2].lessons.map((l) => l.id).toList();
      expect(A2Lesson.all.take(a2.length), a2);
      expect(A2Lesson.all, hasLength(35));
    });

    test('دروس B1 بنفس معرّفات B1Lesson وبالترتيب', () {
      final b1 = Course.levels[3].lessons.map((l) => l.id).toList();
      expect(b1, isNotEmpty);
      expect(B1Lesson.all.take(b1.length), b1);
      expect(B1Lesson.all, hasLength(45));
    });

    test('دروس B2 بنفس معرّفات B2Lesson وبالترتيب', () {
      final b2 = Course.levels[4].lessons.map((l) => l.id).toList();
      expect(b2, isNotEmpty);
      expect(B2Lesson.all.take(b2.length), b2);
      expect(B2Lesson.all, hasLength(55));
    });

    test('دروس C1 بنفس معرّفات C1Lesson وبالترتيب', () {
      final c1 = Course.levels[5].lessons.map((l) => l.id).toList();
      expect(c1, isNotEmpty);
      expect(C1Lesson.all.take(c1.length), c1);
      expect(C1Lesson.all, hasLength(55));
    });

    test('A0 فيه 300 كلمة، والمستويات الأخرى هدفها 800', () {
      expect(a0.words, hasLength(300));
      expect(a0.wordTarget, 300);
      for (final level in Course.levels.skip(1)) {
        expect(level.wordTarget, greaterThanOrEqualTo(800));
      }
    });
  });

  group('تمارين المفردات', () {
    test('تمارين متنوّعة على كلمات الدرس، كلها بتفسير', () {
      final practice = VocabularyExercises.practice(a0Alphabet, arL10n);
      expect(practice, hasLength(VocabularyExercises.practiceCount));
      expect(
        practice.map((e) => e.runtimeType).toSet(),
        containsAll([
          MultipleChoiceExercise,
          TypingExercise,
          ListeningExercise,
        ]),
      );
      for (final e in practice) {
        expect(e.explanation, isNotNull);
      }
    });

    test('اختبار 10 أسئلة بنجاح 70%، ويتبدّل مع كل محاولة', () {
      final q0 = VocabularyExercises.quiz(a0Alphabet, 0, arL10n);
      final q1 = VocabularyExercises.quiz(a0Alphabet, 1, arL10n);
      expect(q0, hasLength(10));
      expect(LessonPart.vocabulary.passPercent, 70);
      expect(
        q0.map((e) => e.topic).toList(),
        isNot(q1.map((e) => e.topic).toList()),
      );
      // نفس المحاولة = نفس الأسئلة.
      expect(
        VocabularyExercises.quiz(
          a0Alphabet,
          0,
          arL10n,
        ).map((e) => e.topic).toList(),
        q0.map((e) => e.topic).toList(),
      );
    });

    test('الدعم على الكلمات الغالطة برك', () {
      final keys = [a0Alphabet.words[0].key, a0Alphabet.words[1].key];
      final support = VocabularyExercises.support(a0Alphabet, keys, arL10n);
      expect(support.length, greaterThanOrEqualTo(4));
      expect(
        support.where((e) => keys.contains(e.topic)).length,
        greaterThanOrEqualTo(4),
      );
    });

    test('السماع ما فيهوش خيارين ينطقو كيف بعضهم (sie / Sie)', () {
      for (final lesson in [a0Pronouns, ...a0.lessons]) {
        for (var attempt = 0; attempt < 5; attempt++) {
          for (final e in VocabularyExercises.quiz(lesson, attempt, arL10n)) {
            if (e is! ListeningExercise) continue;
            final forms = {
              for (final o in [e.answer, ...e.distractors])
                TypingExercise.normalize(o),
            };
            expect(forms, hasLength(e.distractors.length + 1));
          }
        }
      }
    });

    test('الدعم في القواعد على النقاط الغالطة', () {
      final support = LessonExercises.support(
        a0Alphabet,
        LessonPart.grammar,
        const ['vowel-pairs'],
        arL10n,
      );
      expect(support.length, greaterThanOrEqualTo(5));
      expect(support.first.topic, 'vowel-pairs');
    });
  });

  group('الكتابة', () {
    test('تقبل الكتابة بلا أداة وبلا أحرف ألمانية خاصة', () {
      const e = TypingExercise(prompt: 'p', answer: 'grün');
      expect(e.accepts('grün'), isTrue);
      expect(e.accepts(' Gruen '), isTrue);
      expect(e.accepts('gruen.'), isTrue);
      expect(e.accepts('grau'), isFalse);
      const n = TypingExercise(prompt: 'p', answer: 'die Straße');
      expect(n.accepts('Strasse'), isTrue);
      const c = TypingExercise(prompt: 'p', answer: 'weder … noch');
      expect(c.accepts('weder noch'), isTrue);
      expect(c.accepts('weder...noch'), isTrue);
    });

    test('الكلمة: الأداة والجمع', () {
      const w = Word.noun(
        Article.der,
        'Tisch',
        'Tische',
        'طاولة',
        'Der Tisch ist neu.',
        'الطاولة جديدة.',
      );
      expect(w.display, 'der Tisch');
      expect(w.pluralDisplay, 'die Tische');
      expect(arL10n.articleGender(w.article!), 'اسم مذكّر');
    });
  });

  group('المراجعة بالتكرار المتباعد', () {
    final today = Day.parse('2026-12-03');

    test('التذكّر يأخّر المراجعة، والنسيان يرجّعها غدوة', () {
      var r = WordReview.fresh(today);
      expect(r.isDue(today), isTrue);
      r = r.remembered(today);
      expect(r.box, 1);
      expect(r.due, today.addDays(1));
      r = r.remembered(today.addDays(1));
      expect(r.due, today.addDays(3));
      r = r.remembered(today.addDays(3));
      expect(r.isMastered, isTrue);
      r = r.forgotten(today.addDays(7));
      expect(r.box, 0);
      expect(r.isMastered, isFalse);
      expect(r.due, today.addDays(8));
    });

    test('بطاقات اليوم من كلمات الدروس اللي نجح في مفرداتها برك', () async {
      final c = await makeController();
      expect(c.dueWords(a0), isEmpty);
      await passVocabulary(c, 1);
      expect(c.learnedWords(a0), hasLength(30));
      expect(c.dueWords(a0), hasLength(ProgressController.dailyReviewLimit));
    });

    test('الكلمة المحفوظة: 3 مرات تذكّر على أيام مختلفة، ويتحفظ', () async {
      final c = await makeController();
      await passVocabulary(c, 1);
      final word = a0.lessons.first.words.first;
      expect(c.masteredCount(a0), 0);

      await c.recordWordReview(word, remembered: true);
      expect(c.dueWords(a0), isNot(contains(word)));
      testNow = testNow.add(const Duration(days: 1));
      expect(c.dueWords(a0).first, word);
      await c.recordWordReview(word, remembered: true);
      testNow = testNow.add(const Duration(days: 2));
      await c.recordWordReview(word, remembered: true);
      expect(c.masteredCount(a0), 1);

      final reloaded = await ProgressController.load(clock: testClock);
      expect(reloaded.masteredCount(a0), 1);
      expect(reloaded.wordReview(word)!.box, 3);
    });
  });
}
