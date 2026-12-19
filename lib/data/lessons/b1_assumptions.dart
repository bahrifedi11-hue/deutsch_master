import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_assumptions.dart';

const b1Assumptions = Lesson(
  id: 'b1-36-assumptions',
  levelCode: 'B1',
  title: 'ألغاز وقصص بوليسية: الافتراض',
  titleGerman: 'Vermutungen',
  sections: [
    ExplanationSection(
      title: 'درجات الثقة',
      body:
          'الأفعال المساعدة تعبّر أيضاً عن مدى تأكّدنا.\n'
          'نذكر غالباً سبب الافتراض: [[Das Licht ist an. Er muss zu Hause '
          'sein.]]',
      phrases: [
        Phrase(
          'Er muss zu Hause sein.',
          'لا بدّ أنّه في البيت. (متأكّد تقريباً)',
        ),
        Phrase('Er dürfte zu Hause sein.', 'الأرجح أنّه في البيت.'),
        Phrase('Er könnte zu Hause sein.', 'قد يكون في البيت. (ممكن)'),
        Phrase(
          'Er kann nicht zu Hause sein.',
          'لا يمكن أن يكون في البيت. (مستحيل)',
        ),
      ],
    ),
    ExplanationSection(
      title: 'عن الماضي',
      body: 'الفعل المساعد + Partizip II + [[haben]] أو [[sein]]:',
      phrases: [
        Phrase(
          'Er muss das Fenster geöffnet haben.',
          'لا بدّ أنّه فتح النافذة.',
        ),
        Phrase('Sie könnte schon gegangen sein.', 'ربّما تكون قد ذهبت.'),
      ],
    ),
    ExplanationSection(
      title: 'werden + wohl',
      body: 'Futur I مع [[wohl]] لا يعني المستقبل هنا، بل الافتراض عن الآن:',
      phrases: [Phrase('Sie wird wohl krank sein.', 'لعلّها مريضة.')],
    ),
    ExplanationSection(
      title: 'كلمات مفيدة',
      body:
          '[[vermutlich]] و[[wahrscheinlich]] (على الأرجح)، '
          'و[[vielleicht]] (ربّما)، و[[angeblich]] (يُقال، ولست متأكّداً).',
    ),
  ],
  examples: [
    Phrase(
      'Das Licht ist an. Es muss jemand da sein.',
      'الضوء مشتعل. لا بدّ أنّ أحداً هناك.',
    ),
    Phrase(
      'Der Dieb könnte durch die Küche gekommen sein.',
      'ربّما دخل اللصّ من المطبخ.',
    ),
    Phrase(
      'Sie kann nicht die Täterin sein, sie war in Rom.',
      'لا يمكن أن تكون هي الجانية، فقد كانت في روما.',
    ),
    Phrase('Er wird wohl noch schlafen.', 'لعلّه ما زال نائماً.'),
    Phrase(
      'Angeblich hat niemand etwas gesehen.',
      'يُقال إنّ أحداً لم يرَ شيئاً.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Alle Fenster sind dunkel. Sie ___ nicht zu Hause sein.',
      translation: 'كلّ النوافذ مظلمة. لا يمكن أن تكون في البيت.',
      answer: 'kann',
      distractors: ['muss', 'darf'],
      explanation: 'مستحيل تقريباً: [[kann nicht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تعبّر عن أكبر ثقة؟',
      answer: 'Das muss seine Tasche sein.',
      distractors: [
        'Das könnte seine Tasche sein.',
        'Das ist vielleicht seine Tasche.',
      ],
      optionsAreGerman: true,
      explanation: '[[muss]]: المتكلّم متأكّد تقريباً.',
    ),
    FillBlankExercise(
      sentence: 'Er antwortet nicht. Er wird ___ im Training sein.',
      translation: 'لا يجيب. لعلّه في التمرين.',
      answer: 'wohl',
      distractors: ['schon gestern', 'nie'],
      explanation: '[[werden]] + [[wohl]]: افتراض عن الآن.',
    ),
    WordOrderExercise(
      sentence: 'Der Täter muss einen Schlüssel gehabt haben.',
      translation: 'لا بدّ أنّ الجاني كان معه مفتاح.',
      explanation: 'افتراض عن الماضي: في الآخر [[gehabt haben]].',
    ),
    TypingExercise(
      prompt:
          'أكمل (ممكن): [[Das ___ der Hund gewesen sein.]] (können, '
          'Konjunktiv II)',
      answer: 'könnte',
      explanation: 'احتمال: [[könnte]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er ist nass. Es ___ draußen regnen.',
      translation: 'هو مبلّل. لا بدّ أنّها تمطر في الخارج.',
      answer: 'muss',
      distractors: ['kann nicht', 'darf'],
      topic: 'degree',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة افتراض عن الماضي؟',
      answer: 'Sie muss den Brief gelesen haben.',
      distractors: ['Sie muss den Brief lesen.', 'Sie wird den Brief lesen.'],
      optionsAreGerman: true,
      topic: 'past',
    ),
    FillBlankExercise(
      sentence: 'Er könnte den Zug verpasst ___.',
      translation: 'ربّما فاته القطار.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'past',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Anna wird wohl im Büro sein.',
      answer: 'على الأرجح آنا في المكتب الآن.',
      distractors: [
        'من المؤكّد أنّ آنا ليست في المكتب.',
        'كانت آنا في المكتب أمس.',
      ],
      topic: 'werden-wohl',
    ),
    WordOrderExercise(
      sentence: 'Der Schlüssel dürfte in deiner Tasche sein.',
      translation: 'الأرجح أنّ المفتاح في حقيبتك.',
      topic: 'degree',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'المتكلّم غير متأكّد، لكنّ الأمر ممكن. ماذا يقول؟',
      answer: 'Er könnte krank sein.',
      distractors: ['Er muss krank sein.', 'Er kann nicht krank sein.'],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[könnte]]: مجرّد احتمال.',
    ),
    FillBlankExercise(
      sentence: 'Sie war gestern in Paris. Sie ___ nicht die Diebin sein.',
      translation: 'كانت أمس في باريس. لا يمكن أن تكون اللصّة.',
      answer: 'kann',
      distractors: ['muss', 'will'],
      topic: 'degree',
      explanation: 'استحالة: [[kann nicht]].',
    ),
    TypingExercise(
      prompt:
          'أكمل (متأكّد تقريباً): [[Sein Auto steht hier. Er ___ da sein.]]',
      answer: 'muss',
      topic: 'degree',
      explanation: 'يوجد دليل، والمتكلّم متأكّد: [[muss]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما درجة الثقة؟',
      german: 'Das dürfte reichen.',
      answer: 'على الأرجح',
      distractors: ['مستحيل', 'ممنوع'],
      topic: 'degree',
      explanation: '[[dürfte]] في الافتراض تعني «على الأرجح»، لا «مسموح».',
    ),
    WordOrderExercise(
      sentence: 'Die Frau auf dem Foto muss seine Schwester sein.',
      translation: 'لا بدّ أنّ المرأة في الصورة أخته.',
      topic: 'degree',
      explanation: '[[muss]] في المكان الثاني، و[[sein]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Jemand muss hier geraucht ___.',
      translation: 'لا بدّ أنّ أحداً دخّن هنا.',
      answer: 'haben',
      distractors: ['sein', 'hat'],
      topic: 'past',
      explanation: '[[rauchen]] مع [[haben]]: [[geraucht haben]].',
    ),
    FillBlankExercise(
      sentence: 'Der Mann könnte durch das Fenster gestiegen ___.',
      translation: 'ربّما دخل الرجل من النافذة.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'past',
      explanation: '[[steigen]] حركة مع [[sein]]: [[gestiegen sein]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie muss es vergessen ___.]]',
      answer: 'haben',
      topic: 'past',
      explanation: '[[vergessen]] مع [[haben]]، وافتراض عن الماضي.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ترتيب صحيح؟',
      answer: 'Er kann das nicht gemacht haben.',
      distractors: [
        'Er kann das nicht haben gemacht.',
        'Er kann haben das nicht gemacht.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'Partizip II ثمّ [[haben]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Der Dieb muss sehr leise gewesen sein.',
      translation: 'لا بدّ أنّ اللصّ كان هادئاً جدّاً.',
      topic: 'past',
      explanation: 'في الآخر [[gewesen sein]].',
    ),
    FillBlankExercise(
      sentence: 'Das Geschäft ___ wohl schon geschlossen sein.',
      translation: 'لعلّ المحلّ مغلق من قبل.',
      answer: 'wird',
      distractors: ['hat', 'war'],
      topic: 'werden-wohl',
      explanation: 'افتراض مع [[werden]] + [[wohl]] + مصدر في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Kinder ___ wohl im Garten spielen.]] (werden)',
      answer: 'werden',
      topic: 'werden-wohl',
      explanation: '[[die Kinder]] جمع: [[werden]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة لها نفس المعنى؟',
      german: 'Er wird wohl müde sein.',
      answer: 'Er ist wahrscheinlich müde.',
      distractors: ['Er war sicher müde.', 'Er wird nie müde.'],
      optionsAreGerman: true,
      topic: 'werden-wohl',
      explanation: '[[wird wohl]] = على الأرجح الآن.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تقول إنّ المتكلّم ينقل كلاماً ولا يصدّقه تماماً؟',
      answer: 'angeblich',
      distractors: ['sicher', 'natürlich'],
      optionsAreGerman: true,
      topic: 'werden-wohl',
      explanation: '[[angeblich]]: يُقال، ولست متأكّداً.',
    ),
    WordOrderExercise(
      sentence: 'Sie wird wohl den Bus verpasst haben.',
      translation: 'لعلّ الحافلة فاتتها.',
      topic: 'werden-wohl',
      explanation:
          '[[wird wohl]] ثمّ في الآخر [[verpasst haben]]: افتراض عن الماضي.',
    ),
  ],
  words: b1AssumptionsWords,
);
