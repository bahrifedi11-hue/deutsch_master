import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 40 من B2: اللغة المحكية واللهجات.
const b2ModalParticlesWords = <Word>[
  Word(
    'halt',
    'هكذا (لا يمكن تغييره)',
    'Das ist halt der Preis für die Freiheit.',
    'هذا هو ثمن الحرّية، ماذا نفعل؟',
  ),
  Word(
    'eben',
    'إذن (ليس هناك حلّ آخر)',
    'Wenn du nicht willst, gehe ich eben allein.',
    'إذا كنت لا تريد فسأذهب وحدي إذن.',
  ),
  Word.noun(
    _der,
    'Dialekt',
    'Dialekte',
    'لهجة',
    'In Bayern sprechen viele Dialekt.',
    'يتكلّم كثيرون في بافاريا باللهجة.',
  ),
  Word.noun(
    _die,
    'Mundart',
    'Mundarten',
    'لهجة محلّية',
    'Diese Mundart verstehen nur die Leute aus dem Tal.',
    'لا يفهم هذه اللهجة المحلّية إلا أهل الوادي.',
  ),
  Word.noun(
    _die,
    'Umgangssprache',
    'Umgangssprachen',
    'لغة محكية',
    'Dieses Wort gehört zur Umgangssprache.',
    'هذه الكلمة من اللغة المحكية.',
  ),
  Word(
    'umgangssprachlich',
    'محكيّ (عامّي)',
    'Der Brief klingt zu umgangssprachlich.',
    'تبدو الرسالة عامّية أكثر من اللازم.',
  ),
  Word.noun(
    _die,
    'Hochsprache',
    'Hochsprachen',
    'لغة فصحى',
    'In den Nachrichten hört man Hochsprache.',
    'نسمع في الأخبار اللغة الفصحى.',
  ),
  Word.noun(
    _der,
    'Akzent',
    'Akzente',
    'لكنة',
    'Er spricht Deutsch mit einem leichten Akzent.',
    'يتكلّم الألمانية بلكنة خفيفة.',
  ),
  Word.noun(
    _der,
    'Tonfall',
    null,
    'نبرة الكلام',
    'Ihr Tonfall war plötzlich sehr kalt.',
    'صارت نبرة كلامها باردة جداً فجأة.',
  ),
  Word.noun(
    _die,
    'Betonung',
    'Betonungen',
    'نبر (في الكلمة)',
    'Die Betonung liegt auf der ersten Silbe.',
    'النبر على المقطع الأول.',
  ),
  Word(
    'betonen',
    'يشدّد على (بالنبر أو الرأي)',
    'Betonen Sie das Wort am Ende!',
    'ضع النبر على آخر الكلمة!',
  ),
  Word(
    'nuscheln',
    'يتمتم (لا يوضّح كلامه)',
    'Ich verstehe dich nicht, du nuschelst.',
    'لا أفهمك، أنت تتمتم.',
  ),
  Word(
    'plaudern',
    'يدردش',
    'Wir plauderten bei einer Tasse Tee.',
    'دردشنا مع فنجان شاي.',
  ),
  Word.noun(
    _das,
    'Geplauder',
    null,
    'دردشة',
    'Das Geplauder am Nebentisch störte ihn.',
    'أزعجته الدردشة على الطاولة المجاورة.',
  ),
  Word.noun(
    _der,
    'Wortschatz',
    'Wortschätze',
    'حصيلة المفردات',
    'Durch Lesen wächst der Wortschatz.',
    'تنمو حصيلة المفردات بالقراءة.',
  ),
];
