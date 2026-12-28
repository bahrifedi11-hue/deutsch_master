import 'lesson.dart';

/// مواضيع قسم المحادثة (التعارف، العائلة، المطعم…). الشاشات في
/// `lib/screens/conversation/`، والخطة في `docs/conversation_section_plan.md`.

/// المستويات اللي عندها محادثات، من الأسهل للأصعب.
const conversationLevels = ['A1', 'A2', 'B1', 'B2', 'C1'];

/// قدّاش جملة مفيدة وقدّاش سؤال في كل وحدة.
const conversationPhraseCount = 10;
const conversationQuestionCount = 5;

/// جملة في الحوار النموذجي.
class DialogueLine {
  const DialogueLine(this.speaker, this.german, this.translation);

  /// اسم ولا دور بالألماني («Lena»، «Kellner»): ما يتترجمش.
  final String speaker;
  final String german;

  /// الترجمة بلغة المصدر (العربية).
  final String translation;
}

/// موضوع في مستوى واحد: حوار نموذجي، جمل مفيدة، وأسئلة يجاوب عليها
/// الطالب (بلا جواب نموذجي: الجواب شخصي).
class ConversationUnit {
  const ConversationUnit({
    required this.levelCode,
    required this.dialogue,
    required this.phrases,
    required this.questions,
  });

  final String levelCode;
  final List<DialogueLine> dialogue;
  final List<Phrase> phrases;
  final List<Phrase> questions;
}

/// موضوع محادثة، بوحدة في مستوى ولا أكثر (الـ12 الأوائل من A1 لـB2، في المستويات
/// الأربعة، والبقية كل واحد في مستواه).
class ConversationTopic {
  const ConversationTopic({
    required this.id,
    required this.titleGerman,
    required this.title,
    required this.units,
  });

  /// `conv-<topic>`: مفتاح الترجمة (والحفظ من بعد)، ما يتبدّلش.
  final String id;
  final String titleGerman;
  final String title;
  final List<ConversationUnit> units;

  /// مفتاح الحفظ متاع الوحدة: ما يتبدّلش.
  String unitKey(String levelCode) => '$id/${levelCode.toLowerCase()}';

  bool hasLevel(String levelCode) => units.any((u) => u.levelCode == levelCode);

  ConversationUnit unit(String levelCode) =>
      units.firstWhere((u) => u.levelCode == levelCode);
}
