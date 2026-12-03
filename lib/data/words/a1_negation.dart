import '../../models/word.dart';

const _der = Article.der;
const _die = Article.die;
const _das = Article.das;

/// كلمات الدرس 11 من A1: النفي والكمّيات والمشاعر.
const a1NegationWords = <Word>[
  Word('nicht', 'لا / ليس', 'Ich komme heute nicht.', 'لن آتي اليوم.'),
  Word('nichts', 'لا شيء', 'Ich verstehe nichts.', 'لا أفهم شيئاً.'),
  Word('niemand', 'لا أحد', 'Niemand ist zu Hause.', 'لا أحد في البيت.'),
  Word('jemand', 'أحد / شخص ما', 'Ist jemand da?', 'هل يوجد أحد هنا؟'),
  Word(
    'etwas',
    'شيء ما',
    'Möchtest du etwas trinken?',
    'هل تريد أن تشرب شيئاً؟',
  ),
  Word('alles', 'كلّ شيء', 'Alles ist gut.', 'كلّ شيء على ما يرام.'),
  Word('viel', 'كثير', 'Ich habe viel Arbeit.', 'عندي عمل كثير.'),
  Word('wenig', 'قليل', 'Wir haben wenig Zeit.', 'عندنا وقت قليل.'),
  Word('nur', 'فقط', 'Ich habe nur fünf Euro.', 'عندي خمسة يوروهات فقط.'),
  Word('noch nicht', 'ليس بعد', 'Ich bin noch nicht fertig.', 'لم أنتهِ بعد.'),
  Word('nicht mehr', 'لم يعد', 'Er wohnt nicht mehr hier.', 'لم يعد يسكن هنا.'),
  Word.noun(
    _das,
    'Problem',
    'Probleme',
    'مشكلة',
    'Das ist kein Problem.',
    'هذه ليست مشكلة.',
  ),
  Word.noun(
    _die,
    'Lösung',
    'Lösungen',
    'حلّ',
    'Wir finden eine Lösung.',
    'سنجد حلّاً.',
  ),
  Word.noun(
    _der,
    'Spaß',
    null,
    'متعة',
    'Deutsch lernen macht Spaß.',
    'تعلّم الألمانية ممتع.',
  ),
  Word.noun(
    _die,
    'Sorge',
    'Sorgen',
    'قلق / همّ',
    'Mach dir keine Sorgen!',
    'لا تقلق!',
  ),
  Word.noun(
    _das,
    'Glück',
    null,
    'حظّ / سعادة',
    'Viel Glück bei der Prüfung!',
    'حظّاً سعيداً في الامتحان!',
  ),
  Word.noun(
    _der,
    'Plan',
    'Pläne',
    'خطّة',
    'Hast du einen Plan?',
    'هل عندك خطّة؟',
  ),
  Word.noun(
    _der,
    'Wunsch',
    'Wünsche',
    'أمنية / رغبة',
    'Mein Wunsch ist ein Hund.',
    'أمنيتي كلب.',
  ),
  Word.noun(
    _die,
    'Lust',
    null,
    'رغبة في فعل شيء',
    'Ich habe keine Lust.',
    'ليست لي رغبة.',
  ),
  Word('egal', 'سيّان / لا يهمّ', 'Das ist mir egal.', 'لا يهمّني ذلك.'),
  Word('genug', 'كافٍ', 'Wir haben genug Brot.', 'عندنا خبز كافٍ.'),
  Word.noun(_die, 'Ahnung', null, 'فكرة / علم', 'Keine Ahnung!', 'لا أدري!'),
  Word('stimmen', 'يكون صحيحاً', 'Das stimmt nicht.', 'هذا غير صحيح.'),
];
