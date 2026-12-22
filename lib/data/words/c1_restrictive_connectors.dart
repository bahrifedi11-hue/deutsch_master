import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 3 من C1: التشريع وصياغة القوانين.
const c1RestrictiveConnectorsWords = <Word>[
  Word(
    'nur dass',
    'إلا أنّ (مع فرق واحد)',
    'Das Haus ist gleich, nur dass die Tür rot ist.',
    'البيت هو نفسه، إلا أنّ الباب أحمر.',
  ),
  Word(
    'wobei',
    'مع العلم أنّ',
    'Wir fahren früh los, wobei Tim noch schläft.',
    'ننطلق باكراً، مع العلم أنّ تيم ما زال نائماً.',
  ),
  Word(
    'allenfalls',
    'على الأكثر (في أحسن الأحوال)',
    'Das ist allenfalls ein kleiner Fehler.',
    'هذا خطأ صغير على الأكثر.',
  ),
  Word.noun(
    _das,
    'Gesetzgebungsverfahren',
    'Gesetzgebungsverfahren',
    'عملية التشريع',
    'Das Gesetzgebungsverfahren dauert oft Monate.',
    'كثيراً ما تدوم عملية التشريع شهوراً.',
  ),
  Word.noun(
    _der,
    'Gesetzentwurf',
    'Gesetzentwürfe',
    'مشروع قانون',
    'Der Gesetzentwurf wurde gestern vorgestellt.',
    'قُدّم مشروع القانون أمس.',
  ),
  Word(
    'verabschieden',
    'يُقرّ (قانوناً)',
    'Das Parlament will das Gesetz im Juni verabschieden.',
    'يريد البرلمان أن يُقرّ القانون في يونيو.',
  ),
  Word.noun(
    _die,
    'Verordnung',
    'Verordnungen',
    'مرسوم',
    'Die neue Verordnung gilt ab Montag.',
    'يسري المرسوم الجديد ابتداءً من الاثنين.',
  ),
  Word.noun(
    _der,
    'Paragraf',
    'Paragrafen',
    'مادّة قانونية',
    'Der Paragraf 5 regelt die Kosten.',
    'تنظّم المادّة 5 التكاليف.',
  ),
  Word.noun(
    _die,
    'Rechtslage',
    'Rechtslagen',
    'الوضع القانوني',
    'Die Rechtslage ist nicht eindeutig.',
    'الوضع القانوني ليس واضحاً.',
  ),
  Word(
    'rechtskräftig',
    'نهائي (حكم لا يُطعن فيه)',
    'Das Urteil ist seit gestern rechtskräftig.',
    'صار الحكم نهائياً منذ أمس.',
  ),
  Word.noun(
    _der,
    'Vorbehalt',
    'Vorbehalte',
    'تحفّظ',
    'Sie stimmte nur unter Vorbehalt zu.',
    'وافقت بتحفّظ فقط.',
  ),
  Word(
    'vorbehaltlich',
    'بشرط موافقة (رهناً بـ)',
    'Der Termin gilt vorbehaltlich Ihrer Zustimmung.',
    'الموعد قائم بشرط موافقتكم.',
  ),
  Word.noun(
    _die,
    'Ausnahmeregelung',
    'Ausnahmeregelungen',
    'قاعدة استثنائية',
    'Für Schwangere gibt es eine Ausnahmeregelung.',
    'هناك قاعدة استثنائية للحوامل.',
  ),
  Word.noun(
    _die,
    'Gesetzeslücke',
    'Gesetzeslücken',
    'ثغرة قانونية',
    'Die Firma nutzte eine Gesetzeslücke aus.',
    'استغلّت الشركة ثغرة قانونية.',
  ),
  Word.noun(
    _das,
    'Grundgesetz',
    null,
    'الدستور الألماني',
    'Das Grundgesetz garantiert die Freiheit der Presse.',
    'يضمن الدستور الألماني حرّية الصحافة.',
  ),
];
