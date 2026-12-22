import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 9 من C1: علم الجريمة.
const c1SubjectiveModalityNuancesWords = <Word>[
  Word(
    'anscheinend',
    'يبدو أنّ (وهو صحيح غالباً)',
    'Anscheinend hat niemand den Brief gelesen.',
    'يبدو أنّه لم يقرأ أحد الرسالة.',
  ),
  Word(
    'scheinbar',
    'ظاهرياً فقط',
    'Das Problem war nur scheinbar gelöst.',
    'حُلّت المشكلة ظاهرياً فقط.',
  ),
  Word(
    'mutmaßlich',
    'مشتبه به (لم يثبت بعد)',
    'Der Brief ist mutmaßlich gefälscht.',
    'يُشتبه في أنّ الرسالة مزوّرة.',
  ),
  Word(
    'mutmaßen',
    'يخمّن',
    'Man kann über die Gründe nur mutmaßen.',
    'لا يمكننا إلا أن نخمّن الأسباب.',
  ),
  Word.noun(
    _die,
    'Mutmaßung',
    'Mutmaßungen',
    'تخمين',
    'Das ist bisher nur eine Mutmaßung.',
    'هذا حتى الآن مجرّد تخمين.',
  ),
  Word.noun(
    _das,
    'Indiz',
    'Indizien',
    'قرينة (دليل غير مباشر)',
    'Ein einziges Indiz reicht dem Gericht nicht.',
    'قرينة واحدة لا تكفي المحكمة.',
  ),
  Word.noun(
    _die,
    'Kriminalität',
    null,
    'الإجرام',
    'Die Kriminalität in der Stadt ist gesunken.',
    'انخفض الإجرام في المدينة.',
  ),
  Word(
    'kriminell',
    'إجرامي',
    'Dieses Geschäft war von Anfang an kriminell.',
    'كان هذا العمل إجرامياً منذ البداية.',
  ),
  Word.noun(
    _die,
    'Straftat',
    'Straftaten',
    'عمل إجرامي (يعاقب عليه القانون)',
    'Betrug ist eine Straftat.',
    'الاحتيال عمل يعاقب عليه القانون.',
  ),
  Word.noun(
    _der,
    'Straftäter',
    'Straftäter',
    'مرتكب الجريمة',
    'Der Straftäter sitzt seit Mai im Gefängnis.',
    'مرتكب الجريمة في السجن منذ مايو.',
  ),
  Word.noun(
    _das,
    'Delikt',
    'Delikte',
    'مخالفة (جنحة)',
    'Für dieses Delikt muss er 500 Euro zahlen.',
    'عليه أن يدفع 500 يورو بسبب هذه الجنحة.',
  ),
  Word.noun(
    _die,
    'Fahndung',
    'Fahndungen',
    'البحث عن مطلوب',
    'Die Fahndung dauerte zwei Wochen.',
    'دام البحث عن المطلوب أسبوعين.',
  ),
  Word(
    'fahnden',
    'يلاحق (يبحث عن مجرم)',
    'Die Beamten fahnden nach einem roten Wagen.',
    'يبحث رجال الشرطة عن سيّارة حمراء.',
  ),
  Word.noun(
    _der,
    'Komplize',
    'Komplizen',
    'شريك في الجريمة',
    'Sein Komplize wartete draußen im Auto.',
    'كان شريكه في الجريمة ينتظر خارجاً في السيّارة.',
  ),
  Word.noun(
    _die,
    'Festnahme',
    'Festnahmen',
    'توقيف (اعتقال)',
    'Die Festnahme verlief ohne Probleme.',
    'تمّ التوقيف بلا مشاكل.',
  ),
];
