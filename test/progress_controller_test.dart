import 'package:deutsch_master/data/lessons/a0_alphabet.dart';
import 'package:deutsch_master/data/lessons/a0_greetings.dart';
import 'package:deutsch_master/data/lessons/a0_introductions.dart';
import 'package:deutsch_master/models/lesson_status.dart';
import 'package:deutsch_master/state/progress_controller.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('طالب جديد: الدرس الأول مفتوح والبقية مقفولين', () async {
    final c = await makeController();
    expect(c.statusOf(a0Alphabet), LessonStatus.unlocked);
    expect(c.statusOf(a0Greetings), LessonStatus.locked);
    expect(c.statusOf(a0Introductions), LessonStatus.locked);
    expect(c.nextLesson!.lesson.id, a0Alphabet.id);
    expect(c.levels.first.progress, 0);
    expect(c.levels.first.isUnlocked, isTrue);
    expect(c.levels[1].isUnlocked, isFalse);
  });

  test('80% يكمّل الدرس ويفتح اللي بعدو، ويتحفظ', () async {
    final c = await makeController();
    await c.recordQuizResult(
      a0Alphabet,
      const QuizResult(correct: 4, total: 5),
    );
    expect(c.statusOf(a0Alphabet), LessonStatus.completed);
    expect(c.statusOf(a0Greetings), LessonStatus.unlocked);
    expect(c.bestScore(a0Alphabet), 80);
    expect(c.nextLesson!.lesson.id, a0Greetings.id);
    expect(c.levels.first.progressPercent, 33);

    // تحميل جديد من نفس التخزين (كأن التطبيق تسكّر وتحل).
    final reloaded = await ProgressController.load();
    expect(reloaded.statusOf(a0Alphabet), LessonStatus.completed);
    expect(reloaded.statusOf(a0Greetings), LessonStatus.unlocked);
    expect(reloaded.bestScore(a0Alphabet), 80);
  });

  test('أقل من 80% ما يكمّلش الدرس', () async {
    final c = await makeController();
    await c.recordQuizResult(
      a0Alphabet,
      const QuizResult(correct: 3, total: 5),
    );
    expect(c.statusOf(a0Alphabet), LessonStatus.unlocked);
    expect(c.statusOf(a0Greetings), LessonStatus.locked);
    expect(c.bestScore(a0Alphabet), 60);
  });

  test('نتيجة أضعف ما تمسحش النجاح ولا أحسن نتيجة', () async {
    final c = await makeController();
    await c.recordQuizResult(
      a0Alphabet,
      const QuizResult(correct: 5, total: 5),
    );
    await c.recordQuizResult(
      a0Alphabet,
      const QuizResult(correct: 1, total: 5),
    );
    expect(c.statusOf(a0Alphabet), LessonStatus.completed);
    expect(c.bestScore(a0Alphabet), 100);
  });

  test('كمّل A0 كامل يفتح A1 والنسبة 100%', () async {
    final c = await makeController({
      'progress.completed_lessons': [
        a0Alphabet.id,
        a0Greetings.id,
        a0Introductions.id,
      ],
    });
    expect(c.levels.first.progressPercent, 100);
    expect(c.levels[1].isUnlocked, isTrue);
    expect(c.nextLesson, isNull);
  });

  test('كل درس فيه 5 أسئلة اختبار', () {
    for (final lesson in [a0Alphabet, a0Greetings, a0Introductions]) {
      expect(lesson.quiz, hasLength(5), reason: lesson.id);
    }
  });
}
