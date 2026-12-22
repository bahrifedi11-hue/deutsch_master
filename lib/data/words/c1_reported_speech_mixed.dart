import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 8 من C1: الإعلام والرأي العام.
const c1ReportedSpeechMixedWords = <Word>[
  Word(
    'einräumen',
    'يعترف (يُقرّ بـ)',
    'Er musste seinen Fehler einräumen.',
    'اضطرّ إلى الاعتراف بخطئه.',
  ),
  Word(
    'bestreiten',
    'ينكر (ينفي)',
    'Der Fahrer will die Tat nicht länger bestreiten.',
    'لم يعد السائق يريد إنكار الفعل.',
  ),
  Word(
    'beteuern',
    'يؤكّد بإلحاح',
    'Immer wieder beteuern sie ihre Unschuld.',
    'يؤكّدون براءتهم مرّة بعد مرّة.',
  ),
  Word(
    'bekräftigen',
    'يجدّد التأكيد',
    'Beide Länder bekräftigen ihre Freundschaft.',
    'يجدّد البلدان تأكيد صداقتهما.',
  ),
  Word(
    'dementieren',
    'يكذّب (خبراً رسمياً)',
    'Die Ministerin ließ die Meldung dementieren.',
    'كلّفت الوزيرة من يكذّب الخبر.',
  ),
  Word.noun(
    _das,
    'Dementi',
    'Dementis',
    'تكذيب رسمي',
    'Das Dementi kam erst am Abend.',
    'لم يأتِ التكذيب إلا في المساء.',
  ),
  Word.noun(
    _das,
    'Zitat',
    'Zitate',
    'اقتباس',
    'Das Zitat stammt aus einem alten Brief.',
    'الاقتباس من رسالة قديمة.',
  ),
  Word(
    'zitieren',
    'يقتبس',
    'Darf ich Sie in meinem Artikel zitieren?',
    'هل تسمحون لي أن أقتبس كلامكم في مقالي؟',
  ),
  Word.noun(
    _die,
    'Berichterstattung',
    'Berichterstattungen',
    'تغطية إعلامية',
    'Die Berichterstattung über den Prozess war fair.',
    'كانت التغطية الإعلامية للمحاكمة منصفة.',
  ),
  Word.noun(
    _die,
    'Meinungsmache',
    null,
    'تلاعب بالرأي العام',
    'Das ist keine Information, das ist Meinungsmache.',
    'هذه ليست معلومات، بل تلاعب بالرأي العام.',
  ),
  Word(
    'meinungsbildend',
    'مؤثّر في الرأي العام',
    'Große Zeitungen wirken meinungsbildend.',
    'للصحف الكبرى تأثير في الرأي العام.',
  ),
  Word.noun(
    _die,
    'Medienlandschaft',
    'Medienlandschaften',
    'المشهد الإعلامي',
    'Das Internet hat die Medienlandschaft verändert.',
    'غيّر الإنترنت المشهد الإعلامي.',
  ),
  Word.noun(
    _der,
    'Boulevard',
    'Boulevards',
    'صحافة الإثارة',
    'Der Boulevard lebt von Skandalen.',
    'صحافة الإثارة تعيش على الفضائح.',
  ),
  Word.noun(
    _die,
    'Schleichwerbung',
    null,
    'إعلان مقنّع',
    'In dem Film steckt viel Schleichwerbung.',
    'في الفيلم إعلانات مقنّعة كثيرة.',
  ),
  Word(
    'tendenziös',
    'منحاز (في عرض الخبر)',
    'Der Artikel ist einseitig und tendenziös.',
    'المقال من وجهة واحدة ومنحاز.',
  ),
];
