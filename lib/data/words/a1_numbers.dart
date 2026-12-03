import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 1 من A1: العشرات والمئات والآلاف، والحساب.
const a1NumbersWords = <Word>[
  Word(
    'dreißig',
    'ثلاثون',
    'Der Monat hat dreißig Tage.',
    'الشهر فيه ثلاثون يوماً.',
  ),
  Word(
    'vierzig',
    'أربعون',
    'Mein Onkel ist vierzig Jahre alt.',
    'عمر عمّي أربعون سنة.',
  ),
  Word(
    'fünfzig',
    'خمسون',
    'Die Jacke kostet fünfzig Euro.',
    'ثمن السترة خمسون يورو.',
  ),
  Word(
    'sechzig',
    'ستون',
    'Eine Stunde hat sechzig Minuten.',
    'الساعة فيها ستون دقيقة.',
  ),
  Word('siebzig', 'سبعون', 'Mein Opa ist siebzig.', 'جدّي عمره سبعون سنة.'),
  Word(
    'achtzig',
    'ثمانون',
    'Im Kurs sind achtzig Seiten.',
    'في الدورة ثمانون صفحة.',
  ),
  Word(
    'neunzig',
    'تسعون',
    'Das Spiel dauert neunzig Minuten.',
    'المباراة تستمرّ تسعين دقيقة.',
  ),
  Word(
    'hundert',
    'مئة',
    'Das Handy kostet hundert Euro.',
    'ثمن الهاتف مئة يورو.',
  ),
  Word(
    'tausend',
    'ألف',
    'In unserem Dorf wohnen tausend Menschen.',
    'في قريتنا يسكن ألف شخص.',
  ),
  Word.noun(
    _die,
    'Million',
    'Millionen',
    'مليون',
    'Die Stadt hat eine Million Einwohner.',
    'في المدينة مليون نسمة.',
  ),
  Word.noun(
    _die,
    'Hälfte',
    'Hälften',
    'نصف',
    'Die Hälfte von zehn ist fünf.',
    'نصف العشرة خمسة.',
  ),
  Word(
    'plus',
    'زائد',
    'Drei plus vier ist sieben.',
    'ثلاثة زائد أربعة يساوي سبعة.',
  ),
  Word(
    'minus',
    'ناقص',
    'Zehn minus zwei ist acht.',
    'عشرة ناقص اثنين يساوي ثمانية.',
  ),
  Word(
    'mal',
    'ضرب (×)',
    'Zwei mal fünf ist zehn.',
    'اثنان ضرب خمسة يساوي عشرة.',
  ),
  Word('rechnen', 'يحسب', 'Mein Sohn rechnet gern.', 'ابني يحبّ الحساب.'),
  Word(
    'ungefähr',
    'تقريباً',
    'Die Fahrt dauert ungefähr zwanzig Minuten.',
    'الرحلة تستغرق عشرين دقيقة تقريباً.',
  ),
  Word(
    'genau',
    'بالضبط',
    'Es kostet genau zehn Euro.',
    'ثمنه عشرة يوروهات بالضبط.',
  ),
  Word(
    'wie viele',
    'كم (للمعدود)',
    'Wie viele Kinder hast du?',
    'كم طفلاً عندك؟',
  ),
  Word.noun(
    _die,
    'Menge',
    'Mengen',
    'كمية',
    'Das ist eine große Menge.',
    'هذه كمية كبيرة.',
  ),
  Word.noun(
    _das,
    'Prozent',
    'Prozente',
    'بالمئة',
    'Heute gibt es zwanzig Prozent Rabatt.',
    'اليوم يوجد تخفيض بعشرين بالمئة.',
  ),
  Word.noun(
    _der,
    'Cent',
    'Cent',
    'سنت',
    'Ein Euro hat hundert Cent.',
    'اليورو فيه مئة سنت.',
  ),
  Word.noun(
    _das,
    'Ergebnis',
    'Ergebnisse',
    'نتيجة',
    'Das Ergebnis ist richtig.',
    'النتيجة صحيحة.',
  ),
  Word.noun(
    _der,
    'Rest',
    'Reste',
    'الباقي',
    'Den Rest bezahle ich morgen.',
    'الباقي أدفعه غداً.',
  ),
];
