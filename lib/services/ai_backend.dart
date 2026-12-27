import 'dart:typed_data';

/// ميزات الذكاء الاصطناعي (نفس الأسماء في `functions/src/limits.ts`).
enum AiFeature { sentence, pronunciation, conversation, writing }

enum AiProblem {
  /// الميزة مطفية من الخادم (`config/ai`).
  off,

  /// بلا حساب، ولا البريد ما تأكّدش.
  account,

  /// برشا طلبات في دقيقة.
  minute,

  /// الطالب وصل لحدّ اليوم.
  daily,

  /// الطلبة الكل مع بعضهم وصلو لحدّ اليوم.
  global,

  /// المزوّد رفض المحتوى.
  refused,

  /// بلا إنترنت ولا الجواب ما جاش.
  offline,
  unknown,
}

class AiFailure implements Exception {
  const AiFailure(this.problem);

  final AiProblem problem;

  @override
  String toString() => 'AiFailure(${problem.name})';
}

/// غلطة وحدة في جملة الطالب.
class AiError {
  const AiError({
    required this.wrong,
    required this.right,
    required this.explanation,
    this.start = -1,
  });

  final String wrong;
  final String right;

  /// بلغة الشرح.
  final String explanation;

  /// بلاصة [wrong] في الجملة، ولا -1.
  final int start;
}

class AiCorrection {
  const AiCorrection({
    required this.correct,
    required this.corrected,
    required this.errors,
    required this.remaining,
  });

  final bool correct;
  final String corrected;
  final List<AiError> errors;

  /// قدّاش بقى للطالب اليوم.
  final int remaining;
}

/// معايير تقييم الكتابة، بأسماء الخادم.
enum WritingCriterion { task, coherence, vocabulary, grammar }

/// تقييم نص كتابة. النقاط يحسبها الخادم من جدول الامتحان، وتقديرية برك.
class AiAssessment {
  const AiAssessment({
    required this.criteria,
    required this.points,
    required this.maxPoints,
    required this.errors,
    required this.corrected,
    required this.remaining,
  });

  /// التقدير (A–E) والشرح بلغة الطالب.
  final Map<WritingCriterion, (String grade, String comment)> criteria;
  final double points;
  final double maxPoints;
  final List<AiError> errors;
  final String corrected;
  final int remaining;
}

class AiHeard {
  const AiHeard({required this.text, required this.remaining});

  /// اللي تسمع؛ المقارنة والنسبة في التطبيق (`compareReading`).
  final String text;
  final int remaining;
}

/// رسالة في المحادثة مع الشريك.
class AiTurn {
  const AiTurn.student(this.text) : fromStudent = true, correction = '';
  const AiTurn.partner(this.text, {this.correction = ''}) : fromStudent = false;

  final bool fromStudent;
  final String text;

  /// تصحيح رسالة الطالب اللي قبل، ولا فارغ (الشريك برك).
  final String correction;
}

class AiReply {
  const AiReply({required this.turn, required this.remaining});

  final AiTurn turn;
  final int remaining;
}

/// الدوال متاع `functions/`. التنفيذ الحقيقي في `functions_ai.dart`، وفي
/// التستات نسخة في الذاكرة. كل عملية تفشل ترمي [AiFailure] برك.
abstract interface class AiBackend {
  static const maxText = 300;
  static const maxHistory = 10;
  static const maxRecording = Duration(seconds: 15);

  Future<AiCorrection> correctSentence(
    String sentence, {
    required String language,
  });

  /// [unitId]: مهمّة من `WritingCatalog` (موش استمارة)؛ الخادم يعرف المطلوب.
  Future<AiAssessment> assessWriting({
    required String unitId,
    required String text,
    required String language,
  });

  /// [wav]: PCM 16 بت، قناة وحدة، 16 kHz، [maxRecording] على الأكثر.
  Future<AiHeard> checkPronunciation(Uint8List wav);

  /// [adult]: الطالب أكّد اللي عمرو 18 سنة ولا أكثر.
  Future<AiReply> conversationTurn({
    required String topicId,
    required String level,
    required String message,
    required List<AiTurn> history,
    required String language,
    required bool adult,
  });

  /// «أبلغ عن هذا الردّ»: النص برك.
  Future<void> report(AiFeature feature, String text);
}
