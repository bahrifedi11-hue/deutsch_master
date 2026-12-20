import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 44 من B1: رسائل الشكوى والطلبات الرسمية.
const b1TextConnectorsWords = <Word>[
  Word.noun(
    _der,
    'Betreff',
    null,
    'موضوع الرسالة',
    'Schreiben Sie Ihre Kundennummer in den Betreff!',
    'اكتب رقم الزبون في موضوع الرسالة!',
  ),
  Word.noun(
    _die,
    'Anrede',
    'Anreden',
    'تحية في بداية الرسالة',
    'Nach der Anrede kommt ein Komma.',
    'تأتي فاصلة بعد تحية البداية.',
  ),
  Word(
    'sehr geehrte',
    'المحترمة (في التحية)',
    'Der Brief beginnt so: „Sehr geehrte Frau Koch“.',
    'تبدأ الرسالة هكذا: «السيّدة كوخ المحترمة».',
  ),
  Word.noun(
    _die,
    'Grußformel',
    'Grußformeln',
    'عبارة الختام',
    'Die Grußformel steht am Ende des Briefes.',
    'تأتي عبارة الختام في آخر الرسالة.',
  ),
  Word.noun(
    _der,
    'Briefkopf',
    'Briefköpfe',
    'ترويسة الرسالة',
    'Im Briefkopf stehen Name und Adresse.',
    'في ترويسة الرسالة الاسم والعنوان.',
  ),
  Word.noun(
    _die,
    'Rückmeldung',
    'Rückmeldungen',
    'ردّ / إفادة',
    'Vielen Dank für Ihre schnelle Rückmeldung!',
    'شكراً جزيلاً على ردّكم السريع!',
  ),
  Word.noun(
    _die,
    'Anlage',
    'Anlagen',
    'مرفق (مع رسالة)',
    'In der Anlage finden Sie meinen Lebenslauf.',
    'تجدون سيرتي الذاتية في المرفق.',
  ),
  Word.noun(
    _das,
    'Anliegen',
    'Anliegen',
    'أمر يطلب المرء حلّه',
    'Mit welchem Anliegen kommen Sie zu uns?',
    'بأيّ أمر تأتون إلينا؟',
  ),
  Word(
    'umgehend',
    'فوراً (رسمي)',
    'Bitte antworten Sie umgehend!',
    'الرجاء الردّ فوراً!',
  ),
  Word(
    'fristgerecht',
    'في المهلة المحدّدة',
    'Sie hat fristgerecht gekündigt.',
    'أنهت العقد في المهلة المحدّدة.',
  ),
  Word(
    'sich wenden an',
    'يتوجّه إلى (بسؤال)',
    'Sie können sich bei Fragen an mich wenden.',
    'يمكنكم التوجّه إليّ بأسئلتكم.',
  ),
  Word(
    'beiliegend',
    'مرفق مع هذه الرسالة',
    'Bitte füllen Sie das beiliegende Formular aus!',
    'الرجاء تعبئة الاستمارة المرفقة!',
  ),
  Word.noun(
    _die,
    'Mitteilung',
    'Mitteilungen',
    'إشعار',
    'Die Mitteilung kam per Post.',
    'وصل الإشعار بالبريد.',
  ),
  Word(
    'bestätigen',
    'يؤكّد',
    'Bitte bestätigen Sie den Termin!',
    'الرجاء تأكيد الموعد!',
  ),
  Word.noun(
    _die,
    'Bestätigung',
    'Bestätigungen',
    'تأكيد',
    'Nach der Buchung bekommt man eine Bestätigung.',
    'يتلقّى المرء تأكيداً بعد الحجز.',
  ),
  Word(
    'folglich',
    'وبالتالي',
    'Er war krank und konnte folglich nicht arbeiten.',
    'كان مريضاً، وبالتالي لم يستطع العمل.',
  ),
  Word(
    'abschließend',
    'ختاماً',
    'Abschließend möchte ich Ihnen für das Gespräch danken.',
    'ختاماً أودّ أن أشكركم على المقابلة.',
  ),
  Word(
    'zusammenfassend',
    'خلاصةً',
    'Zusammenfassend kann man sagen, dass das Projekt ein Erfolg war.',
    'خلاصةً يمكن القول إنّ المشروع كان ناجحاً.',
  ),
];
