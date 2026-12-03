import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;

/// كلمات الدرس 8: الضمائر وأفعال يومية.
const a0PronounsWords = <Word>[
  Word('ich', 'أنا', 'Ich bin Leila.', 'أنا ليلى.'),
  Word('du', 'أنتَ / أنتِ', 'Du bist nett.', 'أنت لطيف.'),
  Word('er', 'هو', 'Er ist mein Lehrer.', 'هو معلّمي.'),
  Word('sie', 'هي / هم', 'Sie wohnt in Bonn.', 'هي تسكن في بون.'),
  Word(
    'es',
    'هو / هي (للمحايد)',
    'Das Kind ist klein. Es ist zwei.',
    'الطفل صغير. عمره سنتان.',
  ),
  Word('wir', 'نحن', 'Wir lernen zusammen.', 'نتعلّم معاً.'),
  Word('ihr', 'أنتم', 'Ihr seid meine Freunde.', 'أنتم أصدقائي.'),
  Word('Sie', 'حضرتك (رسمي)', 'Woher kommen Sie?', 'من أين حضرتك؟'),
  Word('lernen', 'يتعلّم', 'Wir lernen Deutsch.', 'نتعلّم الألمانية.'),
  Word('machen', 'يفعل', 'Was machst du?', 'ماذا تفعل؟'),
  Word(
    'spielen',
    'يلعب',
    'Die Kinder spielen im Garten.',
    'الأطفال يلعبون في الحديقة.',
  ),
  Word('trinken', 'يشرب', 'Ich trinke Kaffee.', 'أشرب القهوة.'),
  Word('essen', 'يأكل', 'Wir essen Reis.', 'نأكل الأرز.'),
  Word('arbeiten', 'يعمل', 'Er arbeitet in einer Bank.', 'هو يعمل في بنك.'),
  Word('schreiben', 'يكتب', 'Sie schreibt einen Brief.', 'هي تكتب رسالة.'),
  Word('lesen', 'يقرأ', 'Ich lese ein Buch.', 'أقرأ كتاباً.'),
  Word('hören', 'يسمع', 'Hörst du Musik?', 'هل تسمع الموسيقى؟'),
  Word('gehen', 'يذهب / يمشي', 'Ich gehe nach Hause.', 'أذهب إلى البيت.'),
  Word('kochen', 'يطبخ', 'Mein Vater kocht heute.', 'أبي يطبخ اليوم.'),
  Word('schlafen', 'ينام', 'Ich schlafe acht Stunden.', 'أنام ثماني ساعات.'),
  Word('fragen', 'يسأل', 'Darf ich etwas fragen?', 'هل يمكنني أن أسأل شيئاً؟'),
  Word('antworten', 'يجيب', 'Bitte antworten Sie!', 'أجب من فضلك!'),
  Word('verstehen', 'يفهم', 'Ich verstehe das nicht.', 'لا أفهم هذا.'),
  Word('kaufen', 'يشتري', 'Wir kaufen Brot.', 'نشتري الخبز.'),
  Word('fahren', 'يسافر / يقود', 'Ich fahre nach Berlin.', 'أسافر إلى برلين.'),
  Word('singen', 'يغنّي', 'Sie singt schön.', 'هي تغنّي بشكل جميل.'),
  Word('die Leute', 'الناس', 'Die Leute hier sind nett.', 'الناس هنا لطفاء.'),
  Word.noun(
    _der,
    'Lehrer',
    'Lehrer',
    'المعلّم',
    'Der Lehrer erklärt die Regel.',
    'المعلّم يشرح القاعدة.',
  ),
  Word.noun(
    _die,
    'Lehrerin',
    'Lehrerinnen',
    'المعلّمة',
    'Die Lehrerin ist freundlich.',
    'المعلّمة ودودة.',
  ),
  Word.noun(
    _der,
    'Mensch',
    'Menschen',
    'الإنسان',
    'Jeder Mensch ist anders.',
    'كل إنسان مختلف.',
  ),
];
