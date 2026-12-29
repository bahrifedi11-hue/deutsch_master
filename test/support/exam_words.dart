import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/word.dart';

/// كل النص الألماني في امتحان: الأسئلة والخيارات والنصوص والتسجيلات.
String examText(Exam exam) {
  final b = StringBuffer();
  void question(ExamQuestion q) {
    switch (q) {
      case ChoiceQuestion(:final question, :final options, :final answer):
        b
          ..writeln(question)
          ..writeln(options.join('\n'));
        // الجملة كاملة بالجواب الصحيح (`Rücksicht ___` ← `Rücksicht nehmen`).
        if (question.contains('___')) {
          b.writeln(question.replaceFirst('___', options[answer]));
        }
      case TrueFalseQuestion(:final statement):
        b.writeln(statement);
      case LetterQuestion(:final question):
        b.writeln(question);
      case TextQuestion(:final question, :final accepted):
        b
          ..writeln(question)
          ..writeln(accepted.first);
    }
  }

  for (final section in exam.sections) {
    switch (section) {
      case GrammarSection(:final parts):
        for (final p in parts) {
          p.questions.forEach(question);
        }
      case ReadingSection(:final parts):
        for (final p in parts) {
          for (final t in p.texts) {
            b
              ..writeln(t.heading ?? '')
              ..writeln(t.body);
          }
          p.questions.forEach(question);
        }
      case ListeningSection(:final parts):
        for (final p in parts) {
          for (final item in p.items) {
            for (final l in item.lines) {
              b.writeln(l.text);
            }
            item.questions.forEach(question);
          }
        }
      case WritingSection() || SpeakingSection():
        break;
    }
  }
  return '$b';
}

String _normalize(String s) =>
    ' ${s.toLowerCase().replaceAll(RegExp(r"[^a-zäöüß0-9']+"), ' ').trim()} ';

/// الكلمة موجودة في [text]: الكلمة ولا جمعها، ولا (للأفعال) تصريفها
/// المنتظم مع ich/du/er/ihr. كلمة فيها `…` (`weder … noch`): أجزاؤها بالترتيب.
bool containsWord(String text, Word word) {
  final t = _normalize(text);
  if (word.german.contains('…')) {
    final parts = word.german.split('…').map((p) => _normalize(p).trim());
    return RegExp(' ${parts.join(' (.* )?')} ').hasMatch(t);
  }
  // كلمات الجمع برك (die Eltern) تتكتب بأداتها.
  String bare(String s) =>
      _normalize(s).trim().replaceFirst(RegExp('^(der|die|das) '), '');
  final forms = <String>{
    bare(word.german),
    if (word.plural != null) bare(word.plural!),
  };
  final g = forms.first;
  if (!word.isNoun && !g.contains(' ') && g.endsWith('en') && g.length > 4) {
    final stem = g.substring(0, g.length - 2);
    forms.addAll(['${stem}e', '${stem}st', '${stem}t', '${stem}et']);
  }
  return forms.any((f) => t.contains(' $f '));
}
