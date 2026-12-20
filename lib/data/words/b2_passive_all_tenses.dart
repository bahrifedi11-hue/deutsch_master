import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;

/// كلمات الدرس 6 من B2: الطبّ والعلاج.
const b2PassiveAllTensesWords = <Word>[
  Word.noun(
    _der,
    'Eingriff',
    'Eingriffe',
    'تدخّل جراحي',
    'Der Eingriff dauert nur zwanzig Minuten.',
    'يستغرق التدخّل الجراحي عشرين دقيقة فقط.',
  ),
  Word.noun(
    _die,
    'Narkose',
    'Narkosen',
    'تخدير كامل',
    'Nach der Narkose war ihr ein bisschen übel.',
    'بعد التخدير شعرت بغثيان خفيف.',
  ),
  Word.noun(
    _die,
    'Diagnose',
    'Diagnosen',
    'تشخيص',
    'Die Diagnose war für alle eine Überraschung.',
    'كان التشخيص مفاجأة للجميع.',
  ),
  Word(
    'diagnostizieren',
    'يشخّص',
    'Der Arzt diagnostizierte eine Allergie.',
    'شخّص الطبيب حساسية.',
  ),
  Word.noun(
    _die,
    'Genesung',
    null,
    'شفاء',
    'Wir wünschen dir eine schnelle Genesung!',
    'نتمنّى لك الشفاء العاجل!',
  ),
  Word(
    'genesen',
    'يتعافى',
    'Nach drei Wochen war er völlig genesen.',
    'بعد ثلاثة أسابيع كان قد تعافى تماماً.',
  ),
  Word.noun(
    _der,
    'Befund',
    'Befunde',
    'نتيجة الفحص الطبي',
    'Der Befund kommt morgen aus dem Labor.',
    'تأتي نتيجة الفحص غداً من المختبر.',
  ),
  Word(
    'chronisch',
    'مزمن',
    'Sie leidet an chronischen Rückenschmerzen.',
    'تعاني من آلام مزمنة في الظهر.',
  ),
  Word.noun(
    _der,
    'Krankheitsverlauf',
    'Krankheitsverläufe',
    'تطوّر المرض',
    'Der Krankheitsverlauf war zum Glück leicht.',
    'كان تطوّر المرض خفيفاً لحسن الحظ.',
  ),
  Word(
    'lindern',
    'يخفّف (الألم)',
    'Diese Salbe lindert die Schmerzen.',
    'يخفّف هذا المرهم الآلام.',
  ),
  Word.noun(
    _die,
    'Nebenwirkung',
    'Nebenwirkungen',
    'أثر جانبي',
    'Das Medikament hat kaum Nebenwirkungen.',
    'ليس للدواء آثار جانبية تُذكر.',
  ),
  Word(
    'ambulant',
    'بلا مبيت في المستشفى',
    'Er wurde ambulant behandelt und ging am selben Tag nach Hause.',
    'عولج بلا مبيت وعاد إلى البيت في اليوم نفسه.',
  ),
  Word(
    'stationär',
    'مع الإقامة في المستشفى',
    'Sie wurde eine Woche stationär behandelt.',
    'عولجت أسبوعاً مع الإقامة في المستشفى.',
  ),
  Word.noun(
    _die,
    'Vorsorgeuntersuchung',
    'Vorsorgeuntersuchungen',
    'فحص وقائي',
    'Gehen Sie einmal im Jahr zur Vorsorgeuntersuchung!',
    'اذهبوا مرة في السنة إلى الفحص الوقائي!',
  ),
  Word.noun(
    _der,
    'Facharzt',
    'Fachärzte',
    'طبيب مختصّ',
    'Mein Hausarzt hat mich zu einem Facharzt geschickt.',
    'أرسلني طبيب العائلة إلى طبيب مختصّ.',
  ),
];
