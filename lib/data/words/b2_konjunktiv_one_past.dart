import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 12 من B2: المحكمة والشهادة.
const b2KonjunktivOnePastWords = <Word>[
  Word.noun(
    _der,
    'Angeklagte',
    'Angeklagten',
    'متّهم',
    'Der Angeklagte sitzt neben seinem Anwalt.',
    'يجلس المتّهم بجانب محاميه.',
    feminineToo: true,
  ),
  Word.noun(
    _die,
    'Anklage',
    'Anklagen',
    'اتّهام (رسمي)',
    'Die Anklage lautet auf Diebstahl.',
    'الاتّهام الرسمي هو السرقة.',
  ),
  Word(
    'anklagen',
    'يوجّه تهمة إلى',
    'Man klagte ihn wegen Diebstahls an.',
    'وُجّهت إليه تهمة السرقة.',
  ),
  Word.noun(
    _der,
    'Verteidiger',
    'Verteidiger',
    'محامي الدفاع',
    'Der Verteidiger stellt dem Zeugen eine Frage.',
    'يطرح محامي الدفاع سؤالاً على الشاهد.',
  ),
  Word.noun(
    _der,
    'Staatsanwalt',
    'Staatsanwälte',
    'مدّعٍ عام',
    'Der Staatsanwalt fordert drei Jahre Gefängnis.',
    'يطالب المدّعي العام بثلاث سنوات سجناً.',
  ),
  Word.noun(
    _die,
    'Staatsanwältin',
    'Staatsanwältinnen',
    'مدّعية عامّة',
    'Die Staatsanwältin zeigt dem Gericht die Beweise.',
    'تعرض المدّعية العامّة الأدلّة على المحكمة.',
  ),
  Word.noun(
    _das,
    'Urteil',
    'Urteile',
    'حكم (قضائي)',
    'Das Urteil kommt am Freitag.',
    'يصدر الحكم يوم الجمعة.',
  ),
  Word.noun(
    _die,
    'Aussage',
    'Aussagen',
    'إفادة (شهادة)',
    'Ihre Aussage war sehr wichtig.',
    'كانت إفادتها مهمّة جداً.',
  ),
  Word(
    'aussagen',
    'يدلي بشهادة',
    'Morgen sagt der letzte Zeuge aus.',
    'غداً يدلي آخر شاهد بشهادته.',
  ),
  Word(
    'gestehen',
    'يعترف بـ',
    'Der Dieb gestand die Tat.',
    'اعترف السارق بالفعل.',
  ),
  Word.noun(
    _das,
    'Geständnis',
    'Geständnisse',
    'اعتراف',
    'Nach zwei Stunden legte er ein Geständnis ab.',
    'بعد ساعتين أدلى باعتراف.',
  ),
  Word(
    'leugnen',
    'ينكر',
    'Sie leugnet, das Geld genommen zu haben.',
    'تنكر أنّها أخذت المال.',
  ),
  Word.noun(
    _der,
    'Freispruch',
    'Freisprüche',
    'حكم بالبراءة',
    'Der Freispruch überraschte alle.',
    'فاجأ الحكم بالبراءة الجميع.',
  ),
  Word(
    'freisprechen',
    'يبرّئ (في المحكمة)',
    'Das Gericht will die junge Frau freisprechen.',
    'تريد المحكمة تبرئة الشابّة.',
  ),
  Word.noun(
    _die,
    'Verhandlung',
    'Verhandlungen',
    'جلسة محاكمة',
    'Die Verhandlung dauerte den ganzen Tag.',
    'استمرّت جلسة المحاكمة اليوم كلّه.',
  ),
];
