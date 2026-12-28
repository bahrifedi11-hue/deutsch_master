import 'conversation.dart';
import 'exam.dart';

/// قسم الاستماع: تمرين قصير كل نهار (تسجيل يقراه صوت الهاتف، وأسئلة).
/// الأنواع وعدد مرّات السماع من صيغة Goethe، والخطة في
/// `docs/listening_plan.md`.

/// المستويات اللي فيها تمارين استماع، بصوت الهاتف (التسجيلات الحقيقية
/// تتزاد بعد النشر).
const listeningLevels = ['A1', 'A2', 'B1', 'B2', 'C1'];

/// النجاح في تمرين: نفس نسبة الاستماع في الامتحانات التدريبية.
const listeningPassPercent = examPassPercent;

/// نوع التسجيل. الاسم في `ModelLabels.listeningKind`.
enum ListeningKind {
  dialogue,
  announcement,
  message,
  radio,
  week,
  interview,

  /// واحد يحكي وحدو: محاضرة ولا جولة (B1 Teil 2، B2 وC1 Teil 4).
  lecture,

  /// زوز ضيوف، والسؤال «شكون قال هذا؟» (B1 Teil 4، B2 Teil 3)؛ في C1 (Teil 3)
  /// a/b/c على اللي قالوه.
  discussion,
}

/// سؤال على التسجيل، بالتفسير بعد التصحيح.
class ListeningQuestion {
  /// ثلاثة خيارات (a/b/c).
  const ListeningQuestion(
    this.text, {
    required this.options,
    required this.answer,
    required this.explanation,
  }) : isTrueFalse = false;

  /// جملة صحيحة ولا خاطئة.
  const ListeningQuestion.trueFalse(
    this.text, {
    required bool correct,
    required this.explanation,
  }) : options = const ['Richtig', 'Falsch'],
       answer = correct ? 0 : 1,
       isTrueFalse = true;

  const ListeningQuestion._({
    required this.text,
    required this.options,
    required this.answer,
    required this.explanation,
    required this.isTrueFalse,
  });

  final String text;
  final List<String> options;
  final int answer;

  /// وين الجواب في التسجيل، بلغة المصدر (الألماني بين `[[ ]]`).
  final String explanation;
  final bool isTrueFalse;

  ListeningQuestion withExplanation(String explanation) => ListeningQuestion._(
    text: text,
    options: options,
    answer: answer,
    explanation: explanation,
    isTrueFalse: isTrueFalse,
  );
}

class ListeningUnit {
  const ListeningUnit({
    required this.id,
    required this.levelCode,
    required this.kind,
    required this.plays,
    required this.titleGerman,
    required this.title,
    required this.lines,
    required this.questions,
  });

  /// `hoeren-a1-01`: مفتاح الحفظ والترجمة، ما يتبدّلش.
  final String id;
  final String levelCode;
  final ListeningKind kind;

  /// قدّاش مرّة يتسمع قبل الأجوبة: كيف في الصيغة الرسمية متاع الجزء.
  final int plays;
  final String titleGerman;
  final String title;

  /// التسجيل جملة بجملة؛ ما يظهرش قبل الأجوبة.
  final List<DialogueLine> lines;
  final List<ListeningQuestion> questions;

  /// صوت كل جملة: المتكلّم الأوّل 0، والثاني 1.
  List<int> get voices => [
    for (final l in lines) l.speaker == lines.first.speaker ? 0 : 1,
  ];

  int get wordCount =>
      lines.fold(0, (n, l) => n + l.german.split(RegExp(r'\s+')).length);

  /// المدّة التقريبية، بنفس حساب الامتحانات.
  Duration get estimatedDuration =>
      listeningTimePerWord * wordCount +
      listeningLinePause * (lines.length - 1);

  /// النسبة من [answers] (رقم الخيار لكل سؤال)، للأسفل.
  int percent(Map<int, int> answers) {
    final correct = [
      for (final (i, q) in questions.indexed)
        if (answers[i] == q.answer) i,
    ].length;
    return correct * 100 ~/ questions.length;
  }
}
