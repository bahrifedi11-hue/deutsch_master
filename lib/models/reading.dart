/// قسم «القراءة»: نصوص أصلية لكل مستوى، يسمعها الطالب ويقراها ويجاوب على
/// أسئلة فهم، ومن بعد يقراها بصوتو.
library;

/// النجاح في القراءة بالصوت: النسبة الدنيا من كلمات النص اللي قالها صحيحة.
/// بلاصة وحدة باش تتبدّل بسهولة.
const readAloudPassPercent = 90;

/// النجاح في جملة وحدة في القراءة بالصوت (باش نتعدّاو للجملة الجاية): أقل
/// من النص الكل، لأنو في جملة قصيرة غلطة وحدة تنقّص برشا.
const readAloudSentencePassPercent = 80;

/// النجاح في أسئلة الفهم.
const readingQuizPassPercent = 70;

/// سؤال فهم على نص.
sealed class ReadingQuestion {
  const ReadingQuestion();
}

/// سؤال باختيارات، [answer] رقم الخيار الصحيح.
class ReadingChoice extends ReadingQuestion {
  const ReadingChoice({
    required this.question,
    required this.options,
    required this.answer,
  });

  final String question;
  final List<String> options;
  final int answer;
}

/// جملة صحيحة ولا خاطئة (Richtig / Falsch).
class ReadingTrueFalse extends ReadingQuestion {
  const ReadingTrueFalse({required this.statement, required this.answer});

  final String statement;
  final bool answer;
}

/// نص قراءة. يتفتح كي يكمّل الطالب الدرس [afterLessonId] (والدروس اللي
/// قبلو)، ويستعمل كلمات الدروس هاذوكم.
class ReadingPassage {
  const ReadingPassage({
    required this.id,
    required this.levelCode,
    required this.afterLessonId,
    required this.title,
    required this.titleTranslation,
    required this.text,
    required this.questions,
  });

  /// المفتاح في الحفظ: ما يتبدّلش بعد النشر.
  final String id;
  final String levelCode;
  final String afterLessonId;

  /// العنوان بالألماني.
  final String title;

  /// ترجمة [title] بلغة المصدر (العربية).
  final String titleTranslation;

  /// النص بالألماني؛ الفقرات مفصولة بسطر فارغ.
  final String text;
  final List<ReadingQuestion> questions;

  /// عدد كلمات النص.
  int get wordCount =>
      text.split(RegExp(r'\s+')).where((w) => w.trim().isNotEmpty).length;
}

/// نتيجة نص: أسئلة الفهم والقراءة بالصوت.
class ReadingResult {
  const ReadingResult({
    required this.quizPercent,
    this.readAloudPercent,
    this.readAloudSkipped = false,
  });

  factory ReadingResult.fromJson(Map<String, Object?> json) => ReadingResult(
    quizPercent: (json['quiz'] as num).toInt(),
    readAloudPercent: (json['readAloud'] as num?)?.toInt(),
    readAloudSkipped: json['skipped'] == true,
  );

  final int quizPercent;

  /// نسبة القراءة بالصوت، ولا null كان ما قراش.
  final int? readAloudPercent;

  /// فوّت القراءة بالصوت على خاطر التعرّف على الكلام ما يخدمش في هاتفو.
  final bool readAloudSkipped;

  bool get quizPassed => quizPercent >= readingQuizPassPercent;

  bool get readAloudPassed =>
      readAloudSkipped || (readAloudPercent ?? 0) >= readAloudPassPercent;

  bool get passed => quizPassed && readAloudPassed;

  /// الناجحة قبل الراسبة، ومن بعد مجموع النسب.
  bool isBetterThan(ReadingResult other) {
    if (passed != other.passed) return passed;
    return quizPercent + (readAloudPercent ?? 0) >
        other.quizPercent + (other.readAloudPercent ?? 0);
  }

  Map<String, Object?> toJson() => {
    'quiz': quizPercent,
    'readAloud': ?readAloudPercent,
    if (readAloudSkipped) 'skipped': true,
  };
}
