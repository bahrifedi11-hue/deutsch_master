import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_reported_questions.dart';

const b2ReportedQuestions = Lesson(
  id: 'b2-13-reported-questions',
  levelCode: 'B2',
  title: 'نقل الأسئلة والأوامر',
  titleGerman: 'Indirekte Fragen und Aufforderungen',
  sections: [
    ExplanationSection(
      title: 'السؤال بلا أداة استفهام',
      body:
          'السؤال الذي جوابه نعم أو لا يُنقل بـ[[ob]]، والفعل في الآخر '
          'بصيغة Konjunktiv I:',
      phrases: [
        Phrase(
          '„Haben Sie Zeit?“ → Sie fragte, ob er Zeit habe.',
          '«هل عندك وقت؟» ← سألته هل عنده وقت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'السؤال بأداة استفهام',
      body: 'تبقى أداة الاستفهام، والفعل في الآخر:',
      phrases: [
        Phrase(
          '„Wo wohnen Sie?“ → Sie fragte, wo er wohne.',
          '«أين تسكن؟» ← سألته أين يسكن.',
        ),
        Phrase(
          '„Warum sind Sie gegangen?“ → Sie fragte, warum er gegangen sei.',
          '«لماذا ذهبت؟» ← سألته لماذا ذهب.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأمر والطلب',
      body: 'الأمر يُنقل بـ[[sollen]]، والطلب اللطيف بـ[[mögen]] (رسمي):',
      phrases: [
        Phrase(
          '„Warten Sie!“ → Er sagte, sie solle warten.',
          '«انتظري!» ← قال لها أن تنتظر.',
        ),
        Phrase(
          '„Bitte warten Sie!“ → Er bat sie, sie möge warten.',
          '«انتظري من فضلك!» ← رجاها أن تنتظر.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الزمان والمكان',
      body:
          'إذا نقلنا الكلام في وقت آخر أو من مكان آخر، تتغيّر بعض '
          'الكلمات:\n'
          '[[heute → an diesem Tag]] · [[morgen → am nächsten Tag]] · '
          '[[gestern → am Tag davor]] · [[hier → dort]]',
      phrases: [
        Phrase(
          '„Ich fange morgen hier an.“ → Er sagte, er fange am nächsten '
              'Tag dort an.',
          '«سأبدأ هنا غداً». ← قال إنّه سيبدأ هناك في اليوم التالي.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Personaler fragte, ob sie teamfähig sei.',
      'سألها مسؤول التوظيف هل تستطيع العمل ضمن فريق.',
    ),
    Phrase(
      'Sie wollte wissen, wann die Probearbeit beginne.',
      'أرادت أن تعرف متى يبدأ يوم العمل التجريبي.',
    ),
    Phrase(
      'Er fragte die Bewerberin, wie viel sie verdienen wolle.',
      'سأل المتقدّمة كم تريد أن تكسب.',
    ),
    Phrase(
      'Die Chefin sagte, er solle seine Zeugnisse mitbringen.',
      'قالت له المديرة أن يحضر شهاداته.',
    ),
    Phrase(
      'Man bat ihn, er möge kurz im Flur warten.',
      'طُلب منه بلطف أن ينتظر قليلاً في الممرّ.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Chef fragte, ___ sie Englisch spreche.',
      translation: 'سألها المدير هل تتكلّم الإنجليزية.',
      answer: 'ob',
      distractors: ['dass', 'wenn'],
      explanation: 'السؤال بلا أداة استفهام يُنقل بـ[[ob]].',
    ),
    FillBlankExercise(
      sentence: '„Kommen Sie pünktlich!“ → Er sagte, sie ___ pünktlich kommen.',
      translation: '«تعالي في الموعد!» ← قال لها أن تأتي في الموعد.',
      answer: 'solle',
      distractors: ['sei', 'werde'],
      explanation: 'الأمر يُنقل بـ[[sollen]]: [[sie solle]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Sie fragte ihn: „Wo arbeiten Sie?“',
      answer: 'Sie fragte ihn, wo er arbeite.',
      distractors: [
        'Sie fragte ihn, wo arbeite er.',
        'Sie fragte ihn, ob er arbeite.',
      ],
      optionsAreGerman: true,
      explanation: 'تبقى [[wo]]، والفعل في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er fragte, wann das Gespräch beginne.',
      translation: 'سأل متى تبدأ المقابلة.',
      explanation:
          'أداة الاستفهام [[wann]] أولاً، والفعل [[beginne]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[„Setzen Sie sich bitte!“ → Er bat sie, sie ___ sich '
          'setzen.]] (طلب لطيف، mögen)',
      answer: 'möge',
      explanation: 'الطلب اللطيف يُنقل بـ[[möge]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Man fragte ihn, ___ er schon Erfahrung habe.',
      translation: 'سُئل هل عنده خبرة.',
      answer: 'ob',
      distractors: ['dass', 'als'],
      topic: 'yesno',
    ),
    WordOrderExercise(
      sentence: 'Sie fragte, warum er kündigen wolle.',
      translation: 'سألته لماذا يريد ترك العمل.',
      topic: 'wquestion',
    ),
    FillBlankExercise(
      sentence:
          '„Rufen Sie morgen an!“ → Sie sagte, er ___ am nächsten Tag '
          'anrufen.',
      translation: '«اتّصل غداً!» ← قالت له أن يتّصل في اليوم التالي.',
      answer: 'solle',
      distractors: ['habe', 'sei'],
      topic: 'command',
    ),
    MultipleChoiceExercise(
      prompt: 'قال المدير هذا يوم الاثنين، وننقله بعد أسبوع. أي نقل صحيح؟',
      german: '„Ich komme morgen.“',
      answer: 'Er sagte, er komme am nächsten Tag.',
      distractors: [
        'Er sagte, er komme am Tag davor.',
        'Er sagte, er komme an diesem Tag.',
      ],
      optionsAreGerman: true,
      topic: 'time',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Er fragte sie: „Sind Sie verheiratet?“',
      answer: 'Er fragte sie, ob sie verheiratet sei.',
      distractors: [
        'Er fragte sie, dass sie verheiratet sei.',
        'Er fragte sie, ob sei sie verheiratet.',
      ],
      optionsAreGerman: true,
      topic: 'yesno',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Sie fragte mich, ___ die Stelle noch frei sei.',
      translation: 'سألتني هل الوظيفة ما زالت شاغرة.',
      answer: 'ob',
      distractors: ['dass', 'weil'],
      topic: 'yesno',
      explanation: 'سؤال جوابه نعم أو لا: [[ob]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[„Haben Sie Fragen?“ → Er fragte, ___ sie '
          'Fragen habe.]]',
      answer: 'ob',
      topic: 'yesno',
      explanation: 'لا توجد أداة استفهام، فنستعمل [[ob]].',
    ),
    WordOrderExercise(
      sentence: 'Er fragte, ob sie allein wohne.',
      translation: 'سألها هل تسكن وحدها.',
      topic: 'yesno',
      explanation: '[[ob]] أولاً، والفعل [[wohne]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا قالت مباشرة؟',
      german: 'Sie fragte, ob er Kinder habe.',
      answer: '„Haben Sie Kinder?“',
      distractors: ['„Wie viele Kinder haben Sie?“', '„Sie haben Kinder.“'],
      optionsAreGerman: true,
      topic: 'yesno',
      explanation: '[[ob]] تعني سؤالاً جوابه نعم أو لا.',
    ),
    FillBlankExercise(
      sentence: '„Wann beginnt der Kurs?“ → Er fragte, ___ der Kurs beginne.',
      translation: '«متى تبدأ الدورة؟» ← سأل متى تبدأ الدورة.',
      answer: 'wann',
      distractors: ['ob', 'dass'],
      topic: 'wquestion',
      explanation: 'تبقى أداة الاستفهام: [[wann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er fragte, wie sie heiße.',
      distractors: [
        'Er fragte, wie heiße sie.',
        'Er fragte, ob wie sie heiße.',
      ],
      optionsAreGerman: true,
      topic: 'wquestion',
      explanation: 'الفعل في الآخر: [[wie sie heiße]].',
    ),
    WordOrderExercise(
      sentence: 'Sie fragte, wo das Büro sei.',
      translation: 'سألت أين المكتب.',
      topic: 'wquestion',
      explanation: '[[wo]] أولاً، و[[sei]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Der Personaler fragte, was sie bisher gemacht ___.',
      translation: 'سألها مسؤول التوظيف ماذا عملت حتى الآن.',
      answer: 'habe',
      distractors: ['sei', 'werde'],
      topic: 'wquestion',
      explanation: 'ماضٍ مع [[haben]]: [[gemacht habe]].',
    ),
    FillBlankExercise(
      sentence: '„Kommen Sie herein!“ → Er sagte, sie ___ hereinkommen.',
      translation: '«ادخلي!» ← قال لها أن تدخل.',
      answer: 'solle',
      distractors: ['werde', 'habe'],
      topic: 'command',
      explanation: 'الأمر يُنقل بـ[[solle]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[„Schreiben Sie mir!“ → Sie sagte, er ___ ihr '
          'schreiben.]] (أمر، sollen)',
      answer: 'solle',
      topic: 'command',
      explanation: 'Konjunktiv I من [[sollen]]: [[er solle]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا قال مباشرة؟',
      german: 'Er sagte, sie solle das Fenster schließen.',
      answer: '„Schließen Sie das Fenster!“',
      distractors: [
        '„Schließen Sie das Fenster?“',
        '„Ich schließe das Fenster.“',
      ],
      optionsAreGerman: true,
      topic: 'command',
      explanation: '[[solle]] تنقل أمراً.',
    ),
    WordOrderExercise(
      sentence: 'Er sagte, sie solle ihn anrufen.',
      translation: 'قال لها أن تتّصل به.',
      topic: 'command',
      explanation: '[[solle]] في المكان الثاني، والمصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ننقل الكلام من مكان آخر. ماذا يصير [[hier]]؟',
      answer: 'dort',
      distractors: ['da oben', 'hierher'],
      optionsAreGerman: true,
      topic: 'time',
      explanation:
          'إذا نقلنا الكلام من مكان آخر تتغيّر الكلمة: [[hier → dort]].',
    ),
    FillBlankExercise(
      sentence:
          'Im Mai sagte er: „Ich habe heute frei.“ → Er sagte, er habe ___ '
          'frei.',
      translation:
          'في مايو قال: «عندي عطلة اليوم». ← قال إنّ عنده عطلة في ذلك '
          'اليوم.',
      answer: 'an diesem Tag',
      distractors: ['am nächsten Tag', 'am Tag davor'],
      topic: 'time',
      explanation: 'نقلنا الكلام فيما بعد: [[heute → an diesem Tag]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ننقل الكلام بعد شهر. ماذا يصير [[gestern]]؟',
      answer: 'am Tag davor',
      distractors: ['am nächsten Tag', 'an diesem Tag'],
      optionsAreGerman: true,
      topic: 'time',
      explanation: '[[gestern]] هو اليوم السابق: [[am Tag davor]].',
    ),
  ],
  words: b2ReportedQuestionsWords,
);
