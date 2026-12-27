import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_collocations.dart';

const c1Collocations = Lesson(
  id: 'c1-24-collocations',
  levelCode: 'C1',
  title: 'كلمات تمشي معاً',
  titleGerman: 'Feste Wortverbindungen',
  sections: [
    ExplanationSection(
      title: 'صفة مع اسم',
      body: 'الألمانية تختار صفة معيّنة لكل اسم. لا نترجم حرفياً:',
      phrases: [
        Phrase(
          'Die Zeitung übte scharfe Kritik.',
          'وجّهت الجريدة نقداً لاذعاً.',
        ),
        Phrase(
          'Er ist ein eingefleischter Junggeselle.',
          'هو أعزب عن قناعة راسخة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'اسم مع فعل',
      body:
          'نحفظ الاسم مع فعله: [[Verdacht schöpfen]] · [[Zweifel hegen]] · '
          '[[ein Versprechen einlösen]] / [[brechen]]:',
      phrases: [
        Phrase('Die Nachbarn schöpften Verdacht.', 'بدأ الجيران يشكّون.'),
        Phrase('Sie löste ihr Versprechen ein.', 'وفت بوعدها.'),
      ],
    ),
    ExplanationSection(
      title: 'شدّة المعنى',
      body:
          'صفات تقوّي الاسم أو الصفة: [[starker Regen]] · [[tiefer '
          'Schlaf]] · [[hohes Fieber]] · [[bittere Kälte]] · [[strikt '
          'ablehnen]]:',
      phrases: [
        Phrase(
          'Bei dieser bitteren Kälte bleibt man zu Hause.',
          'في هذا البرد القارس نبقى في البيت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كيف نتعلّمها؟',
      body: 'نسجّل الكلمة مع رفيقاتها في جملة، ونراجعها كوحدة واحدة:',
      phrases: [
        Phrase(
          'Vertrauen: gewinnen, missbrauchen, blind',
          'الثقة: يكسبها، يسيء استعمالها، عمياء',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Blindes Vertrauen kann gefährlich sein.',
      'الثقة العمياء قد تكون خطيرة.',
    ),
    Phrase(
      'Ich hege keinen Zweifel an ihrer Loyalität.',
      'لا يساورني شكّ في ولائها.',
    ),
    Phrase('Er hat ihr Vertrauen missbraucht.', 'أساء استعمال ثقتها.'),
    Phrase(
      'Wer ein Versprechen bricht, verliert Freunde.',
      'من يخلف وعداً يخسر أصدقاء.',
    ),
    Phrase('Sie fiel in einen tiefen Schlaf.', 'غرقت في نوم عميق.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Zöllner ___ Verdacht und öffnete den Koffer.',
      translation: 'شكّ موظّف الجمارك في الأمر وفتح الحقيبة.',
      answer: 'schöpfte',
      distractors: ['machte', 'trug'],
      explanation: '[[Verdacht schöpfen]] = يبدأ يشكّ.',
    ),
    FillBlankExercise(
      sentence: 'Hast du dein Versprechen ___?',
      translation: 'هل وفيت بوعدك؟',
      answer: 'eingelöst',
      distractors: ['gelöst', 'ausgelöst'],
      explanation: '[[ein Versprechen einlösen]] = يفي بوعد.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ صفة ترافق [[Kritik]] بمعنى «نقد لاذع»؟',
      answer: 'scharfe',
      distractors: ['spitze', 'bittere'],
      optionsAreGerman: true,
      explanation:
          '[[scharf]] (حادّ) تقوّي النقد مثل سكّين حادّ، و[[die Kritik]] '
          'مؤنّث، فالنهاية [[-e]]: [[scharfe Kritik]].',
    ),
    WordOrderExercise(
      sentence: 'Viele hegen Zweifel an diesem Plan.',
      translation: 'كثيرون يساورهم شكّ في هذه الخطّة.',
      explanation: 'المعنى نفسه: [[Zweifel hegen an]] + Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بصفة (عمياء): [[Zwischen ihnen herrscht ___ Vertrauen.]]',
      answer: 'blindes',
      explanation: 'اسم محايد بلا أداة: [[blindes Vertrauen]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er leidet an ___ Fieber.',
      translation: 'يعاني من حمّى عالية.',
      answer: 'hohem',
      distractors: ['großem', 'starkem'],
      topic: 'adjective',
    ),
    FillBlankExercise(
      sentence: 'Sie hat ihr Versprechen ___, deshalb ist er enttäuscht.',
      translation: 'أخلفت وعدها، ولذلك هو محبط.',
      answer: 'gebrochen',
      distractors: ['eingelöst', 'gehalten'],
      topic: 'verb',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زوج صحيح؟',
      answer: 'starker Raucher',
      distractors: ['harter Raucher', 'schwerer Raucher'],
      optionsAreGerman: true,
      topic: 'intensity',
    ),
    FillBlankExercise(
      sentence: 'Manche hegen ___ an seiner Ehrlichkeit.',
      translation: 'يساور بعضهم شكّ في صدقه.',
      answer: 'Zweifel',
      distractors: ['Fragen', 'Verdacht zu'],
      topic: 'verb',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ بطاقة تساعد أكثر على حفظ [[Versprechen]]؟',
      answer: 'ein Versprechen halten, ein Versprechen brechen',
      distractors: [
        'das Versprechen, die Versprechen',
        'versprechen, verspricht, versprach',
      ],
      optionsAreGerman: true,
      topic: 'learn',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'ein ___ Fan',
      translation: 'مشجّع متعصّب منذ زمن',
      answer: 'eingefleischter',
      distractors: ['verfleischter', 'fleischiger'],
      topic: 'adjective',
      explanation:
          '[[eingefleischt]] من [[das Fleisch]]: العادة صارت جزءاً من جسمه، '
          'أي مشجّع متحمّس لا يتغيّر. نستعملها مع [[Fan]] أو [[Junggeselle]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زوج صحيح؟',
      answer: 'blindes Vertrauen',
      distractors: ['blinde Hilfe', 'blinder Regen'],
      optionsAreGerman: true,
      topic: 'adjective',
      explanation:
          '[[blind]] مع [[Vertrauen]] تعني «بلا تحقّق»، كمن لا يحتاج إلى أن '
          'يرى: [[blindes Vertrauen]] = ثقة عمياء.',
    ),
    TypingExercise(
      prompt: 'أكمل بصفة تعني «لاذع»: [[Er übte ___ Kritik am Projekt.]]',
      answer: 'scharfe',
      topic: 'adjective',
      explanation:
          '[[scharf]] (حادّ) تقوّي النقد مثل سكّين حادّ، و[[die Kritik]] '
          'مؤنّث، فالنهاية [[-e]]: [[scharfe Kritik]].',
    ),
    FillBlankExercise(
      sentence: 'Die Polizei schöpfte ___, als sie das Licht sah.',
      translation: 'شكّت الشرطة عندما رأت الضوء.',
      answer: 'Verdacht',
      distractors: ['Zweifel', 'Kritik'],
      topic: 'verb',
      explanation:
          '[[schöpfen]] تعني «يغرف» (الماء مثلاً)، ومع [[Verdacht]] تعني '
          '«يبدأ يشكّ»: [[Verdacht schöpfen]].',
    ),
    FillBlankExercise(
      sentence: 'Bitte ___ dein Versprechen! Wir verlassen uns auf dich.',
      translation: 'التزم بوعدك من فضلك! نحن نعتمد عليك.',
      answer: 'halte',
      distractors: ['mache', 'trage'],
      topic: 'verb',
      explanation: '[[ein Versprechen halten]] = يلتزم بوعده.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عكس [[ein Versprechen halten]]؟',
      answer: 'ein Versprechen brechen',
      distractors: ['ein Versprechen geben', 'ein Versprechen einlösen'],
      optionsAreGerman: true,
      topic: 'verb',
      explanation: '[[brechen]] = يخلف الوعد.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Ich hege keinen Zweifel daran.',
      answer: 'أنا متأكّد من ذلك',
      distractors: ['أشكّ في ذلك', 'لا يهمّني ذلك'],
      topic: 'verb',
      explanation: '[[keinen Zweifel hegen]] = لا أشكّ.',
    ),
    FillBlankExercise(
      sentence: 'Es fiel ___ Regen.',
      translation: 'نزل مطر غزير.',
      answer: 'starker',
      distractors: ['großer', 'harter'],
      topic: 'intensity',
      explanation: '[[starker Regen]] لا [[großer Regen]].',
    ),
    FillBlankExercise(
      sentence: 'Nach der Arbeit fiel er in einen ___ Schlaf.',
      translation: 'بعد العمل غرق في نوم عميق.',
      answer: 'tiefen',
      distractors: ['schweren Regen', 'hohen'],
      topic: 'intensity',
      explanation:
          'نصف النوم القويّ بـ[[tief]] (عميق)، لا بـ[[stark]]. وبعد [[in '
          'einen]] تأخذ الصفة [[-en]]: [[in einen tiefen Schlaf]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زوج صحيح للبرد الشديد؟',
      answer: 'bittere Kälte',
      distractors: ['saure Kälte', 'scharfes Kalt'],
      optionsAreGerman: true,
      topic: 'intensity',
      explanation: '[[bittere Kälte]] = برد قارس.',
    ),
    WordOrderExercise(
      sentence: 'Der Rat lehnte den Plan strikt ab.',
      translation: 'رفض المجلس الخطّة رفضاً قاطعاً.',
      topic: 'intensity',
      explanation: '[[strikt ablehnen]] = يرفض رفضاً قاطعاً.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نسجّل كلمة جديدة أفضل؟',
      answer: 'مع الكلمات التي ترافقها',
      distractors: ['وحدها بلا سياق', 'مع ترجمتها فقط'],
      topic: 'learn',
      explanation: 'الكلمات تعيش في مجموعات.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ بطاقة تساعد أكثر على حفظ [[Kritik]]؟',
      answer: 'Kritik üben, scharfe Kritik',
      distractors: ['die Kritik, die Kritiken', 'Kritik, Kritiker, kritisch'],
      optionsAreGerman: true,
      topic: 'learn',
      explanation: 'فيها الفعل والصفة المرافقان.',
    ),
    FillBlankExercise(
      sentence: 'Man sagt nicht „ein Foto tun“, sondern „ein Foto ___“.',
      translation: 'لا نقول «ein Foto tun» بل هذا الفعل.',
      answer: 'machen',
      distractors: ['geben', 'stellen'],
      topic: 'learn',
      explanation:
          'لكل اسم فعل يرافقه. الصورة شيء ننتجه، فنستعمل [[machen]]، أمّا '
          '[[tun]] فللأفعال العامّة: [[ein Foto machen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تبدو ترجمة حرفية خاطئة؟',
      answer: 'Er nahm ein Foto von mir.',
      distractors: ['Er machte ein Foto von mir.', 'Er fotografierte mich.'],
      optionsAreGerman: true,
      topic: 'learn',
      explanation: 'بالألمانية [[ein Foto machen]]، لا [[nehmen]].',
    ),
  ],
  words: c1CollocationsWords,
);
