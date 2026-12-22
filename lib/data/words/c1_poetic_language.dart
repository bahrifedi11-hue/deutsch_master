import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 42 من C1: الشعر والطبيعة.
const c1PoeticLanguageWords = <Word>[
  Word.noun(
    _die,
    'Lyrik',
    null,
    'الشعر (نوع أدبي)',
    'Die Lyrik dieser Zeit ist dunkel.',
    'شعر ذلك الزمن قاتم.',
  ),
  Word.noun(
    _der,
    'Lyriker',
    'Lyriker',
    'شاعر (غنائي)',
    'Der Lyriker schrieb über den Herbst.',
    'كتب الشاعر عن الخريف.',
  ),
  Word.noun(
    _die,
    'Lyrikerin',
    'Lyrikerinnen',
    'شاعرة',
    'Die Lyrikerin liest heute ihre neuen Gedichte.',
    'تقرأ الشاعرة اليوم قصائدها الجديدة.',
  ),
  Word(
    'lyrisch',
    'شعري (وجداني)',
    'Ihr neuer Roman klingt fast lyrisch.',
    'تبدو روايتها الجديدة شعرية تقريباً.',
  ),
  Word.noun(
    _der,
    'Reim',
    'Reime',
    'قافية',
    'Dieser Reim ist sehr einfach.',
    'هذه القافية بسيطة جدّاً.',
  ),
  Word(
    'sich reimen',
    'يتّفق في القافية',
    '„Baum“ und „Traum“ reimen sich.',
    '«Baum» و«Traum» لهما القافية نفسها.',
  ),
  Word.noun(
    _der,
    'Vers',
    'Verse',
    'بيت شعر',
    'Der letzte Vers ist der schönste.',
    'البيت الأخير هو الأجمل.',
  ),
  Word.noun(
    _die,
    'Strophe',
    'Strophen',
    'مقطع (من قصيدة أو أغنية)',
    'Jede Strophe hat vier Verse.',
    'في كل مقطع أربعة أبيات.',
  ),
  Word.noun(
    _das,
    'Versmaß',
    'Versmaße',
    'وزن الشعر',
    'Das Versmaß ist regelmäßig.',
    'وزن الشعر منتظم.',
  ),
  Word.noun(
    _das,
    'Antlitz',
    'Antlitze',
    'محيّا (وجه، شعرياً)',
    'Ihr Antlitz war blass wie der Mond.',
    'كان محيّاها شاحباً كالقمر.',
  ),
  Word.noun(
    _die,
    'Wehmut',
    null,
    'شجن (حزن على ما مضى)',
    'Voller Wehmut dachte er an seine Kindheit.',
    'فكّر في طفولته وقلبه مليء بالشجن.',
  ),
  Word('wehmütig', 'بشجن', 'Sie lächelte wehmütig.', 'ابتسمت بشجن.'),
  Word(
    'sehnsüchtig',
    'مشتاق',
    'Er schaute sehnsüchtig aufs Meer.',
    'نظر إلى البحر مشتاقاً.',
  ),
  Word.noun(
    _die,
    'Melancholie',
    null,
    'كآبة هادئة',
    'Eine leise Melancholie liegt über dem Lied.',
    'في الأغنية كآبة هادئة.',
  ),
  Word(
    'melancholisch',
    'كئيب (المزاج)',
    'Im Herbst werde ich oft melancholisch.',
    'كثيراً ما يصير مزاجي كئيباً في الخريف.',
  ),
];
