import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 15 من B2: العلم والدراسات.
const b2CitingSourcesWords = <Word>[
  Word(
    'zufolge',
    'بحسب (بعد الاسم)',
    'Dem Bericht zufolge gab es keine Fehler.',
    'حسب التقرير لم تكن هناك أخطاء.',
  ),
  Word.noun(
    _die,
    'Angabe',
    'Angaben',
    'معلومة (مقدَّمة)',
    'Bitte prüfen Sie Ihre Angaben noch einmal.',
    'راجع معلوماتك مرة أخرى من فضلك.',
  ),
  Word.noun(
    _die,
    'Studie',
    'Studien',
    'دراسة (علمية)',
    'An der Studie nahmen tausend Menschen teil.',
    'شارك في الدراسة ألف شخص.',
  ),
  Word.noun(
    _der,
    'Wissenschaftler',
    'Wissenschaftler',
    'عالِم',
    'Der Wissenschaftler arbeitet an einem neuen Medikament.',
    'يعمل العالِم على دواء جديد.',
  ),
  Word.noun(
    _die,
    'Wissenschaftlerin',
    'Wissenschaftlerinnen',
    'عالِمة',
    'Die Wissenschaftlerin bekam einen wichtigen Preis.',
    'حصلت العالِمة على جائزة مهمّة.',
  ),
  Word.noun(
    _die,
    'Stichprobe',
    'Stichproben',
    'عيّنة',
    'Die Stichprobe war leider zu klein.',
    'كانت العيّنة صغيرة جداً للأسف.',
  ),
  Word.noun(
    _der,
    'Befragte',
    'Befragten',
    'مشارك في استطلاع',
    'Jeder zweite Befragte war zufrieden.',
    'نصف المشاركين في الاستطلاع كانوا راضين.',
    feminineToo: true,
  ),
  Word(
    'befragen',
    'يستطلع رأي',
    'Man befragte 500 Studenten zu ihrem Alltag.',
    'سُئل 500 طالب عن حياتهم اليومية.',
  ),
  Word.noun(
    _die,
    'Hypothese',
    'Hypothesen',
    'فرضية',
    'Die Forscher prüfen ihre Hypothese im Labor.',
    'يختبر الباحثون فرضيتهم في المختبر.',
  ),
  Word.noun(
    _die,
    'Erkenntnis',
    'Erkenntnisse',
    'معرفة جديدة (نتيجة بحث)',
    'Diese Erkenntnis veränderte die Medizin.',
    'غيّرت هذه المعرفة الجديدة الطبّ.',
  ),
  Word(
    'nachweisen',
    'يثبت (بدليل)',
    'Man kann die Wirkung noch nicht nachweisen.',
    'لا يمكن إثبات التأثير بعد.',
  ),
  Word.noun(
    _die,
    'Auswertung',
    'Auswertungen',
    'تحليل (البيانات)',
    'Die Auswertung der Daten dauert mehrere Monate.',
    'يستغرق تحليل البيانات عدّة أشهر.',
  ),
  Word(
    'auswerten',
    'يحلّل (البيانات)',
    'Wir werten gerade die Fragebögen aus.',
    'نحلّل الآن الاستبيانات.',
  ),
  Word.noun(
    _das,
    'Forschungsergebnis',
    'Forschungsergebnisse',
    'نتيجة البحث',
    'Das Forschungsergebnis stand sofort in der Presse.',
    'ظهرت نتيجة البحث في الصحافة فوراً.',
  ),
  Word(
    'umstritten',
    'مثير للجدل',
    'Die Methode ist unter Experten umstritten.',
    'الطريقة مثيرة للجدل بين الخبراء.',
  ),
];
