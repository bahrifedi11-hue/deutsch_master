import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;

/// كلمات الدرس 53 من C1: النقاش التلفزيوني.
const c1FreeSpeechDiscussionWords = <Word>[
  Word(
    'einhaken',
    'يتدخّل (في الحديث قليلاً)',
    'Darf ich an diesem Punkt einhaken?',
    'هل لي أن أتدخّل عند هذه النقطة؟',
  ),
  Word(
    'zurückkommen auf',
    'يعود إلى (موضوع)',
    'Ich möchte noch einmal zurückkommen auf Ihre erste Frage.',
    'أودّ أن أعود مرّة أخرى إلى سؤالكم الأول.',
  ),
  Word.noun(
    _der,
    'Moderator',
    'Moderatoren',
    'مقدّم برامج (أو مدير نقاش)',
    'Der Moderator begrüßt die Gäste.',
    'يرحّب مقدّم البرنامج بالضيوف.',
  ),
  Word.noun(
    _die,
    'Moderatorin',
    'Moderatorinnen',
    'مقدّمة برامج (أو مديرة نقاش)',
    'Die Moderatorin stellt kluge Fragen.',
    'تطرح مقدّمة البرنامج أسئلة ذكية.',
  ),
  Word(
    'moderieren',
    'يدير (نقاشاً أو برنامجاً)',
    'Wer soll die Diskussion moderieren?',
    'من سيدير النقاش؟',
  ),
  Word.noun(
    _die,
    'Moderation',
    'Moderationen',
    'إدارة النقاش',
    'Die Moderation übernimmt heute Frau Beck.',
    'تتولّى السيّدة بيك إدارة النقاش اليوم.',
  ),
  Word.noun(
    _die,
    'Talkshow',
    'Talkshows',
    'برنامج حواري',
    'In der Talkshow reden alle gleichzeitig.',
    'في البرنامج الحواري يتكلّم الجميع في الوقت نفسه.',
  ),
  Word.noun(
    _die,
    'Wortmeldung',
    'Wortmeldungen',
    'طلب الكلمة (مداخلة)',
    'Gibt es noch eine Wortmeldung?',
    'هل يوجد طلب آخر للكلمة؟',
  ),
  Word(
    'jemandem ins Wort fallen',
    'يقاطع شخصاً (في كلامه)',
    'Man soll jemandem nicht ständig ins Wort fallen.',
    'لا ينبغي أن نقاطع شخصاً باستمرار.',
  ),
  Word(
    'abschweifen',
    'يخرج عن الموضوع',
    'Wir sollten nicht zu weit abschweifen.',
    'لا ينبغي أن نبتعد كثيراً عن الموضوع.',
  ),
  Word.noun(
    _die,
    'Abschweifung',
    'Abschweifungen',
    'خروج عن الموضوع',
    'Entschuldigen Sie diese kleine Abschweifung.',
    'اعذروني على هذا الخروج القصير عن الموضوع.',
  ),
  Word(
    'ausweichen',
    'يتهرّب (أو يتفادى)',
    'Diesmal können Sie der Frage nicht ausweichen.',
    'هذه المرّة لا تستطيعون التهرّب من السؤال.',
  ),
  Word(
    'ausweichend',
    'متهرّب (جواب)',
    'Seine Antwort klang ausweichend.',
    'بدا جوابه متهرّباً.',
  ),
  Word(
    'schlagfertig',
    'سريع البديهة',
    'Sie ist witzig und schlagfertig.',
    'هي طريفة وسريعة البديهة.',
  ),
  Word.noun(
    _die,
    'Schlagfertigkeit',
    null,
    'سرعة البديهة',
    'Um seine Schlagfertigkeit beneide ich ihn.',
    'أحسده على سرعة بديهته.',
  ),
];
