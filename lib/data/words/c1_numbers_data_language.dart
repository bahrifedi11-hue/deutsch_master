import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 40 من C1: الذكاء الاصطناعي والبيانات.
const c1NumbersDataLanguageWords = <Word>[
  Word(
    'annähernd',
    'ما يقارب',
    'Der Bau kostete annähernd zwei Millionen.',
    'كلّف البناء ما يقارب مليونين.',
  ),
  Word(
    'schätzungsweise',
    'حسب التقدير',
    'Das Tier ist schätzungsweise 80 Jahre alt.',
    'عمر الحيوان نحو 80 سنة حسب التقدير.',
  ),
  Word.noun(
    _der,
    'Prozentpunkt',
    'Prozentpunkte',
    'نقطة مئوية',
    'Die Partei verlor nur einen Prozentpunkt.',
    'لم يخسر الحزب إلا نقطة مئوية واحدة.',
  ),
  Word.noun(
    _das,
    'Dreifache',
    null,
    'ثلاثة أضعاف',
    'Heute zahlt man das Dreifache.',
    'ندفع اليوم ثلاثة أضعاف.',
  ),
  Word(
    'die künstliche Intelligenz',
    'الذكاء الاصطناعي',
    'Die künstliche Intelligenz verändert viele Berufe.',
    'يغيّر الذكاء الاصطناعي مهناً كثيرة.',
  ),
  Word.noun(
    _der,
    'Algorithmus',
    'Algorithmen',
    'خوارزمية',
    'Ein Algorithmus entscheidet, was wir sehen.',
    'خوارزمية تقرّر ما نراه.',
  ),
  Word.noun(
    _die,
    'Datenmenge',
    'Datenmengen',
    'كمّية بيانات',
    'Der Computer verarbeitet jede Datenmenge.',
    'يعالج الحاسوب أيّ كمّية من البيانات.',
  ),
  Word.noun(
    _die,
    'Datenbank',
    'Datenbanken',
    'قاعدة بيانات',
    'Ihre Adresse steht in unserer Datenbank.',
    'عنوانكم في قاعدة بياناتنا.',
  ),
  Word.noun(
    _die,
    'Datenerhebung',
    'Datenerhebungen',
    'جمع البيانات',
    'Die Datenerhebung begann im März.',
    'بدأ جمع البيانات في مارس.',
  ),
  Word(
    'erheben',
    'يجمع (بيانات) أو يفرض (رسوماً)',
    'Die Stadt will neue Zahlen erheben.',
    'تريد المدينة أن تجمع أرقاماً جديدة.',
  ),
  Word.noun(
    _der,
    'Mittelwert',
    'Mittelwerte',
    'متوسّط حسابي',
    'Der Mittelwert liegt bei 7,5.',
    'المتوسّط الحسابي 7,5.',
  ),
  Word.noun(
    _die,
    'Abweichung',
    'Abweichungen',
    'انحراف (عن قيمة)',
    'Die Abweichung ist sehr klein.',
    'الانحراف صغير جدّاً.',
  ),
  Word(
    'abweichen',
    'ينحرف عن (يختلف)',
    'Das Ergebnis kann leicht abweichen.',
    'قد تختلف النتيجة قليلاً.',
  ),
  Word.noun(
    _die,
    'Fehlerquote',
    'Fehlerquoten',
    'نسبة الخطأ',
    'Die Fehlerquote liegt unter einem Prozent.',
    'نسبة الخطأ أقلّ من واحد بالمئة.',
  ),
  Word.noun(
    _die,
    'Wahrscheinlichkeit',
    'Wahrscheinlichkeiten',
    'احتمال',
    'Die Wahrscheinlichkeit für Regen ist hoch.',
    'احتمال المطر كبير.',
  ),
];
