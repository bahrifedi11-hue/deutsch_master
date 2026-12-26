import '../data/course.dart';
import '../models/conversation.dart';
import '../models/exam.dart';
import '../models/lesson.dart';
import 'content_walker.dart';

export 'content_walker.dart' show isSourceText;

/// النصوص اللي تتترجم في المحتوى (الدروس، الكلمات، النصوص، الامتحانات،
/// المحادثة، المستويات)، كل واحد بمفتاحو الثابت (الشكل في [ContentWalker]). نفس
/// المرور اللي يعوّضهم بالترجمة، فالمفاتيح ديما نفسها.
Map<String, String> courseStrings(
  List<LevelDefinition> levels, {
  List<Exam> practiceExams = const [],
  List<ConversationTopic> conversations = const [],
}) {
  final out = _Strings();
  final walker = ContentWalker(out.add);
  for (final level in levels) {
    walker.level(level);
  }
  for (final exam in practiceExams) {
    walker.exam(exam);
  }
  for (final topic in conversations) {
    walker.conversation(topic);
  }
  return out.map;
}

/// نصوص درس واحد (من غير كلماتو، اللي مفاتيحها مستقلّة على الدرس).
Map<String, String> lessonStrings(Lesson lesson) {
  final out = _Strings();
  ContentWalker(out.add).lesson(lesson);
  return {
    for (final e in out.map.entries)
      if (!e.key.startsWith('word/')) e.key: e.value,
  };
}

class _Strings {
  final map = <String, String>{};

  String add(String key, String value) {
    if (map.containsKey(key)) {
      throw StateError('مفتاح مكرّر في المحتوى: $key');
    }
    map[key] = value;
    return value;
  }
}
