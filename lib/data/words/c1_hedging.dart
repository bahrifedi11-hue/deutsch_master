import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 10 من C1: الطبّ والأخلاق.
const c1HedgingWords = <Word>[
  Word(
    'tendenziell',
    'يميل إلى (في العموم)',
    'Die Preise steigen tendenziell weiter.',
    'تميل الأسعار إلى مواصلة الارتفاع.',
  ),
  Word(
    'gewissermaßen',
    'نوعاً ما (كأنّه)',
    'Das Buch ist gewissermaßen ein Tagebuch.',
    'الكتاب نوعاً ما يوميّات.',
  ),
  Word(
    'unter Umständen',
    'في بعض الظروف',
    'Das kann unter Umständen gefährlich sein.',
    'قد يكون هذا خطيراً في بعض الظروف.',
  ),
  Word(
    'genau genommen',
    'بالمعنى الدقيق',
    'Genau genommen hat er nicht gelogen.',
    'بالمعنى الدقيق لم يكذب.',
  ),
  Word(
    'im engeren Sinne',
    'بالمعنى الضيّق',
    'Das ist im engeren Sinne keine Krankheit.',
    'هذا بالمعنى الضيّق ليس مرضاً.',
  ),
  Word.noun(
    _die,
    'Ethik',
    null,
    'علم الأخلاق',
    'In der Ethik fragt man, was richtig ist.',
    'في علم الأخلاق نسأل ما هو الصواب.',
  ),
  Word(
    'ethisch',
    'أخلاقي (من ناحية المبدأ)',
    'Ist das ethisch vertretbar?',
    'هل هذا مقبول أخلاقياً؟',
  ),
  Word.noun(
    _die,
    'Sterbehilfe',
    null,
    'القتل الرحيم',
    'Über Sterbehilfe wird seit Jahren diskutiert.',
    'يُناقَش القتل الرحيم منذ سنوات.',
  ),
  Word.noun(
    _die,
    'Gentechnik',
    null,
    'الهندسة الوراثية',
    'Die Gentechnik verändert Pflanzen.',
    'الهندسة الوراثية تغيّر النباتات.',
  ),
  Word(
    'gentechnisch',
    'معدّل وراثياً',
    'Dieser Mais ist gentechnisch verändert.',
    'هذه الذرة معدّلة وراثياً.',
  ),
  Word.noun(
    _das,
    'Erbgut',
    null,
    'المادّة الوراثية',
    'Das Erbgut steckt in jeder Zelle.',
    'المادّة الوراثية موجودة في كل خليّة.',
  ),
  Word.noun(
    _die,
    'Stammzelle',
    'Stammzellen',
    'خليّة جذعية',
    'Aus einer Stammzelle können andere Zellen entstehen.',
    'يمكن أن تنشأ من الخليّة الجذعية خلايا أخرى.',
  ),
  Word.noun(
    _der,
    'Tierversuch',
    'Tierversuche',
    'تجربة على الحيوانات',
    'Für diese Creme gab es keinen Tierversuch.',
    'لم تُجرَ لهذا المرهم أيّ تجربة على الحيوانات.',
  ),
  Word.noun(
    _die,
    'Patientenverfügung',
    'Patientenverfügungen',
    'وصيّة طبّية (قرارات المريض مسبقاً)',
    'Meine Mutter hat eine Patientenverfügung geschrieben.',
    'كتبت أمّي وصيّة طبّية.',
  ),
  Word.noun(
    _die,
    'Organspende',
    'Organspenden',
    'التبرّع بالأعضاء',
    'Eine Organspende kann Leben retten.',
    'التبرّع بالأعضاء قد ينقذ حياة.',
  ),
];
