import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 10 من B2: الخدمات والتوصيل.
const b2ReceivePassiveWords = <Word>[
  Word(
    'aushändigen',
    'يسلّم (باليد)',
    'Der Hausmeister händigt Ihnen die Schlüssel aus.',
    'يسلّمكم حارس العمارة المفاتيح.',
  ),
  Word(
    'zustellen',
    'يوصّل (بريداً)',
    'Die Post stellt Pakete auch samstags zu.',
    'يوصّل البريد الطرود يوم السبت أيضاً.',
  ),
  Word.noun(
    _die,
    'Zustellung',
    'Zustellungen',
    'توصيل (البريد)',
    'Die Zustellung dauert zwei Tage.',
    'يستغرق التوصيل يومين.',
  ),
  Word.noun(
    _der,
    'Kurier',
    'Kuriere',
    'ساعي توصيل',
    'Der Kurier klingelte zweimal.',
    'رنّ ساعي التوصيل الجرس مرتين.',
  ),
  Word.noun(
    _die,
    'Sendungsnummer',
    'Sendungsnummern',
    'رقم الشحنة',
    'Mit der Sendungsnummer finden Sie Ihr Paket.',
    'تجدون طردكم برقم الشحنة.',
  ),
  Word.noun(
    _die,
    'Dienstleistung',
    'Dienstleistungen',
    'خدمة (مدفوعة)',
    'Die Firma bietet viele Dienstleistungen an.',
    'تعرض الشركة خدمات كثيرة.',
  ),
  Word.noun(
    _der,
    'Dienstleister',
    'Dienstleister',
    'مقدّم خدمات',
    'Wir arbeiten mit einem neuen Dienstleister zusammen.',
    'نتعاون مع مقدّم خدمات جديد.',
  ),
  Word.noun(
    _der,
    'Kundendienst',
    'Kundendienste',
    'خدمة ما بعد البيع',
    'Der Kundendienst kommt morgen und repariert den Herd.',
    'تأتي خدمة ما بعد البيع غداً وتصلّح الموقد.',
  ),
  Word(
    'beauftragen',
    'يكلّف',
    'Sie hat einen Anwalt beauftragt.',
    'كلّفت محامياً.',
  ),
  Word.noun(
    _die,
    'Zuverlässigkeit',
    null,
    'موثوقية',
    'Unsere Kunden schätzen die Zuverlässigkeit der Firma.',
    'يقدّر زبائننا موثوقية الشركة.',
  ),
  Word.noun(
    _der,
    'Aufpreis',
    'Aufpreise',
    'زيادة على السعر',
    'Für eine schnelle Lieferung zahlt man einen Aufpreis.',
    'تُدفع زيادة على السعر مقابل التوصيل السريع.',
  ),
  Word.noun(
    _das,
    'Entgelt',
    'Entgelte',
    'أجر / مقابل مالي',
    'Das Entgelt wird am Monatsende gezahlt.',
    'يُدفع الأجر في آخر الشهر.',
  ),
  Word(
    'frankieren',
    'يلصق الطابع على',
    'Hast du den Brief schon frankiert?',
    'هل ألصقت الطابع على الرسالة؟',
  ),
  Word.noun(
    _das,
    'Porto',
    null,
    'أجرة البريد',
    'Das Porto für den Brief kostet einen Euro.',
    'أجرة البريد للرسالة يورو واحد.',
  ),
  Word.noun(
    _die,
    'Abholstation',
    'Abholstationen',
    'محطّة استلام الطرود',
    'Das Paket liegt in der Abholstation am Bahnhof.',
    'الطرد في محطّة الاستلام عند محطّة القطار.',
  ),
];
