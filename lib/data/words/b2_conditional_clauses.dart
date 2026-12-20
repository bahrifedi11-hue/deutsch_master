import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 5 من B2: التأمينات والعقود.
const b2ConditionalClausesWords = <Word>[
  Word(
    'sofern',
    'بشرط أن / إذا',
    'Wir helfen Ihnen, sofern es möglich ist.',
    'نساعدكم إذا كان ذلك ممكناً.',
  ),
  Word(
    'es sei denn',
    'إلّا إذا',
    'Ich gehe zu Fuß, es sei denn, es ist zu weit.',
    'أذهب مشياً، إلّا إذا كانت المسافة بعيدة جداً.',
  ),
  Word(
    'vorausgesetzt',
    'بشرط (أنّ)',
    'Ich komme mit, vorausgesetzt, ihr wartet auf mich.',
    'آتي معكم بشرط أن تنتظروني.',
  ),
  Word(
    'angenommen',
    'لنفترض',
    'Angenommen, du hättest ein Jahr frei: Wohin würdest du reisen?',
    'لنفترض أنّ عندك سنة إجازة: إلى أين كنت ستسافر؟',
  ),
  Word.noun(
    _die,
    'Haftpflichtversicherung',
    'Haftpflichtversicherungen',
    'تأمين المسؤولية تجاه الغير',
    'Ohne Haftpflichtversicherung darf man kein Auto fahren.',
    'لا يجوز قيادة السيارة بلا تأمين المسؤولية تجاه الغير.',
  ),
  Word.noun(
    _der,
    'Versicherungsfall',
    'Versicherungsfälle',
    'حالة يغطّيها التأمين',
    'Im Versicherungsfall rufen Sie bitte diese Nummer an.',
    'إذا وقعت حالة يغطّيها التأمين فاتّصلوا بهذا الرقم من فضلكم.',
  ),
  Word(
    'versichern',
    'يؤمّن (على شيء)',
    'Er hat sein Haus gegen Feuer versichert.',
    'أمّن على بيته ضدّ الحريق.',
  ),
  Word.noun(
    _der,
    'Beitragssatz',
    'Beitragssätze',
    'نسبة الاشتراك (في التأمين)',
    'Der Beitragssatz steigt im Januar.',
    'ترتفع نسبة الاشتراك في يناير.',
  ),
  Word(
    'haften',
    'يتحمّل المسؤولية القانونية',
    'Eltern haften für ihre Kinder.',
    'يتحمّل الآباء المسؤولية القانونية عن أطفالهم.',
  ),
  Word.noun(
    _die,
    'Haftung',
    null,
    'المسؤولية القانونية',
    'Für Wertsachen übernehmen wir keine Haftung.',
    'لا نتحمّل المسؤولية القانونية عن الأشياء الثمينة.',
  ),
  Word.noun(
    _der,
    'Schadenersatz',
    null,
    'تعويض عن الضرر',
    'Die Mieterin verlangt Schadenersatz.',
    'تطلب المستأجرة تعويضاً عن الضرر.',
  ),
  Word(
    'abdecken',
    'يغطّي (تأمين، تكاليف)',
    'Deckt die Versicherung auch Wasserschäden ab?',
    'هل يغطّي التأمين أضرار الماء أيضاً؟',
  ),
  Word.noun(
    _die,
    'Klausel',
    'Klauseln',
    'بند (في عقد)',
    'Diese Klausel im Vertrag verstehe ich nicht.',
    'لا أفهم هذا البند في العقد.',
  ),
  Word.noun(
    _die,
    'Vertragslaufzeit',
    'Vertragslaufzeiten',
    'مدّة العقد',
    'Die Vertragslaufzeit beträgt zwei Jahre.',
    'مدّة العقد سنتان.',
  ),
  Word.noun(
    _das,
    'Kleingedruckte',
    null,
    'الكتابة الصغيرة (شروط العقد)',
    'Lies immer das Kleingedruckte, bevor du unterschreibst!',
    'اقرأ دائماً الشروط المكتوبة بخطّ صغير قبل أن توقّع!',
  ),
];
