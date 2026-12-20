import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_reported_speech.dart';

const b1ReportedSpeech = Lesson(
  id: 'b1-43-reported-speech',
  levelCode: 'B1',
  title: 'سياسة وانتخابات: نقل كلام الآخرين',
  titleGerman: 'Wiedergabe von Aussagen',
  sections: [
    ExplanationSection(
      title: 'مع dass',
      body:
          'ننقل الكلام بفعل مثل [[sagen, meinen, berichten, erklären]] '
          'وجملة [[dass]]. وننتبه إلى تغيير الضمير:',
      phrases: [
        Phrase(
          'Er sagt: „Ich habe keine Zeit.“ → Er sagt, dass er keine Zeit '
              'hat.',
          'يقول إنّه ليس عنده وقت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'نقل السؤال',
      body:
          'سؤال نعم/لا مع [[ob]]، والأسئلة الأخرى مع كلمة السؤال نفسها. '
          'والفعل في الآخر:',
      phrases: [
        Phrase('„Kommst du?“ → Sie fragt, ob ich komme.', 'تسأل إن كنت سآتي.'),
        Phrase(
          '„Wann kommst du?“ → Sie fragt, wann ich komme.',
          'تسأل متى آتي.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المصدر: laut',
      body:
          '[[laut]] + Dativ (أو Genitiv) تذكر مصدر المعلومة. يأتي الفعل '
          'بعدها مباشرة:',
      phrases: [
        Phrase(
          'Laut einer Umfrage sind viele unzufrieden.',
          'حسب استطلاع رأي كثيرون غير راضين.',
        ),
        Phrase(
          'Laut dem Wetterbericht regnet es morgen.',
          'حسب النشرة الجوّية ستمطر غداً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'sollen: يُقال إنّ',
      body: '[[sollen]] في المضارع تنقل معلومة سمعناها ولسنا متأكّدين منها:',
      phrases: [
        Phrase(
          'Das neue Café soll sehr gut sein.',
          'يُقال إنّ المقهى الجديد جيّد جدّاً.',
        ),
        Phrase(
          'Der Minister soll krank gewesen sein.',
          'يُقال إنّ الوزير كان مريضاً. (عن الماضي)',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Bürgermeisterin sagt, dass die Stadt neue Schulen braucht.',
      'تقول رئيسة البلدية إنّ المدينة تحتاج إلى مدارس جديدة.',
    ),
    Phrase(
      'Der Reporter fragt, ob die Steuern steigen.',
      'يسأل الصحفي إن كانت الضرائب سترتفع.',
    ),
    Phrase(
      'Laut einer Studie lesen junge Leute weniger Zeitung.',
      'حسب دراسة يقرأ الشباب الصحف أقلّ.',
    ),
    Phrase(
      'Die Wahl soll im Herbst stattfinden.',
      'يُقال إنّ الانتخابات ستجري في الخريف.',
    ),
    Phrase(
      'Er wollte wissen, wie viele Menschen gewählt haben.',
      'أراد أن يعرف كم شخصاً انتخب.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sie sagt, ___ sie nicht wählen geht.',
      translation: 'تقول إنّها لن تذهب للانتخاب.',
      answer: 'dass',
      distractors: ['ob', 'was'],
      explanation: 'ننقل جملة عادية مع [[dass]].',
    ),
    FillBlankExercise(
      sentence: '„Bist du zufrieden?“ – Er fragt mich, ___ ich zufrieden bin.',
      translation: 'يسألني إن كنت راضياً.',
      answer: 'ob',
      distractors: ['dass', 'wenn'],
      explanation: 'سؤال جوابه نعم أو لا: [[ob]].',
    ),
    MultipleChoiceExercise(
      prompt: 'انقل الكلام:',
      german: 'Tim sagt: „Ich bin müde.“',
      answer: 'Tim sagt, dass er müde ist.',
      distractors: [
        'Tim sagt, dass ich müde bin.',
        'Tim sagt, dass er ist müde.',
      ],
      optionsAreGerman: true,
      explanation: 'الضمير يتغيّر من [[ich]] إلى [[er]]، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Laut der Zeitung war die Versammlung friedlich.',
      translation: 'حسب الصحيفة كان الاجتماع سلمياً.',
      explanation: '[[laut der Zeitung]] في المكان الأوّل، ثمّ الفعل [[war]].',
    ),
    TypingExercise(
      prompt:
          'أكمل (يُقال إنّ): [[Der neue Chef ___ sehr nett sein.]] (sollen)',
      answer: 'soll',
      explanation: 'معلومة سمعناها من غيرنا: [[soll]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'انقل السؤال:',
      german: 'Sie fragt: „Wo wohnst du?“',
      answer: 'Sie fragt, wo ich wohne.',
      distractors: ['Sie fragt, wo wohne ich.', 'Sie fragt, ob ich wohne.'],
      optionsAreGerman: true,
      topic: 'dass-ob',
    ),
    FillBlankExercise(
      sentence: '___ einer Umfrage wollen 60 Prozent mehr Radwege.',
      translation: 'حسب استطلاع رأي يريد 60 في المئة مسارات درّاجات أكثر.',
      answer: 'Laut',
      distractors: ['Ob', 'Wegen'],
      topic: 'laut',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Der Film soll langweilig sein.',
      answer: 'يُقال إنّ الفيلم مملّ.',
      distractors: [
        'يجب أن يكون الفيلم مملّاً.',
        'أنا متأكّد من أنّ الفيلم مملّ.',
      ],
      topic: 'sollen',
    ),
    FillBlankExercise(
      sentence:
          'Der Politiker erklärte, ___ die Schule ein neues Dach bekommt.',
      translation: 'أوضح السياسي أنّ المدرسة ستحصل على سقف جديد.',
      answer: 'dass',
      distractors: ['ob', 'damit'],
      topic: 'dass-ob',
    ),
    WordOrderExercise(
      sentence: 'Der Präsident soll gestern in Wien gewesen sein.',
      translation: 'يُقال إنّ الرئيس كان أمس في فيينا.',
      topic: 'sollen',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich weiß nicht, ___ das Rathaus heute offen ist.',
      translation: 'لا أعرف إن كانت البلدية مفتوحة اليوم.',
      answer: 'ob',
      distractors: ['dass', 'wann'],
      topic: 'dass-ob',
      explanation: 'سؤال نعم/لا غير مباشر: [[ob]].',
    ),
    MultipleChoiceExercise(
      prompt: 'انقل الكلام:',
      german: 'Mia sagt: „Mein Bruder wählt heute.“',
      answer: 'Mia sagt, dass ihr Bruder heute wählt.',
      distractors: [
        'Mia sagt, dass mein Bruder heute wählt.',
        'Mia sagt, dass ihr Bruder wählt heute.',
      ],
      optionsAreGerman: true,
      topic: 'dass-ob',
      explanation: '[[mein]] تصير [[ihr]]، والفعل في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Er fragt, ___ das Büro schließt. – Um 16 Uhr.]]',
      answer: 'wann',
      topic: 'dass-ob',
      explanation: 'الجواب ساعة، فنحتفظ بكلمة السؤال [[wann]].',
    ),
    WordOrderExercise(
      sentence: 'Sie wollte wissen, warum ich so spät komme.',
      translation: 'أرادت أن تعرف لماذا أتأخّر هكذا.',
      topic: 'dass-ob',
      explanation: 'كلمة السؤال أوّلاً، والفعل [[komme]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er meint, dass das Gesetz gut ist.',
      distractors: [
        'Er meint, dass das Gesetz ist gut.',
        'Er meint, ob das Gesetz gut ist.',
      ],
      optionsAreGerman: true,
      topic: 'dass-ob',
      explanation: '[[meinen]] مع [[dass]]، والفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Laut ___ Polizei gab es keinen Unfall.',
      translation: 'حسب الشرطة لم يقع حادث.',
      answer: 'der',
      distractors: ['die', 'den'],
      topic: 'laut',
      explanation: '[[laut]] + Dativ، و[[die Polizei]] مؤنّث: [[der]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Laut dem Plan kommt der Bus um drei.',
      distractors: [
        'Laut dem Plan der Bus kommt um drei.',
        'Laut den Plan kommt der Bus um drei.',
      ],
      optionsAreGerman: true,
      topic: 'laut',
      explanation: 'Dativ بعد [[laut]]، والفعل في المكان الثاني.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ dem Arzt ist alles in Ordnung.]] (حسب)',
      answer: 'Laut',
      topic: 'laut',
      explanation: 'نذكر مصدر المعلومة مع [[laut]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نستعمل [[laut]]؟',
      answer: 'um die Quelle zu nennen',
      distractors: ['um Lärm zu beschreiben', 'um einen Grund zu nennen'],
      optionsAreGerman: true,
      topic: 'laut',
      explanation:
          '[[laut einer Studie]]: المعلومة من دراسة. (الصفة [[laut]] بمعنى '
          '«صاخب» كلمة أخرى.)',
    ),
    WordOrderExercise(
      sentence: 'Laut meiner Chefin beginnt die Sitzung später.',
      translation: 'حسب مديرتي تبدأ الجلسة لاحقاً.',
      topic: 'laut',
      explanation: '[[laut meiner Chefin]] في Dativ، ثمّ الفعل [[beginnt]].',
    ),
    FillBlankExercise(
      sentence: 'Ich habe gehört, das Restaurant ___ sehr teuer sein.',
      translation: 'سمعت أنّ المطعم غالٍ جدّاً.',
      answer: 'soll',
      distractors: ['sollt', 'sollst'],
      topic: 'sollen',
      explanation: '[[das Restaurant]] مفرد: [[soll]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تنقل معلومة غير مؤكّدة؟',
      answer: 'Sie soll sehr reich sein.',
      distractors: ['Sie ist sehr reich.', 'Sie will reich sein.'],
      optionsAreGerman: true,
      topic: 'sollen',
      explanation: '[[soll]]: يُقال عنها ذلك.',
    ),
    FillBlankExercise(
      sentence: 'Der Sänger soll früher Lehrer gewesen ___.',
      translation: 'يُقال إنّ المغنّي كان معلّماً في الماضي.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'sollen',
      explanation:
          'عن الماضي: Partizip II + [[sein]]، لأنّ [[sein]] يأتي مع '
          '[[sein]] في Perfekt.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Gäste ___ schon da sein, sagt man.]] (sollen)',
      answer: 'sollen',
      topic: 'sollen',
      explanation: '[[die Gäste]] جمع: [[sollen]].',
    ),
    WordOrderExercise(
      sentence: 'Die neue Lehrerin soll sehr streng sein.',
      translation: 'يُقال إنّ المعلّمة الجديدة صارمة جدّاً.',
      topic: 'sollen',
      explanation: '[[soll]] في المكان الثاني، و[[sein]] في الآخر.',
    ),
  ],
  words: b1ReportedSpeechWords,
);
