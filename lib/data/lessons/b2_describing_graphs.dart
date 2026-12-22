import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_describing_graphs.dart';

const b2DescribingGraphs = Lesson(
  id: 'b2-51-describing-graphs',
  levelCode: 'B2',
  title: 'وصف رسم بياني',
  titleGerman: 'Grafiken beschreiben',
  sections: [
    ExplanationSection(
      title: 'المقدّمة: الموضوع والمصدر',
      body: 'نذكر أولاً موضوع الرسم، ثم مصدر البيانات:',
      phrases: [
        Phrase(
          'Die Grafik zeigt, wie viele Menschen allein leben.',
          'يبيّن الرسم البياني كم شخصاً يعيش وحده.',
        ),
        Phrase('Die Daten stammen aus dem Jahr 2020.', 'البيانات من سنة 2020.'),
      ],
    ),
    ExplanationSection(
      title: 'التطوّر: um أم auf؟',
      body:
          '[[um]] تعطي الفرق، و[[auf]] تعطي النتيجة النهائية، و[[von … '
          'auf]] البداية والنهاية:',
      phrases: [
        Phrase(
          'Die Zahl ist um 10 Prozent gestiegen.',
          'ارتفع العدد بنسبة 10 في المئة.',
        ),
        Phrase('Die Zahl ist auf 500 gestiegen.', 'ارتفع العدد إلى 500.'),
        Phrase(
          'Der Anteil sank von 30 auf 20 Prozent.',
          'انخفضت النسبة من 30 إلى 20 في المئة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أفعال أخرى للتطوّر',
      body:
          '[[zunehmen / abnehmen]] · [[sich verdoppeln]] · [[gleich '
          'bleiben]] · [[schrumpfen]]:',
      phrases: [
        Phrase(
          'Die Zahl der Radfahrer hat sich verdoppelt.',
          'تضاعف عدد راكبي الدراجات.',
        ),
        Phrase('Der Preis ist gleich geblieben.', 'بقي السعر كما هو.'),
      ],
    ),
    ExplanationSection(
      title: 'المقارنة',
      body:
          '[[doppelt so viele wie]] · [[halb so viele wie]] · [[im '
          'Vergleich zu]] + Dativ · [[den größten Anteil haben]]:',
      phrases: [
        Phrase(
          'In der Stadt wohnen doppelt so viele Menschen wie auf dem Land.',
          'يسكن في المدينة ضعف عدد سكّان الريف.',
        ),
        Phrase(
          'Im Vergleich zum Vorjahr gibt es weniger Unfälle.',
          'الحوادث أقلّ مقارنةً بالسنة الماضية.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Das Diagramm zeigt die Entwicklung der Bevölkerung.',
      'يبيّن المخطّط تطوّر عدد السكّان.',
    ),
    Phrase(
      'Die Einwohnerzahl ist von 2000 auf 1500 geschrumpft.',
      'تقلّص عدد السكّان من 2000 إلى 1500.',
    ),
    Phrase(
      'Den größten Anteil haben Familien mit einem Kind.',
      'النسبة الأكبر للعائلات التي لها طفل واحد.',
    ),
    Phrase(
      'Der Verbrauch hat um ein Drittel abgenommen.',
      'انخفض الاستهلاك بمقدار الثلث.',
    ),
    Phrase(
      'Im Durchschnitt lesen wir 20 Minuten pro Tag.',
      'نقرأ في المتوسّط 20 دقيقة في اليوم.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Zahl stieg von 100 auf 120. Sie stieg also ___ 20.',
      translation: 'ارتفع العدد من 100 إلى 120، أي بمقدار 20.',
      answer: 'um',
      distractors: ['auf', 'von'],
      explanation: 'الفرق بين الرقمين: [[um]].',
    ),
    FillBlankExercise(
      sentence: '2010 waren es 50, heute sind es 100. Die Zahl hat sich ___.',
      translation: 'كان العدد 50 سنة 2010 وهو اليوم 100. لقد تضاعف.',
      answer: 'verdoppelt',
      distractors: ['halbiert', 'geschrumpft'],
      explanation: 'من 50 إلى 100: مرّتان، أي [[sich verdoppeln]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة المناسبة لمقدّمة الوصف؟',
      answer: 'Die Grafik zeigt den Wasserverbrauch in Europa.',
      distractors: [
        'Deshalb sollte man Wasser sparen.',
        'Ich finde Wasser sehr wichtig.',
      ],
      optionsAreGerman: true,
      explanation: 'في المقدّمة نذكر موضوع الرسم، بلا رأي.',
    ),
    WordOrderExercise(
      sentence: 'Die Daten stammen aus einer aktuellen Studie.',
      translation: 'البيانات من دراسة حديثة.',
      explanation: 'الفعل [[stammen]] ثانياً، ثم المصدر مع [[aus]] + Dativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Der Preis fiel von 80 ___ 60 Euro.]]',
      answer: 'auf',
      explanation: 'البداية [[von]] والنهاية [[auf]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Früher waren es 300, heute 500. Die Zahl ist ___ 500 gestiegen.',
      translation: 'كان العدد 300 وهو اليوم 500. لقد ارتفع إلى 500.',
      answer: 'auf',
      distractors: ['um', 'von'],
      topic: 'umauf',
    ),
    MultipleChoiceExercise(
      prompt: 'ما عكس [[zunehmen]]؟',
      answer: 'abnehmen',
      distractors: ['annehmen', 'mitnehmen'],
      optionsAreGerman: true,
      topic: 'trend',
    ),
    FillBlankExercise(
      sentence:
          'In Bonn sind es 40, in Köln 80. In Köln sind es doppelt so '
          'viele ___ in Bonn.',
      translation: 'في كولونيا ضعف العدد في بون.',
      answer: 'wie',
      distractors: ['als', 'dass'],
      topic: 'compare',
    ),
    WordOrderExercise(
      sentence: 'Die Grafik zeigt die Entwicklung der Mieten.',
      translation: 'يبيّن الرسم البياني تطوّر الإيجارات.',
      topic: 'intro',
    ),
    FillBlankExercise(
      sentence: 'Im Vergleich ___ Vorjahr sind die Preise gleich geblieben.',
      translation: 'بقيت الأسعار كما هي مقارنةً بالسنة الماضية.',
      answer: 'zum',
      distractors: ['mit', 'als'],
      topic: 'compare',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence:
          'Vorher kostete es 10 Euro, jetzt 12. Der Preis ist ___ zwei '
          'Euro gestiegen.',
      translation: 'ارتفع السعر بمقدار 2 يورو.',
      answer: 'um',
      distractors: ['auf', 'von'],
      topic: 'umauf',
      explanation: 'الفرق: [[um zwei Euro]].',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Der Anteil stieg ___ 20 auf 25 Prozent.]]',
      answer: 'von',
      topic: 'umauf',
      explanation: 'البداية مع [[von]] والنهاية مع [[auf]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نعرف من هذه الجملة؟',
      german: 'Die Zahl sank um 50.',
      answer: 'الفرق هو 50',
      distractors: ['العدد الآن هو 50', 'كان العدد 50 في البداية'],
      topic: 'umauf',
      explanation: '[[um]] تعطي الفرق فقط.',
    ),
    WordOrderExercise(
      sentence: 'Der Umsatz sank auf zwei Millionen Euro.',
      translation: 'انخفض حجم المبيعات إلى مليوني يورو.',
      topic: 'umauf',
      explanation: '[[auf]] تعطي النتيجة النهائية.',
    ),
    FillBlankExercise(
      sentence:
          '2015: 30 Prozent, 2020: 30 Prozent. Der Anteil ist ___ '
          'geblieben.',
      translation: 'بقيت النسبة كما هي.',
      answer: 'gleich',
      distractors: ['doppelt', 'weniger'],
      topic: 'trend',
      explanation: 'لا تغيير: [[gleich bleiben]].',
    ),
    FillBlankExercise(
      sentence: 'Das Dorf hat immer weniger Einwohner. Es ___.',
      translation: 'سكّان القرية يقلّون باستمرار. إنّها تتقلّص.',
      answer: 'schrumpft',
      distractors: ['wächst', 'verdoppelt'],
      topic: 'trend',
      explanation: 'عكس [[wachsen]] هو [[schrumpfen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Die Zahl der Touristen nimmt zu.',
      answer: 'Es kommen immer mehr Touristen.',
      distractors: [
        'Es kommen immer weniger Touristen.',
        'Es kommen gleich viele Touristen.',
      ],
      optionsAreGerman: true,
      topic: 'trend',
      explanation: '[[zunehmen]] = يزداد.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[sich verdoppeln]]: [[Die Kosten haben '
          'sich ___.]]',
      answer: 'verdoppelt',
      topic: 'trend',
      explanation: '[[ver-]] غير منفصلة، بلا [[ge-]].',
    ),
    FillBlankExercise(
      sentence:
          'Tim liest 10 Bücher, Eva 5. Eva liest ___ so viele Bücher wie '
          'Tim.',
      translation: 'تقرأ إيفا نصف ما يقرأ تيم من الكتب.',
      answer: 'halb',
      distractors: ['doppelt', 'mehr'],
      topic: 'compare',
      explanation: '5 نصف 10: [[halb so viele wie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Es gibt mehr Katzen als Hunde.',
      distractors: [
        'Es gibt mehr Katzen wie Hunde.',
        'Es gibt so viele Katzen als Hunde.',
      ],
      optionsAreGerman: true,
      topic: 'compare',
      explanation: 'بعد Komparativ [[mehr]] نستعمل [[als]].',
    ),
    FillBlankExercise(
      sentence: '___ größten Anteil hat das Auto mit 60 Prozent.',
      translation: 'النسبة الأكبر للسيارة: 60 في المئة.',
      answer: 'Den',
      distractors: ['Der', 'Dem'],
      topic: 'compare',
      explanation:
          '[[den Anteil haben]]: مفعول في Akkusativ، والفاعل [[das Auto]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لا مكان لها في وصف الرسم؟',
      answer: 'Meine Oma mag keine Autos.',
      distractors: [
        'Die Grafik zeigt die Zahl der Autos.',
        'Die Daten stammen vom Verkehrsamt.',
      ],
      optionsAreGerman: true,
      topic: 'intro',
      explanation: 'نصف البيانات فقط، بلا قصص شخصية.',
    ),
    FillBlankExercise(
      sentence: 'Die Daten ___ aus einer Umfrage mit 1000 Personen.',
      translation: 'البيانات من استطلاع شمل 1000 شخص.',
      answer: 'stammen',
      distractors: ['zeigen', 'steigen'],
      topic: 'intro',
      explanation: 'المصدر مع [[stammen aus]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل: [[Die Grafik ___, wie alt die Menschen werden.]] '
          '(تبيّن)',
      answer: 'zeigt',
      topic: 'intro',
      explanation: 'الجملة المعتادة: [[Die Grafik zeigt …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نذكر أولاً؟',
      answer: 'الموضوع والمصدر',
      distractors: ['رأينا الشخصي', 'أصغر رقم'],
      topic: 'intro',
      explanation: 'المقدّمة: الموضوع، ثم المصدر، ثم التفاصيل.',
    ),
  ],
  words: b2DescribingGraphsWords,
);
