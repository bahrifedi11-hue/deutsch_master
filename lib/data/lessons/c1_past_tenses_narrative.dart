import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_past_tenses_narrative.dart';

const c1PastTensesNarrative = Lesson(
  id: 'c1-43-past-tenses-narrative',
  levelCode: 'C1',
  title: 'الأزمنة في السرد',
  titleGerman: 'Erzähltempora',
  sections: [
    ExplanationSection(
      title: 'خلفية وحدث ونتيجة',
      body:
          'Plusquamperfekt لما سبق، وPräteritum للحدث، وPerfekt لنتيجة '
          'باقية إلى الآن:',
      phrases: [
        Phrase(
          'Sie hatte lange gewartet. Dann kam der Brief.',
          'كانت قد انتظرت طويلاً. ثم وصلت الرسالة.',
        ),
        Phrase(
          'Der Krieg hat die Stadt verändert.',
          'غيّرت الحرب المدينة. (والأثر باقٍ)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المضارع التاريخي',
      body:
          'نحكي الماضي بالمضارع ليشعر القارئ أنّه هناك. نبدأ به عند لحظة '
          'مهمّة ولا نتنقّل بلا سبب:',
      phrases: [
        Phrase(
          'Am 9. November 1989 stehen Tausende an der Grenze. Plötzlich '
              'gehen die Tore auf.',
          'في 9 نوفمبر 1989 يقف الآلاف عند الحدود. وفجأة تُفتح البوّابات.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الكلام الداخلي',
      body:
          '[[Erlebte Rede]]: أفكار الشخصية بضمير الغائب وPräteritum، بلا '
          '[[er dachte]] وبلا علامتي اقتباس:',
      phrases: [
        Phrase(
          'Er sah auf die Uhr. Was sollte er nur tun?',
          'نظر إلى الساعة. ماذا عساه يفعل؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المستقبل في الماضي',
      body: '[[sollte]] أو [[würde]] لما سيحدث بعد ذلك:',
      phrases: [
        Phrase(
          'Er verließ das Dorf. Er sollte es nie wiedersehen.',
          'غادر القرية. ولن يراها بعد ذلك أبداً.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      '1945: Der Krieg ist zu Ende, die Städte liegen in Trümmern.',
      '1945: انتهت الحرب والمدن ركام.',
    ),
    Phrase(
      'Nachdem die Mauer gefallen war, feierten die Menschen.',
      'بعد أن سقط الجدار احتفل الناس.',
    ),
    Phrase(
      'Sie blieb stehen. Hatte da jemand gerufen?',
      'توقّفت. هل نادى أحد؟',
    ),
    Phrase(
      'Deutschland war vierzig Jahre lang geteilt.',
      'ظلّت ألمانيا مقسّمة أربعين سنة.',
    ),
    Phrase(
      'Ein Jahr später sollte alles anders sein.',
      'بعد سنة سيكون كل شيء مختلفاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Als sie ankam, ___ der Zug schon abgefahren.',
      translation: 'عندما وصلت كان القطار قد غادر.',
      answer: 'war',
      distractors: ['ist', 'hatte'],
      explanation:
          'ما سبق حدثاً ماضياً: Plusquamperfekt، و[[abfahren]] مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الزمن هنا ولماذا؟',
      german: '1989: Die Grenze öffnet sich.',
      answer: 'المضارع التاريخي لتقريب الحدث',
      distractors: ['المستقبل للتوقّع', 'مضارع للعادة'],
      explanation: 'التاريخ ماضٍ والفعل مضارع.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة كلام داخلي؟',
      answer: 'Was sollte sie jetzt bloß machen?',
      distractors: [
        'Sie fragte: „Was soll ich machen?“',
        'Sie weiß, was sie macht.',
      ],
      optionsAreGerman: true,
      explanation: 'ضمير الغائب وPräteritum بلا [[sie dachte]].',
    ),
    WordOrderExercise(
      sentence: 'Er sollte seine Heimat nie wiedersehen.',
      translation: 'لن يرى وطنه بعد ذلك أبداً.',
      explanation: '[[sollte]] هنا مستقبل داخل الماضي.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[haben]]: [[Er war müde, denn er ___ schlecht '
          'geschlafen.]]',
      answer: 'hatte',
      explanation: 'السبب سبق الحالة: Plusquamperfekt.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Nachdem er gegessen ___, ging er spazieren.',
      translation: 'بعد أن أكل ذهب يتمشّى.',
      answer: 'hatte',
      distractors: ['hat', 'war'],
      topic: 'tenses',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة في المضارع التاريخي؟',
      answer: '1961 baut die DDR eine Mauer.',
      distractors: [
        '1961 baute die DDR eine Mauer.',
        'Bald wird eine Mauer gebaut.',
      ],
      optionsAreGerman: true,
      topic: 'present',
    ),
    MultipleChoiceExercise(
      prompt: 'ما نوع الجملة الثانية؟',
      german: 'Er lauschte. War da nicht ein Schritt?',
      answer: 'كلام داخلي للشخصية',
      distractors: ['سؤال للقارئ عن معلومة', 'كلام مباشر'],
      topic: 'inner',
    ),
    FillBlankExercise(
      sentence: 'Niemand ahnte, dass der Frieden nur ein Jahr dauern ___.',
      translation: 'لم يتوقّع أحد أنّ السلام لن يدوم إلا سنة.',
      answer: 'sollte',
      distractors: ['soll', 'muss'],
      topic: 'future',
    ),
    WordOrderExercise(
      sentence: 'Plötzlich geht das Licht aus.',
      translation: 'فجأة ينطفئ الضوء.',
      topic: 'present',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Straße war nass. Es ___ in der Nacht geregnet.',
      translation: 'كان الشارع مبلّلاً. كانت قد أمطرت في الليل.',
      answer: 'hatte',
      distractors: ['hat', 'war'],
      topic: 'tenses',
      explanation: 'خلفية سابقة: Plusquamperfekt.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ زمن للحدث الرئيسي في رواية؟',
      answer: 'Präteritum',
      distractors: ['Plusquamperfekt', 'Futur I'],
      optionsAreGerman: true,
      topic: 'tenses',
      explanation: 'زمن السرد المعتاد.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[sein]]: [[Sie weinte, weil ihr Hund weggelaufen '
          '___.]]',
      answer: 'war',
      topic: 'tenses',
      explanation: '[[weglaufen]] مع [[sein]] في Plusquamperfekt.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الخلفية وما الحدث؟',
      german: 'Er hatte alles verloren. Da klingelte es.',
      answer: 'الخسارة خلفية، والجرس حدث',
      distractors: ['الجرس خلفية', 'الاثنان مستقبل'],
      topic: 'tenses',
      explanation: 'Plusquamperfekt للخلفية.',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا نستعمل المضارع التاريخي؟',
      answer: 'ليعيش القارئ الحدث',
      distractors: ['لأنّ الحدث لم ينتهِ', 'لأنّه أسهل نحوياً'],
      topic: 'present',
      explanation: 'يقرّب الماضي من القارئ.',
    ),
    FillBlankExercise(
      sentence: '1990: Deutschland ___ wieder ein Land. (historisches Präsens)',
      translation:
          '1990: تصير ألمانيا من جديد بلداً واحداً. (المضارع التاريخي)',
      answer: 'wird',
      distractors: ['wurde', 'würde'],
      topic: 'present',
      explanation: 'الزمن المطلوب هنا هو المضارع.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى المضارع التاريخي:',
      german: 'Der König starb im Mai.',
      answer: 'Der König stirbt im Mai.',
      distractors: [
        'Der König ist im Mai gestorben.',
        'Der König würde im Mai sterben.',
      ],
      optionsAreGerman: true,
      topic: 'present',
      explanation: 'المعنى نفسه: [[sterben, er stirbt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الخطأ هنا؟',
      german: 'Er kam herein, setzt sich und trank Tee.',
      answer: 'تنقّل في الأزمنة بلا سبب',
      distractors: ['لا خطأ', 'الفاعل ناقص'],
      topic: 'present',
      explanation: 'نبقى في زمن واحد: [[kam, setzte, trank]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الكلام المباشر المقابل؟',
      german: 'Wo war sie nur?',
      answer: 'Er dachte: „Wo ist sie nur?“',
      distractors: [
        'Er fragte sie: „Wo warst du?“',
        'Sie sagte: „Hier bin ich.“',
      ],
      optionsAreGerman: true,
      topic: 'inner',
      explanation: 'الكلام الداخلي يحوّل المضارع إلى Präteritum.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما علامات الكلام الداخلي؟',
      answer: 'ضمير الغائب وPräteritum بلا [[er dachte]]',
      distractors: ['علامتا اقتباس وضمير أنا', 'Konjunktiv I مع [[dass]]'],
      topic: 'inner',
      explanation: 'أفكار الشخصية داخل صوت الراوي.',
    ),
    FillBlankExercise(
      sentence: 'Er zitterte. ___ er wirklich hineingehen? (erlebte Rede)',
      translation: 'كان يرتجف. هل عليه حقّاً أن يدخل؟',
      answer: 'Sollte',
      distractors: ['Soll', 'Solle'],
      topic: 'inner',
      explanation: 'الكلام الداخلي في Präteritum: [[sollte]].',
    ),
    FillBlankExercise(
      sentence:
          'Sie lernte dort einen Mann kennen, den sie später heiraten ___.',
      translation: 'تعرّفت هناك إلى رجل ستتزوّجه لاحقاً.',
      answer: 'sollte',
      distractors: ['soll', 'hat'],
      topic: 'future',
      explanation: 'مستقبل داخل الماضي.',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[sollen]]: [[Es ___ noch Jahre dauern, bis der Krieg '
          'endete.]]',
      answer: 'sollte',
      topic: 'future',
      explanation: 'الراوي يعرف ما سيأتي.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نفهم؟',
      german: 'Er ging. Er sollte nie zurückkommen.',
      answer: 'لم يعد بعد ذلك أبداً',
      distractors: ['كان ممنوعاً من الذهاب', 'عاد بسرعة'],
      topic: 'future',
      explanation: 'هنا [[sollte]] تحكي ما حدث لاحقاً.',
    ),
    WordOrderExercise(
      sentence: 'War das wirklich ihre Stimme gewesen?',
      translation: 'هل كان هذا صوتها حقّاً؟',
      topic: 'inner',
      explanation: 'سؤال داخلي في Plusquamperfekt.',
    ),
  ],
  words: c1PastTensesNarrativeWords,
);
