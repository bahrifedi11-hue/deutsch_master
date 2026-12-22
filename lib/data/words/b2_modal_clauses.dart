import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 45 من B2: التغذية وصناعة الطعام.
const b2ModalClausesWords = <Word>[
  Word(
    'ohne dass',
    'بلا أن (بفاعل مختلف)',
    'Er hat bezahlt, ohne dass ich es wusste.',
    'دفع بلا علمي.',
  ),
  Word(
    'anstatt dass',
    'بدلاً من أن (بفاعل مختلف)',
    'Anstatt dass wir streiten, sollten wir reden.',
    'علينا أن نتحدّث بدلاً من أن نتشاجر.',
  ),
  Word(
    'derart',
    'إلى هذه الدرجة',
    'Der Käse roch derart stark, dass alle gingen.',
    'كانت رائحة الجبن قويّة إلى درجة أنّ الجميع ذهبوا.',
  ),
  Word.noun(
    _das,
    'Lebensmittelgesetz',
    'Lebensmittelgesetze',
    'قانون الأغذية',
    'Das Lebensmittelgesetz schützt die Verbraucher.',
    'يحمي قانون الأغذية المستهلكين.',
  ),
  Word.noun(
    _der,
    'Zusatzstoff',
    'Zusatzstoffe',
    'مادّة مضافة (إلى الطعام)',
    'In dieser Wurst sind viele Zusatzstoffe.',
    'في هذه النقانق موادّ مضافة كثيرة.',
  ),
  Word.noun(
    _der,
    'Farbstoff',
    'Farbstoffe',
    'مادّة ملوّنة',
    'Der Farbstoff macht das Eis rot.',
    'المادّة الملوّنة تجعل المثلّجات حمراء.',
  ),
  Word.noun(
    _der,
    'Geschmacksverstärker',
    'Geschmacksverstärker',
    'مادّة معزّزة للنكهة',
    'Diese Suppe enthält keinen Geschmacksverstärker.',
    'لا يحتوي هذا الحساء على مادّة معزّزة للنكهة.',
  ),
  Word.noun(
    _das,
    'Konservierungsmittel',
    'Konservierungsmittel',
    'مادّة حافظة',
    'Ohne Konservierungsmittel wird der Saft schnell schlecht.',
    'يفسد العصير بسرعة بلا مادّة حافظة.',
  ),
  Word(
    'haltbar',
    'يُحفظ مدّة طويلة',
    'Trockene Nudeln sind lange haltbar.',
    'المعكرونة الجافّة تُحفظ مدّة طويلة.',
  ),
  Word.noun(
    _die,
    'Haltbarkeit',
    null,
    'مدّة الصلاحية',
    'Die Haltbarkeit steht auf der Packung.',
    'مدّة الصلاحية مكتوبة على العبوة.',
  ),
  Word.noun(
    _die,
    'Zutatenliste',
    'Zutatenlisten',
    'قائمة المكوّنات',
    'Lesen Sie vor dem Kauf die Zutatenliste!',
    'اقرؤوا قائمة المكوّنات قبل الشراء!',
  ),
  Word.noun(
    _die,
    'Massentierhaltung',
    null,
    'تربية الحيوانات المكثّفة',
    'Viele kritisieren die Massentierhaltung.',
    'ينتقد كثيرون تربية الحيوانات المكثّفة.',
  ),
  Word(
    'artgerecht',
    'ملائم لطبيعة الحيوان',
    'Auf diesem Hof leben die Kühe artgerecht.',
    'تعيش الأبقار في هذه المزرعة بما يلائم طبيعتها.',
  ),
  Word.noun(
    _der,
    'Schlachthof',
    'Schlachthöfe',
    'مسلخ',
    'Der Schlachthof liegt außerhalb der Stadt.',
    'يقع المسلخ خارج المدينة.',
  ),
  Word.noun(
    _die,
    'Mangelernährung',
    null,
    'سوء التغذية',
    'Mangelernährung macht Kinder krank.',
    'يسبّب سوء التغذية المرض للأطفال.',
  ),
];
