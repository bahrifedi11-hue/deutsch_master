import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 7 من B2: التعليمات والأنظمة في العمل.
const b2SeinZuWords = <Word>[
  Word.noun(
    _der,
    'Arbeitsschutz',
    null,
    'السلامة المهنية',
    'Der Arbeitsschutz ist Aufgabe der Firma.',
    'السلامة المهنية من مهام الشركة.',
  ),
  Word.noun(
    _die,
    'Schutzkleidung',
    null,
    'ملابس واقية',
    'Auf der Baustelle tragen alle Schutzkleidung.',
    'يرتدي الجميع ملابس واقية في موقع البناء.',
  ),
  Word.noun(
    _die,
    'Unfallverhütung',
    null,
    'الوقاية من الحوادث',
    'Der Kurs über Unfallverhütung ist Pflicht.',
    'دورة الوقاية من الحوادث إلزامية.',
  ),
  Word.noun(
    _der,
    'Feuerlöscher',
    'Feuerlöscher',
    'مطفأة حريق',
    'Der Feuerlöscher hängt neben der Tür.',
    'مطفأة الحريق معلّقة بجانب الباب.',
  ),
  Word.noun(
    _der,
    'Notausgang',
    'Notausgänge',
    'مخرج طوارئ',
    'Der Notausgang muss immer frei bleiben.',
    'يجب أن يبقى مخرج الطوارئ خالياً دائماً.',
  ),
  Word(
    'fahrlässig',
    'مهمل (بلا حذر كافٍ)',
    'Es war fahrlässig, die Kerze brennen zu lassen.',
    'كان من الإهمال ترك الشمعة مشتعلة.',
  ),
  Word.noun(
    _die,
    'Sorgfalt',
    null,
    'عناية ودقة',
    'Diese Arbeit verlangt viel Sorgfalt.',
    'يتطلّب هذا العمل عناية كبيرة.',
  ),
  Word(
    'sorgfältig',
    'بعناية',
    'Lesen Sie den Text sorgfältig durch!',
    'اقرؤوا النص بعناية!',
  ),
  Word.noun(
    _die,
    'Anweisung',
    'Anweisungen',
    'تعليمات (من مسؤول)',
    'Bitte folgen Sie den Anweisungen des Personals.',
    'اتّبعوا تعليمات الموظّفين من فضلكم.',
  ),
  Word(
    'anweisen',
    'يأمر (بعمل شيء)',
    'Die Chefin wies uns an, das Gebäude zu verlassen.',
    'أمرتنا المديرة بمغادرة المبنى.',
  ),
  Word.noun(
    _die,
    'Zuwiderhandlung',
    'Zuwiderhandlungen',
    'مخالفة (للقواعد)',
    'Bei Zuwiderhandlung droht eine Strafe.',
    'من يخالف القواعد قد يُعاقَب.',
  ),
  Word.noun(
    _das,
    'Betriebsgelände',
    'Betriebsgelände',
    'أرض الشركة',
    'Auf dem Betriebsgelände ist Rauchen verboten.',
    'التدخين ممنوع في أرض الشركة.',
  ),
  Word(
    'unverzüglich',
    'دون تأخير',
    'Melden Sie jeden Unfall unverzüglich!',
    'أبلغوا عن كل حادث دون تأخير!',
  ),
  Word.noun(
    _die,
    'Aufsicht',
    null,
    'إشراف ومراقبة',
    'Kinder dürfen nur unter Aufsicht schwimmen.',
    'لا يجوز للأطفال السباحة إلا تحت إشراف.',
  ),
  Word(
    'beaufsichtigen',
    'يشرف على',
    'Eine Lehrerin beaufsichtigt die Schüler in der Pause.',
    'تشرف معلّمة على التلاميذ في الاستراحة.',
  ),
];
