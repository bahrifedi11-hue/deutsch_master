import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_possessives.dart';

const a1Possessives = Lesson(
  id: 'a1-12-possessives',
  levelCode: 'A1',
  title: 'أدوات الملكية والبيانات الشخصية',
  titleGerman: 'Possessivartikel',
  sections: [
    ExplanationSection(
      title: 'لكل ضمير أداة ملكية',
      body:
          'في العربية نضيف ضميراً في آخر الاسم: «جوازي، جوازك». في الألمانية '
          'نضع أداة الملكية قبل الاسم:',
      phrases: [
        Phrase('ich → mein Pass', 'جوازي'),
        Phrase('du → dein Pass', 'جوازك'),
        Phrase('er / es → sein Pass', 'جوازه'),
        Phrase('sie → ihr Pass', 'جوازها'),
        Phrase('wir → unser Pass', 'جوازنا'),
        Phrase('ihr → euer Pass', 'جوازكم'),
        Phrase('sie → ihr Pass', 'جوازهم'),
        Phrase('Sie → Ihr Pass', 'جواز حضرتك'),
      ],
    ),
    ExplanationSection(
      title: 'النهايات مثل ein',
      body:
          'أداة الملكية تأخذ نهاية [[ein]] نفسها: لا نهاية للمذكّر والمحايد، '
          'و[[-e]] للمؤنّث والجمع:\n'
          '[[mein Pass]]، [[mein Visum]]، [[meine Adresse]]، [[meine Papiere]].\n'
          'وفي Akkusativ يأخذ المذكّر [[-en]]: [[Ich brauche Ihren Ausweis.]]\n'
          'انتبه: في [[euer]] يسقط [[e]] إذا جاءت نهاية: [[eure Papiere]].',
    ),
    ExplanationSection(
      title: 'sein أم ihr؟',
      body:
          'الأداة تتبع المالك، لا الشيء المملوك:\n'
          '[[Ali und sein Pass]] (المالك رجل) · [[Sara und ihr Pass]] (المالكة امرأة).\n'
          '[[Sara und ihre Tochter]]: [[ihr]] لأن سارة امرأة، و[[-e]] لأن [[Tochter]] مؤنّث.',
    ),
    ExplanationSection(
      title: 'في الاستمارة',
      body: 'في الدوائر الرسمية نسمع أسئلة قصيرة بـ[[Ihr]]:',
      phrases: [
        Phrase('Ihr Vorname?', 'اسمك الأول؟'),
        Phrase('Ihr Nachname?', 'اسم عائلتك؟'),
        Phrase('Ihr Geburtsdatum?', 'تاريخ ميلادك؟'),
        Phrase('Ihre Staatsangehörigkeit?', 'جنسيتك؟'),
        Phrase('Unterschreiben Sie bitte hier.', 'وقّع هنا من فضلك.'),
      ],
    ),
  ],
  examples: [
    Phrase('Wie ist Ihr Nachname?', 'ما اسم عائلتك؟'),
    Phrase('Mein Geburtsort ist Tunis.', 'مكان ميلادي تونس.'),
    Phrase('Das ist unser Formular.', 'هذه استمارتنا.'),
    Phrase('Lara sucht ihren Pass.', 'لارا تبحث عن جوازها.'),
    Phrase('Ali füllt seine Anmeldung aus.', 'علي يملأ استمارة تسجيله.'),
    Phrase('Habt ihr eure Papiere?', 'هل معكم وثائقكم؟'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wie ist ___ Name? – Ich heiße Sami.',
      translation: 'ما اسمك؟ – اسمي سامي.',
      answer: 'dein',
      distractors: ['mein', 'sein'],
      explanation: 'السؤال لـ[[du]]، فأداة الملكية [[dein]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist ___ Adresse.',
      translation: 'هذا عنواني.',
      answer: 'meine',
      distractors: ['mein', 'meinen'],
      explanation: '[[die Adresse]] مؤنّث، فنضيف [[-e]]: [[meine Adresse]].',
    ),
    MultipleChoiceExercise(
      prompt: 'سارة تبحث عن جوازها. أيّ جملة صحيحة؟',
      answer: 'Sara sucht ihren Pass.',
      distractors: ['Sara sucht seinen Pass.', 'Sara sucht ihr Pass.'],
      optionsAreGerman: true,
      explanation: 'المالكة امرأة، فـ[[ihr]]. و[[der Pass]] مذكّر ومفعول به، فـ[[ihren]].',
    ),
    FillBlankExercise(
      sentence: 'Herr Klein, ist das ___ Ausweis?',
      translation: 'سيد كلاين، هل هذه بطاقة هويّتك؟',
      answer: 'Ihr',
      distractors: ['dein', 'ihr'],
      explanation: 'نخاطب السيد كلاين باحترام ([[Sie]])، فأداة الملكية [[Ihr]] بحرف كبير.',
    ),
    WordOrderExercise(
      sentence: 'Bitte füllen Sie das Formular aus.',
      translation: 'املأ الاستمارة من فضلك.',
      explanation: '[[ausfüllen]] فعل منفصل: [[füllen]] بعد [[Bitte]]، و[[aus]] في الآخر.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Wir wohnen in Bonn. ___ Wohnung ist groß.',
      translation: 'نسكن في بون. شقّتنا كبيرة.',
      answer: 'Unsere',
      distractors: ['Unser', 'Eure'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Kinder, wo sind ___ Hefte?',
      translation: 'يا أطفال، أين كرّاساتكم؟',
      answer: 'eure',
      distractors: ['euer', 'unsere'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Ich brauche ___ Pass.',
      translation: 'أحتاج جوازك.',
      answer: 'deinen',
      distractors: ['dein', 'deine'],
      topic: 'endings',
    ),
    MultipleChoiceExercise(
      prompt: 'علي وأخته. أيّ صحيح؟',
      answer: 'Ali und seine Schwester',
      distractors: ['Ali und ihre Schwester', 'Ali und sein Schwester'],
      optionsAreGerman: true,
      topic: 'sein-ihr',
    ),
    FillBlankExercise(
      sentence: 'Lina ruft ___ Vater an.',
      translation: 'لينا تتصل بأبيها.',
      answer: 'ihren',
      distractors: ['seinen', 'ihr'],
      topic: 'sein-ihr',
    ),
  ],
  support: [
    // ── الأشكال ──
    MultipleChoiceExercise(
      prompt: 'ما أداة الملكية لـ[[wir]]؟',
      answer: 'unser',
      distractors: ['euer', 'ihr'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation:
          'كلمة الملكية تتبع صاحب الشيء: [[wir → unser]]، و[[ihr → euer]].',
    ),
    FillBlankExercise(
      sentence: 'Ist das ___ Auto, Kinder?',
      translation: 'هل هذه سيارتكم يا أطفال؟',
      answer: 'euer',
      distractors: ['eure', 'unser'],
      topic: 'forms',
      explanation: '[[ihr]] (أنتم) ← [[euer]]. و[[das Auto]] محايد، فلا نهاية: [[euer Auto]].',
    ),
    FillBlankExercise(
      sentence: 'Frau Roth, wie ist ___ Telefonnummer?',
      translation: 'سيدة روت، ما رقم هاتفك؟',
      answer: 'Ihre',
      distractors: ['deine', 'ihre'],
      topic: 'forms',
      explanation: 'نخاطبها بـ[[Sie]]، فالأداة [[Ihre]] بحرف كبير.',
    ),
    WordOrderExercise(
      sentence: 'Unser Lehrer kommt aus Wien.',
      translation: 'معلّمنا من فيينا.',
      topic: 'forms',
      explanation:
          '[[wir]] ← [[unser]]، و[[der Lehrer]] مذكّر: [[unser Lehrer]].',
    ),
    TypingExercise(
      prompt: 'اكتب: «اسمك الأول» (لـ[[du]])',
      answer: 'dein Vorname',
      topic: 'forms',
      explanation:
          '[[du]] ← [[dein]]، و[[der Vorname]] مذكّر: [[dein Vorname]].',
    ),
    // ── النهايات ──
    FillBlankExercise(
      sentence: 'Das sind ___ Papiere.',
      translation: 'هذه وثائقي.',
      answer: 'meine',
      distractors: ['mein', 'meinen'],
      topic: 'endings',
      explanation: 'الجمع يأخذ [[-e]]: [[meine Papiere]].',
    ),
    FillBlankExercise(
      sentence: 'Zeigen Sie bitte ___ Ausweis.',
      translation: 'أظهر بطاقة هويّتك من فضلك.',
      answer: 'Ihren',
      distractors: ['Ihr', 'Ihre'],
      topic: 'endings',
      explanation:
          '[[der Ausweis]] مذكّر ومفعول به، فنضيف [[-en]]: [[Ihren Ausweis]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Mein Visum ist neu.',
      distractors: ['Meine Visum ist neu.', 'Meinen Visum ist neu.'],
      optionsAreGerman: true,
      topic: 'endings',
      explanation: '[[das Visum]] محايد وفاعل: [[mein Visum]] بلا نهاية.',
    ),
    WordOrderExercise(
      sentence: 'Ich vergesse oft meinen Schlüssel.',
      translation: 'أنسى مفتاحي كثيراً.',
      topic: 'endings',
      explanation: '[[der Schlüssel]] مفعول به مذكّر: [[meinen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wo ist ___ Unterschrift?]] (توقيعك، لـ[[du]])',
      answer: 'deine',
      topic: 'endings',
      explanation: '[[die Unterschrift]] مؤنّث: [[deine]].',
    ),
    // ── sein / ihr ──
    FillBlankExercise(
      sentence: 'Herr Bauer sucht ___ Brille.',
      translation: 'السيد باور يبحث عن نظّارته.',
      answer: 'seine',
      distractors: ['ihre', 'sein'],
      topic: 'sein-ihr',
      explanation: 'المالك رجل ← [[sein]]. و[[die Brille]] مؤنّث ← [[seine]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Mutter liebt ___ Garten.',
      translation: 'أمّي تحبّ حديقتها.',
      answer: 'ihren',
      distractors: ['seinen', 'ihre'],
      topic: 'sein-ihr',
      explanation: 'المالكة امرأة ← [[ihr]]. و[[der Garten]] مذكّر مفعول به ← [[ihren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'سارة وأخوها. أيّ صحيح؟',
      answer: 'Sara und ihr Bruder',
      distractors: ['Sara und sein Bruder', 'Sara und ihre Bruder'],
      optionsAreGerman: true,
      topic: 'sein-ihr',
      explanation:
          'المالكة سارة ← [[ihr]]، و[[der Bruder]] مذكّر فاعل ← بلا نهاية.',
    ),
    WordOrderExercise(
      sentence: 'Tom und seine Frau wohnen in Graz.',
      translation: 'توم وزوجته يسكنان في غراتس.',
      topic: 'sein-ihr',
      explanation: 'المالك توم ← [[sein]]، و[[die Frau]] ← [[seine]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Kind sucht ___ Ball.]] (كرته)',
      answer: 'seinen',
      topic: 'sein-ihr',
      explanation: 'المالك [[das Kind]] ← [[sein]]. و[[der Ball]] مذكّر مفعول به ← [[seinen]].',
    ),
  ],
  words: a1PossessivesWords,
);
