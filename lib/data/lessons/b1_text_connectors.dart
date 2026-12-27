import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_text_connectors.dart';

const b1TextConnectors = Lesson(
  id: 'b1-44-text-connectors',
  levelCode: 'B1',
  title: 'رسائل رسمية: بناء النصّ',
  titleGerman: 'Textaufbau im formellen Brief',
  sections: [
    ExplanationSection(
      title: 'أجزاء الرسالة',
      body:
          'بعد التحية فاصلة، ثمّ نبدأ السطر الأوّل بحرف صغير: [[Sehr '
          'geehrte Frau Wolf,]] ثمّ [[ich schreibe Ihnen, weil …]]\n'
          'وفي الآخر [[Mit freundlichen Grüßen]] بلا فاصلة ولا نقطة.',
      phrases: [
        Phrase(
          'Betreff: Beschwerde über die Lieferung',
          'الموضوع: شكوى بشأن التوصيل',
        ),
        Phrase('Sehr geehrte Damen und Herren,', 'السادة والسيّدات المحترمون'),
        Phrase(
          'Sehr geehrter Herr Wolf, / Sehr geehrte Frau Wolf,',
          'حضرة السيّد / السيّدة فولف',
        ),
        Phrase('Mit freundlichen Grüßen', 'مع أطيب التحيّات'),
      ],
    ),
    ExplanationSection(
      title: 'ترتيب الأفكار',
      body:
          '[[zunächst]] (أوّلاً) ← [[außerdem]] (بالإضافة إلى ذلك) ← '
          '[[schließlich]] أو [[abschließend]] (أخيراً / ختاماً).\n'
          'وللنتيجة: [[deshalb]] و[[folglich]] (وبالتالي). بعد كلّ هذه '
          'الكلمات يأتي الفعل مباشرة:',
      phrases: [
        Phrase(
          'Das Gerät ist kaputt. Folglich möchte ich mein Geld zurück.',
          'الجهاز معطّل. وبالتالي أريد استرداد مالي.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الطلب المهذّب',
      body: 'في الرسالة الرسمية نطلب بـKonjunktiv II:',
      phrases: [
        Phrase(
          'Ich wäre Ihnen dankbar, wenn Sie mir helfen könnten.',
          'أكون ممتنّاً لكم لو ساعدتموني.',
        ),
        Phrase(
          'Könnten Sie mir bitte einen Termin nennen?',
          'هل يمكنكم من فضلكم تحديد موعد لي؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الأسلوب',
      body:
          '[[Sie]] و[[Ihnen]] و[[Ihr]] بحرف كبير دائماً. ولا نستعمل '
          '[[Hallo]] ولا [[Liebe Grüße]] ولا الاختصارات العامّية.',
    ),
  ],
  examples: [
    Phrase(
      'Sehr geehrte Damen und Herren, ich habe eine Frage zu meiner '
          'Rechnung.',
      'السادة والسيّدات المحترمون، عندي سؤال عن فاتورتي.',
    ),
    Phrase(
      'Zunächst möchte ich mich für Ihre Hilfe bedanken.',
      'أوّلاً أودّ أن أشكركم على مساعدتكم.',
    ),
    Phrase(
      'Außerdem fehlt ein Teil der Bestellung.',
      'بالإضافة إلى ذلك ينقص جزء من الطلبية.',
    ),
    Phrase(
      'Ich wäre Ihnen dankbar, wenn Sie mir bald antworten würden.',
      'أكون ممتنّاً لكم لو أجبتموني قريباً.',
    ),
    Phrase(
      'Mit freundlichen Grüßen Karim Adler',
      'مع أطيب التحيّات، كريم أدلر',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sehr ___ Frau Doktor Lehmann,',
      translation: 'حضرة الدكتورة ليمان،',
      answer: 'geehrte',
      distractors: ['geehrter', 'geehrten'],
      explanation:
          'مع [[Frau]] نكتب [[geehrte]]، ومع [[Herr]] نكتب [[geehrter]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ختام مناسب لرسالة رسمية؟',
      answer: 'Mit freundlichen Grüßen',
      distractors: ['Bis bald, Küsse', 'Tschüss und mach’s gut'],
      optionsAreGerman: true,
      explanation: 'الختام الرسمي: [[Mit freundlichen Grüßen]].',
    ),
    FillBlankExercise(
      sentence:
          'Der Drucker funktioniert nicht. ___ möchte ich ihn zurückgeben.',
      translation: 'الطابعة لا تعمل. لذلك أريد إرجاعها.',
      answer: 'Deshalb',
      distractors: ['Trotzdem', 'Obwohl'],
      explanation: 'الإرجاع نتيجة العطل: [[deshalb]].',
    ),
    WordOrderExercise(
      sentence: 'Ich wäre Ihnen dankbar, wenn Sie mich anrufen könnten.',
      translation: 'أكون ممتنّاً لكم لو اتّصلتم بي.',
      explanation:
          '[[wäre]] في المكان الثاني، و[[anrufen könnten]] في آخر جملة '
          '[[wenn]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sehr geehrte ___ und Herren,]]',
      answer: 'Damen',
      explanation: 'تحية رسمية لا نعرف فيها اسم الشخص.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Sehr ___ Herr Krüger,',
      translation: 'حضرة السيّد كروغر،',
      answer: 'geehrter',
      distractors: ['geehrte', 'geehrtes'],
      topic: 'letter-parts',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تضيف نقطة جديدة؟',
      answer: 'außerdem',
      distractors: ['folglich', 'zunächst'],
      optionsAreGerman: true,
      topic: 'connectors',
    ),
    FillBlankExercise(
      sentence:
          'Sie haben nicht geantwortet. ___ schreibe ich Ihnen noch einmal.',
      translation: 'لم تجيبوا. لذلك أكتب لكم مرّة أخرى.',
      answer: 'Deshalb',
      distractors: ['Trotzdem', 'Abschließend'],
      topic: 'connectors',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ طلب مناسب لرسالة رسمية؟',
      answer: 'Könnten Sie mir bitte das Formular schicken?',
      distractors: [
        'Schick mir mal das Formular!',
        'Ich will sofort das Formular!',
      ],
      optionsAreGerman: true,
      topic: 'polite',
    ),
    WordOrderExercise(
      sentence: 'Ich wäre Ihnen dankbar, wenn Sie mir helfen könnten.',
      translation: 'أكون ممتنّاً لكم لو ساعدتموني.',
      topic: 'polite',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ماذا نكتب بعد [[Betreff]]؟',
      answer: 'das Thema des Briefes',
      distractors: ['den Namen des Hundes', 'die Unterschrift'],
      optionsAreGerman: true,
      topic: 'letter-parts',
      explanation: '[[der Betreff]]: موضوع الرسالة في بضع كلمات.',
    ),
    TypingExercise(
      prompt: 'أكمل الختام: [[Mit freundlichen ___]]',
      answer: 'Grüßen',
      topic: 'letter-parts',
      explanation:
          'بعد [[mit]] يأتي Dativ، وفي الجمع نضيف [[-n]] إلى الاسم: [[die '
          'Grüße → mit … Grüßen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نبدأ السطر الأوّل بعد [[Sehr geehrte Frau Kern,]]؟',
      answer: 'ich schreibe Ihnen, weil …',
      distractors: ['Ich schreibe Ihnen, weil …', 'ICH SCHREIBE IHNEN, weil …'],
      optionsAreGerman: true,
      topic: 'letter-parts',
      explanation: 'بعد الفاصلة نواصل بحرف صغير.',
    ),
    FillBlankExercise(
      sentence: 'Sehr geehrte ___ und Herren,',
      translation: 'السادة والسيّدات المحترمون،',
      answer: 'Damen',
      distractors: ['Dame', 'Frauen'],
      topic: 'letter-parts',
      explanation:
          'نكتب لأشخاص لا نعرف أسماءهم، فنخاطب الجميع بالجمع: [[die Dame → '
          'die Damen]]، ثم [[Herren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'لا تعرف من سيقرأ الرسالة. أيّ تحية تختار؟',
      answer: 'Sehr geehrte Damen und Herren,',
      distractors: ['Hallo Leute,', 'Lieber Peter,'],
      optionsAreGerman: true,
      topic: 'letter-parts',
      explanation: 'التحية الرسمية لأشخاص لا نعرف أسماءهم.',
    ),
    FillBlankExercise(
      sentence:
          'Zunächst möchte ich mich vorstellen. ___ möchte ich eine Frage '
          'stellen.',
      translation: 'أوّلاً أودّ أن أقدّم نفسي. بعد ذلك أودّ أن أطرح سؤالاً.',
      answer: 'Danach',
      distractors: ['Obwohl', 'Weil'],
      topic: 'connectors',
      explanation: 'خطوة تالية، والفعل يأتي مباشرة: [[danach]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تناسب الجملة الأخيرة في النصّ؟',
      answer: 'abschließend',
      distractors: ['zunächst', 'einerseits'],
      optionsAreGerman: true,
      topic: 'connectors',
      explanation: '[[abschließend]]: ختاماً.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Das Zimmer war schmutzig. ___ war es sehr laut.]] '
          '(بالإضافة إلى ذلك)',
      answer: 'Außerdem',
      topic: 'connectors',
      explanation: 'نضيف نقطة ثانية: [[außerdem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Folglich muss ich den Termin absagen.',
      distractors: [
        'Folglich ich muss den Termin absagen.',
        'Folglich den Termin muss ich absagen.',
      ],
      optionsAreGerman: true,
      topic: 'connectors',
      explanation: '[[folglich]] في المكان الأوّل، والفعل في الثاني.',
    ),
    WordOrderExercise(
      sentence: 'Außerdem habe ich noch keine Rechnung bekommen.',
      translation: 'بالإضافة إلى ذلك لم أستلم فاتورة بعد.',
      topic: 'connectors',
      explanation: '[[außerdem]] ثمّ الفعل [[habe]] مباشرة.',
    ),
    FillBlankExercise(
      sentence: '___ Sie mir bitte sagen, wann das Büro öffnet?',
      translation: 'هل يمكنكم أن تقولوا لي متى يفتح المكتب؟',
      answer: 'Könnten',
      distractors: ['Könnte', 'Konnten'],
      topic: 'polite',
      explanation: 'طلب مهذّب مع Konjunktiv II، ومع [[Sie]]: [[könnten]].',
    ),
    FillBlankExercise(
      sentence: 'Ich würde ___ über eine schnelle Antwort freuen.',
      translation: 'يسعدني جواب سريع.',
      answer: 'mich',
      distractors: ['mir', 'sich'],
      topic: 'polite',
      explanation: '[[sich freuen]] مع [[ich]]: [[mich]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ gern wissen, ob das Zimmer frei ist.]] (würde)',
      answer: 'würde',
      topic: 'polite',
      explanation: 'طلب مهذّب: [[ich würde gern wissen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Es wäre nett, ___.]]',
      answer: 'wenn Sie mir antworten würden',
      distractors: [
        'wenn Sie würden mir antworten',
        'dass Sie mir zu antworten',
      ],
      optionsAreGerman: true,
      topic: 'polite',
      explanation: 'الفعل [[würden]] في آخر جملة [[wenn]].',
    ),
    WordOrderExercise(
      sentence: 'Könnten Sie mir bitte den Vertrag zuschicken?',
      translation: 'هل يمكنكم من فضلكم إرسال العقد إليّ؟',
      topic: 'polite',
      explanation: '[[könnten]] أوّلاً في السؤال، والمصدر في الآخر.',
    ),
  ],
  words: b1TextConnectorsWords,
);
