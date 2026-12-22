import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 17 من C1: الاختراعات التي غيّرت العالم.
const c1RelativeContinuingWords = <Word>[
  Word(
    'weshalb',
    'ولهذا السبب',
    'Ich war krank, weshalb ich nicht kommen konnte.',
    'كنت مريضاً، ولهذا السبب لم أستطع المجيء.',
  ),
  Word(
    'wodurch',
    'وبواسطة ذلك (وبذلك)',
    'Er übte täglich, wodurch er sicherer wurde.',
    'تدرّب يومياً، وبذلك صار أكثر ثقة.',
  ),
  Word(
    'woraufhin',
    'فعلى إثر ذلك',
    'Sie klopfte, woraufhin jemand öffnete.',
    'طرقت الباب، ففتح أحدهم على إثر ذلك.',
  ),
  Word.noun(
    _die,
    'Dampfmaschine',
    'Dampfmaschinen',
    'آلة بخارية',
    'Die Dampfmaschine veränderte die Arbeit.',
    'غيّرت الآلة البخارية العمل.',
  ),
  Word.noun(
    _die,
    'Industrialisierung',
    null,
    'التصنيع (الثورة الصناعية)',
    'Mit der Industrialisierung wuchsen die Städte.',
    'كبرت المدن مع التصنيع.',
  ),
  Word.noun(
    _der,
    'Buchdruck',
    null,
    'طباعة الكتب',
    'Der Buchdruck machte Wissen billiger.',
    'جعلت طباعة الكتب المعرفة أرخص.',
  ),
  Word.noun(
    _das,
    'Patent',
    'Patente',
    'براءة اختراع',
    'Sie hat ein Patent auf ihre Lampe.',
    'عندها براءة اختراع لمصباحها.',
  ),
  Word(
    'patentieren',
    'يسجّل براءة اختراع',
    'Er ließ seine Erfindung patentieren.',
    'سجّل براءة اختراع لابتكاره.',
  ),
  Word(
    'bahnbrechend',
    'رائد (يفتح طريقاً جديداً)',
    'Ihre Entdeckung war bahnbrechend.',
    'كان اكتشافها رائداً.',
  ),
  Word.noun(
    _der,
    'Pionier',
    'Pioniere',
    'رائد (أول من يفعل)',
    'Er war ein Pionier der Fotografie.',
    'كان رائداً في التصوير.',
  ),
  Word.noun(
    _die,
    'Pionierin',
    'Pionierinnen',
    'رائدة',
    'Als Pionierin der Luftfahrt wurde sie berühmt.',
    'اشتُهرت كرائدة في الطيران.',
  ),
  Word.noun(
    _der,
    'Meinungsumschwung',
    'Meinungsumschwünge',
    'تحوّل في الرأي',
    'Nach dem Unfall kam es zu einem Meinungsumschwung.',
    'بعد الحادث حدث تحوّل في الرأي.',
  ),
  Word(
    'revolutionieren',
    'يُحدث ثورة في',
    'Das Handy sollte unseren Alltag revolutionieren.',
    'كان على الهاتف أن يُحدث ثورة في حياتنا اليومية.',
  ),
  Word.noun(
    _die,
    'Revolution',
    'Revolutionen',
    'ثورة',
    'Die Revolution begann auf dem Marktplatz.',
    'بدأت الثورة في ساحة السوق.',
  ),
  Word.noun(
    _die,
    'Errungenschaft',
    'Errungenschaften',
    'إنجاز (للمجتمع)',
    'Das Wahlrecht für Frauen ist eine wichtige Errungenschaft.',
    'حقّ النساء في التصويت إنجاز مهمّ.',
  ),
];
