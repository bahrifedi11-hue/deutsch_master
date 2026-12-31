import '../models/reading.dart';
import 'read_aloud.dart';

/// بلاصة للذكاء الاصطناعي: يفسّر للطالب أغلاط القراءة بالصوت (علاش الكلمة
/// تتنطق هكّا، والقاعدة). توّا ما فماش حتى API مربوط: [NoMistakeExplainer]
/// هو المستعمل، والبطاقة ما تظهرش حتى يولّي متاح ([isAvailable]).
abstract class MistakeExplainer {
  /// false: الواجهة ما تطلبش شرح.
  bool get isAvailable;

  /// شرح بالعربية لأغلاط [result] في [passage]، ولا null.
  Future<String?> explainReading(
    ReadingPassage passage,
    ReadAloudResult result,
  );
}

class NoMistakeExplainer implements MistakeExplainer {
  const NoMistakeExplainer();

  @override
  bool get isAvailable => false;

  @override
  Future<String?> explainReading(
    ReadingPassage passage,
    ReadAloudResult result,
  ) async => null;
}
