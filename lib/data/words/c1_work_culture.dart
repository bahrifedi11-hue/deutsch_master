import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;

/// كلمات الدرس 50 من C1: مستقبل العمل.
const c1WorkCultureWords = <Word>[
  Word(
    'zeitnah',
    'في وقت قريب (رسمي)',
    'Wir werden Ihre Anfrage zeitnah bearbeiten.',
    'سنعالج طلبكم في وقت قريب.',
  ),
  Word(
    'bezugnehmend auf',
    'إشارةً إلى',
    'Bezugnehmend auf unser Gespräch sende ich Ihnen den Plan.',
    'إشارةً إلى حديثنا أرسل لكم الخطّة.',
  ),
  Word(
    'protokollieren',
    'يكتب المحضر (يدوّن)',
    'Wer möchte heute protokollieren?',
    'من يودّ أن يكتب المحضر اليوم؟',
  ),
  Word.noun(
    _der,
    'Protokollant',
    'Protokollanten',
    'كاتب المحضر',
    'Der Protokollant notiert alle Beschlüsse.',
    'يسجّل كاتب المحضر كل القرارات.',
  ),
  Word.noun(
    _die,
    'Vier-Tage-Woche',
    'Vier-Tage-Wochen',
    'أسبوع العمل من أربعة أيام',
    'Die Firma testet die Vier-Tage-Woche.',
    'تجرّب الشركة أسبوع العمل من أربعة أيام.',
  ),
  Word.noun(
    _die,
    'Arbeitsverdichtung',
    null,
    'تكثيف العمل (عمل أكثر في وقت أقلّ)',
    'Die Arbeitsverdichtung macht viele krank.',
    'يمرض كثيرون بسبب تكثيف العمل.',
  ),
  Word.noun(
    _die,
    'Selbstausbeutung',
    null,
    'استغلال الذات (إرهاق النفس بالعمل)',
    'Von der Leidenschaft zur Selbstausbeutung ist es nicht weit.',
    'ليس الطريق طويلاً من الشغف إلى استغلال الذات.',
  ),
  Word.noun(
    _der,
    'Freiberufler',
    'Freiberufler',
    'صاحب مهنة حرّة',
    'Als Freiberufler schreibt er selbst Rechnungen.',
    'يكتب الفواتير بنفسه لأنّه صاحب مهنة حرّة.',
  ),
  Word(
    'freiberuflich',
    'في مهنة حرّة',
    'Sie arbeitet freiberuflich als Übersetzerin.',
    'تعمل مترجمة في مهنة حرّة.',
  ),
  Word.noun(
    _die,
    'Selbstständigkeit',
    null,
    'العمل المستقلّ (أو الاستقلالية)',
    'Der Schritt in die Selbstständigkeit war mutig.',
    'كانت الخطوة إلى العمل المستقلّ شجاعة.',
  ),
  Word.noun(
    _der,
    'Strukturwandel',
    null,
    'تغيّر بنية الاقتصاد',
    'Der Strukturwandel trifft vor allem alte Industriestädte.',
    'يصيب تغيّر بنية الاقتصاد المدن الصناعية القديمة خصوصاً.',
  ),
  Word.noun(
    _die,
    'Zukunftsfähigkeit',
    null,
    'الجاهزية للمستقبل',
    'Es geht um die Zukunftsfähigkeit des Betriebs.',
    'الأمر يتعلّق بجاهزية المؤسّسة للمستقبل.',
  ),
  Word(
    'zukunftsfähig',
    'قادر على الصمود مستقبلاً',
    'Ist dieser Beruf noch zukunftsfähig?',
    'هل لهذه المهنة مستقبل؟',
  ),
  Word.noun(
    _die,
    'Digitalisierung',
    null,
    'الرقمنة',
    'Die Digitalisierung der Schulen kommt langsam voran.',
    'تتقدّم رقمنة المدارس ببطء.',
  ),
  Word(
    'digitalisieren',
    'يرقمن (يحوّل إلى رقمي)',
    'Das Archiv will alle Fotos digitalisieren.',
    'يريد الأرشيف أن يرقمن كل الصور.',
  ),
];
