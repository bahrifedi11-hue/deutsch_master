import '../data/course.dart';
import '../models/exam.dart';
import '../models/exercise.dart';
import '../models/lesson.dart';
import '../models/reading.dart';
import '../models/word.dart';

/// النصوص اللي تتترجم في المحتوى (الدروس، الكلمات، النصوص، الامتحانات،
/// المستويات)، كل واحد بمفتاح ثابت مبني من بلاصتو في الكورس:
///
/// - `<lessonId>/title`، `<lessonId>/sections/<i>/title|body`،
///   `<lessonId>/sections/<i>/phrases/<j>/translation`،
///   `<lessonId>/examples/<i>/translation`
/// - `<lessonId>/exercises|quiz|support/<i>/<field>` (نفس مفاتيح الدفتر،
///   `exercise_key.dart`)؛ الخيارات `answer` و`distractors/<j>`
/// - `word/<Word.key>/meaning|exampleTranslation`
/// - `<readingId>/titleTranslation`
/// - `<examId>/<section>/<part>/title|instruction`،
///   `<examId>/<section>/<part>/<questionId>/question|options/<j>`،
///   `<examId>/writing/<taskId>/title|instruction|prompt|points/<j>`
/// - `level/<code>/title|description`
///
/// يتاخذ النص كان فيه حرف عربي برك (لغة المصدر): الألماني ما يتترجمش.
/// المسار بالرقم: تمرين جديد يتزاد في آخر القائمة، كيف مفاتيح الدفتر.
Map<String, String> courseStrings(
  List<LevelDefinition> levels, {
  List<Exam> practiceExams = const [],
}) {
  final out = _Strings();
  for (final level in levels) {
    out.add('level/${level.code}/title', level.title);
    out.add('level/${level.code}/description', level.description);
    for (final lesson in level.lessons) {
      _lesson(out, lesson);
    }
    for (final reading in level.readings) {
      _reading(out, reading);
    }
    for (final exam in level.levelExams) {
      _exam(out, exam);
    }
  }
  for (final exam in practiceExams) {
    _exam(out, exam);
  }
  return out.map;
}

/// نصوص درس واحد (من غير كلماتو، اللي مفاتيحها مستقلّة على الدرس).
Map<String, String> lessonStrings(Lesson lesson) {
  final out = _Strings();
  _lesson(out, lesson, words: false);
  return out.map;
}

final _arabic = RegExp('[\u0600-\u06FF]');

/// النص [text] بلغة المصدر (فيه حرف عربي).
bool isSourceText(String text) => _arabic.hasMatch(text);

class _Strings {
  final map = <String, String>{};

  void add(String key, String? value) {
    if (value == null || !isSourceText(value)) return;
    if (map.containsKey(key)) {
      throw StateError('مفتاح مكرّر في المحتوى: $key');
    }
    map[key] = value;
  }

  void addAll(String prefix, List<String> values) {
    for (var i = 0; i < values.length; i++) {
      add('$prefix/$i', values[i]);
    }
  }
}

void _lesson(_Strings out, Lesson lesson, {bool words = true}) {
  final id = lesson.id;
  out.add('$id/title', lesson.title);
  for (final (i, s) in lesson.sections.indexed) {
    out.add('$id/sections/$i/title', s.title);
    out.add('$id/sections/$i/body', s.body);
    _phrases(out, '$id/sections/$i/phrases', s.phrases);
  }
  _phrases(out, '$id/examples', lesson.examples);
  for (final (group, items) in [
    ('exercises', lesson.exercises),
    ('quiz', lesson.quiz),
    ('support', lesson.support),
  ]) {
    for (final (i, e) in items.indexed) {
      _exercise(out, '$id/$group/$i', e);
    }
  }
  if (words) {
    for (final w in lesson.words) {
      _word(out, w);
    }
  }
}

void _phrases(_Strings out, String prefix, List<Phrase> phrases) {
  for (final (i, p) in phrases.indexed) {
    out.add('$prefix/$i/translation', p.translation);
    out.add('$prefix/$i/hint', p.hint);
  }
}

void _exercise(_Strings out, String key, Exercise e) {
  out.add('$key/explanation', e.explanation);
  switch (e) {
    case MultipleChoiceExercise():
      out.add('$key/prompt', e.prompt);
      out.add('$key/answer', e.answer);
      out.addAll('$key/distractors', e.distractors);
    case FillBlankExercise():
      out.add('$key/translation', e.translation);
      out.add('$key/answer', e.answer);
      out.addAll('$key/distractors', e.distractors);
    case WordOrderExercise():
      out.add('$key/translation', e.translation);
    case TypingExercise():
      out.add('$key/prompt', e.prompt);
    case ListeningExercise():
      out.add('$key/prompt', e.prompt);
      out.add('$key/answer', e.answer);
      out.addAll('$key/distractors', e.distractors);
  }
}

void _word(_Strings out, Word w) {
  out.add('word/${w.key}/meaning', w.meaning);
  out.add('word/${w.key}/exampleTranslation', w.exampleTranslation);
}

void _reading(_Strings out, ReadingPassage r) {
  out.add('${r.id}/titleTranslation', r.titleTranslation);
}

void _exam(_Strings out, Exam exam) {
  void part(String key, String title, String instruction) {
    out.add('$key/title', title);
    out.add('$key/instruction', instruction);
  }

  void question(String key, ExamQuestion q) {
    switch (q) {
      case ChoiceQuestion():
        out.add('$key/${q.id}/question', q.question);
        out.addAll('$key/${q.id}/options', q.options);
      case TrueFalseQuestion():
        out.add('$key/${q.id}/statement', q.statement);
    }
  }

  for (final section in exam.sections) {
    final key = '${exam.id}/${section.kind.name}';
    switch (section) {
      case GrammarSection(:final parts):
        for (final (i, p) in parts.indexed) {
          part('$key/$i', p.title, p.instruction);
          for (final q in p.questions) {
            question('$key/$i', q);
          }
        }
      case ReadingSection(:final parts):
        for (final (i, p) in parts.indexed) {
          part('$key/$i', p.title, p.instruction);
          for (final q in p.questions) {
            question('$key/$i', q);
          }
        }
      case ListeningSection(:final parts):
        for (final (i, p) in parts.indexed) {
          part('$key/$i', p.title, p.instruction);
          for (final item in p.items) {
            question('$key/$i', item.question);
          }
        }
      case WritingSection(:final tasks):
        for (final t in tasks) {
          final k = '$key/${t.id}';
          part(k, t.title, t.instruction);
          out.add('$k/prompt', t.prompt);
          out.addAll('$k/points', t.points);
        }
      case SpeakingSection():
        break;
    }
  }
}
