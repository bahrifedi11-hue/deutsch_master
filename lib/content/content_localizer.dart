import '../data/course.dart';
import '../models/conversation.dart';
import '../models/exam.dart';
import '../models/listening.dart';
import '../models/writing.dart';
import 'content_translations.dart';
import 'content_walker.dart';

/// المحتوى بلغة شرح: المستويات بنصوصها المترجمة، والدروس والامتحانات
/// اللي ترجمتها ناقصة.
class LocalizedContent {
  const LocalizedContent({
    required this.levels,
    required this.practiceExams,
    this.conversations = const [],
    this.writing = const [],
    this.listening = const [],
    this.untranslated = const {},
  });

  /// المحتوى بلغة المصدر، بلا تبديل.
  LocalizedContent.source(
    this.levels,
    this.practiceExams, [
    this.conversations = const [],
    this.writing = const [],
    this.listening = const [],
  ]) : untranslated = const {};

  final List<LevelDefinition> levels;

  /// الامتحانات التدريبية بالمعرّف.
  final Map<String, Exam> practiceExams;

  /// مواضيع المحادثة.
  final List<ConversationTopic> conversations;

  /// أجزاء الكتابة ومهامها.
  final List<WritingPart> writing;

  /// تمارين الاستماع.
  final List<ListeningUnit> listening;

  /// معرّفات الدروس والامتحانات اللي فيها نص واحد على الأقل ما تترجمش
  /// (ولا ترجمتو قديمة). هاذم ما يتعرضوش بنص لغة: يتقفلو «قيد الترجمة».
  final Set<String> untranslated;

  bool isTranslated(String id) => !untranslated.contains(id);
}

/// يعوّض نصوص المحتوى بالترجمة ([ContentTranslations]).
///
/// - **الدرس** (شرحو وتمارينو وكلماتو) **والامتحان** (تعليماتو وخياراتو):
///   كان نص واحد ناقص، يتسجّل في [LocalizedContent.untranslated] ونصوصو
///   تقعد بلغة المصدر (الواجهة تقفلو). عنوان الدرس يتعرض حتى وهو مقفول،
///   فيتترجم وحدو.
/// - **موضوع المحادثة وتمرين الاستماع**: كيف الدرس، كامل ولا يتقفل.
/// - **مهمّة الكتابة**: نفس الشي؛ وكان الجمل الجاهزة متاع الجزء ناقصة،
///   مهامو الكل يتقفلو.
/// - **أسماء المستويات وعناوين النصوص**: الناقص يقعد بلغة المصدر.
class ContentLocalizer {
  const ContentLocalizer(this.translations);

  final ContentTranslations translations;

  LocalizedContent localize(
    List<LevelDefinition> levels, {
    List<PracticeExam> practiceExams = const [],
    List<ConversationTopic> conversations = const [],
    List<WritingPart> writing = const [],
    List<ListeningUnit> listening = const [],
  }) {
    final untranslated = <String>{};
    final missing = <String>{};
    String translate(String key, String text) {
      final t = translations.lookup(key, text);
      if (t == null) missing.add(key);
      return t ?? text;
    }

    final walker = ContentWalker(translate);

    /// [build] بالترجمة، ولا [original] كان نص واحد ناقص.
    T complete<T>(String id, T original, T Function() build) {
      missing.clear();
      final result = build();
      if (missing.isEmpty) return result;
      untranslated.add(id);
      return original;
    }

    final localizedLevels = [
      for (final level in levels)
        LevelDefinition(
          code: level.code,
          title: translate('level/${level.code}/title', level.title),
          description: translate(
            'level/${level.code}/description',
            level.description,
          ),
          targetWeeks: level.targetWeeks,
          wordTarget: level.wordTarget,
          lessons: [
            for (final l in level.lessons)
              complete(
                l.id,
                l.withTitle(translate('${l.id}/title', l.title)),
                () => walker.lesson(l),
              ),
          ],
          levelExams: [
            for (final e in level.levelExams)
              complete(e.id, e, () => walker.levelExam(e)),
          ],
          readings: [for (final r in level.readings) walker.reading(r)],
        ),
    ];
    WritingPart writingPart(WritingPart p) {
      final units = [
        for (final u in p.units) complete(u.id, u, () => walker.writingUnit(u)),
      ];
      final part = complete(p.id, p, () => walker.writingPart(p, units: units));
      if (untranslated.contains(p.id)) {
        untranslated.addAll([for (final u in p.units) u.id]);
      }
      return part;
    }

    return LocalizedContent(
      levels: localizedLevels,
      practiceExams: {
        for (final e in practiceExams)
          e.id: complete<Exam>(e.id, e, () => walker.practiceExam(e)),
      },
      conversations: [
        for (final t in conversations)
          complete(t.id, t, () => walker.conversation(t)),
      ],
      writing: [for (final p in writing) writingPart(p)],
      listening: [
        for (final u in listening)
          complete(u.id, u, () => walker.listeningUnit(u)),
      ],
      untranslated: untranslated,
    );
  }
}
