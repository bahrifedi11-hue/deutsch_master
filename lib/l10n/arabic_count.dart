/// العدد والمعدود بالعربي: قاعدة وحدة للتطبيق الكل.
///
/// - 1: «سؤال واحد» (المفرد + واحد/واحدة).
/// - 2: المثنّى «سؤالان» (ولا «سؤالين» بعد حرف جرّ ولا مفعول: [oblique]).
/// - 3–10: الجمع «3 أسئلة».
/// - 11–99: المفرد المنصوب «15 سؤالاً».
/// - 100 وفوق: حسب آخر رقمين (803 أسئلة، 815 سؤالاً)، والمئات المضبوطة
///   (والـ101، 102) بالمفرد «100 سؤال».
/// - 0: الجمع «0 أسئلة».
library;

/// اسم معدود بأشكالو الكل.
class ArabicNoun {
  const ArabicNoun({
    required this.singular,
    required this.dual,
    required this.dualOblique,
    required this.plural,
    required this.accusative,
    this.feminine = false,
  });

  /// المفرد: «سؤال» (مع واحد، ومع 100، 200…).
  final String singular;

  /// المثنّى المرفوع: «سؤالان».
  final String dual;

  /// المثنّى المجرور والمنصوب: «سؤالين».
  final String dualOblique;

  /// الجمع: «أسئلة» (3–10).
  final String plural;

  /// المفرد المنصوب: «سؤالاً» (11–99).
  final String accusative;

  /// «واحدة» بدل «واحد».
  final bool feminine;
}

/// «سؤال واحد»، «سؤالان»، «3 أسئلة»، «15 سؤالاً»، «100 سؤال».
String countOf(int n, ArabicNoun noun, {bool oblique = false}) {
  if (n == 1) return '${noun.singular} ${noun.feminine ? 'واحدة' : 'واحد'}';
  if (n == 2) return oblique ? noun.dualOblique : noun.dual;
  return '$n ${countedForm(n, noun)}';
}

/// شكل الاسم بعد العدد [n] (من غير العدد)، للنصوص اللي العدد مكتوب فيها
/// وحدو (رقم كبير وتحتو الاسم): 1 «يوم متتالٍ»، 2 «يومان متتاليان»،
/// 5 «أيام متتالية».
String countedForm(int n, ArabicNoun noun) {
  if (n == 0) return noun.plural;
  if (n == 1) return noun.singular;
  if (n == 2) return noun.dual;
  final rest = n % 100;
  if (n >= 100 && rest <= 2) return noun.singular;
  if (rest >= 3 && rest <= 10) return noun.plural;
  if (rest >= 11) return noun.accusative;
  return noun.singular;
}

/// الأسماء المعدودة في التطبيق.
abstract final class Nouns {
  static const question = ArabicNoun(
    singular: 'سؤال',
    dual: 'سؤالان',
    dualOblique: 'سؤالين',
    plural: 'أسئلة',
    accusative: 'سؤالاً',
  );
  static const minute = ArabicNoun(
    singular: 'دقيقة',
    dual: 'دقيقتان',
    dualOblique: 'دقيقتين',
    plural: 'دقائق',
    accusative: 'دقيقة',
    feminine: true,
  );
  static const second = ArabicNoun(
    singular: 'ثانية',
    dual: 'ثانيتان',
    dualOblique: 'ثانيتين',
    plural: 'ثوانٍ',
    accusative: 'ثانية',
    feminine: true,
  );
  static const point = ArabicNoun(
    singular: 'نقطة',
    dual: 'نقطتان',
    dualOblique: 'نقطتين',
    plural: 'نقاط',
    accusative: 'نقطة',
    feminine: true,
  );
  static const word = ArabicNoun(
    singular: 'كلمة',
    dual: 'كلمتان',
    dualOblique: 'كلمتين',
    plural: 'كلمات',
    accusative: 'كلمة',
    feminine: true,
  );
  static const card = ArabicNoun(
    singular: 'بطاقة',
    dual: 'بطاقتان',
    dualOblique: 'بطاقتين',
    plural: 'بطاقات',
    accusative: 'بطاقة',
    feminine: true,
  );
  static const text = ArabicNoun(
    singular: 'نص',
    dual: 'نصان',
    dualOblique: 'نصين',
    plural: 'نصوص',
    accusative: 'نصاً',
  );
  static const lesson = ArabicNoun(
    singular: 'درس',
    dual: 'درسان',
    dualOblique: 'درسين',
    plural: 'دروس',
    accusative: 'درساً',
  );
  static const exercise = ArabicNoun(
    singular: 'تمرين',
    dual: 'تمرينان',
    dualOblique: 'تمرينين',
    plural: 'تمارين',
    accusative: 'تمريناً',
  );
  static const attempt = ArabicNoun(
    singular: 'محاولة',
    dual: 'محاولتان',
    dualOblique: 'محاولتين',
    plural: 'محاولات',
    accusative: 'محاولة',
    feminine: true,
  );
  static const exam = ArabicNoun(
    singular: 'امتحان',
    dual: 'امتحانان',
    dualOblique: 'امتحانين',
    plural: 'امتحانات',
    accusative: 'امتحاناً',
  );
  static const day = ArabicNoun(
    singular: 'يوم',
    dual: 'يومان',
    dualOblique: 'يومين',
    plural: 'أيام',
    accusative: 'يوماً',
  );
  static const week = ArabicNoun(
    singular: 'أسبوع',
    dual: 'أسبوعان',
    dualOblique: 'أسبوعين',
    plural: 'أسابيع',
    accusative: 'أسبوعاً',
  );
  static const time = ArabicNoun(
    singular: 'مرة',
    dual: 'مرتان',
    dualOblique: 'مرتين',
    plural: 'مرات',
    accusative: 'مرة',
    feminine: true,
  );
  static const task = ArabicNoun(
    singular: 'مهمة',
    dual: 'مهمتان',
    dualOblique: 'مهمتين',
    plural: 'مهام',
    accusative: 'مهمة',
    feminine: true,
  );
  static const writingTask = ArabicNoun(
    singular: 'مهمة كتابة',
    dual: 'مهمتا كتابة',
    dualOblique: 'مهمتي كتابة',
    plural: 'مهام كتابة',
    accusative: 'مهمة كتابة',
    feminine: true,
  );
  static const readyExam = ArabicNoun(
    singular: 'امتحان جاهز',
    dual: 'امتحانان جاهزان',
    dualOblique: 'امتحانين جاهزين',
    plural: 'امتحانات جاهزة',
    accusative: 'امتحاناً جاهزاً',
  );
  static const consecutiveDay = ArabicNoun(
    singular: 'يوم متتالٍ',
    dual: 'يومان متتاليان',
    dualOblique: 'يومين متتاليين',
    plural: 'أيام متتالية',
    accusative: 'يوماً متتالياً',
  );
  static const correctAnswer = ArabicNoun(
    singular: 'إجابة صحيحة',
    dual: 'إجابتان صحيحتان',
    dualOblique: 'إجابتين صحيحتين',
    plural: 'إجابات صحيحة',
    accusative: 'إجابة صحيحة',
    feminine: true,
  );
}
