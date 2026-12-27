import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_nominal_temporal.dart';

const b2NominalTemporal = Lesson(
  id: 'b2-22-nominal-temporal',
  levelCode: 'B2',
  title: 'الزمن بالاسم: vor و nach و bei و seit',
  titleGerman: 'Nominalisierung: Zeit',
  sections: [
    ExplanationSection(
      title: 'من الرابطة إلى حرف الجر',
      body:
          'لكل رابطة زمنية حرف جر بالمعنى نفسه:\n'
          '[[bevor → vor]] · [[nachdem → nach]] · [[als / wenn → bei]] · '
          '[[seitdem → seit]] · [[bis → bis zu]]\n'
          'كل هذه الحروف مع Dativ.',
      phrases: [
        Phrase(
          'Bevor er abreiste, … → Vor seiner Abreise …',
          'قبل أن يسافر … ← قبل سفره …',
        ),
        Phrase(
          'Nachdem sie angekommen war, … → Nach ihrer Ankunft …',
          'بعد أن وصلت … ← بعد وصولها …',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ماذا يحدث للفاعل؟',
      body:
          'إذا كان الفاعل ضميراً يصير ضمير ملكية: [[er kam an → seine '
          'Ankunft]].\n'
          'وإذا كان اسماً يصير Genitiv: [[die Firma wurde gegründet → die '
          'Gründung der Firma]].',
      phrases: [
        Phrase(
          'Seit der Gründung der Firma leitet sie das Team.',
          'تدير الفريق منذ تأسيس الشركة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المفعول أيضاً يصير Genitiv',
      body:
          '[[als man den Direktor ernannte → bei der Ernennung des '
          'Direktors]]',
      phrases: [
        Phrase(
          'Bei der Ernennung des Direktors waren alle dabei.',
          'كان الجميع حاضرين عند تعيين المدير.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'während للزمن',
      body: '[[während]] حرف جر أيضاً، لكن مع Genitiv:',
      phrases: [
        Phrase(
          'Während seiner Amtszeit wurden zwei Schulen gebaut.',
          'بُنيت مدرستان خلال فترة ولايته.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Vor dem Rücktritt des Ministers gab es lange Diskussionen.',
      'قبل استقالة الوزير جرت نقاشات طويلة.',
    ),
    Phrase(
      'Nach der Übernahme der Firma änderte sich vieles.',
      'بعد الاستحواذ على الشركة تغيّر الكثير.',
    ),
    Phrase(
      'Seit ihrer Beförderung verdient sie mehr.',
      'تكسب أكثر منذ ترقيتها.',
    ),
    Phrase('Bis zu seinem Tod schrieb er Bücher.', 'كتب كتباً حتى وفاته.'),
    Phrase(
      'Beim Verlassen des Büros schaltet man das Licht aus.',
      'عند مغادرة المكتب يُطفأ النور.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Bevor die Prüfung beginnt, … → Vor ___ der Prüfung …',
      translation: 'قبل أن يبدأ الامتحان … ← قبل بداية الامتحان …',
      answer: 'dem Beginn',
      distractors: ['den Beginn', 'des Beginns'],
      explanation: '[[vor]] الزمنية مع Dativ: [[dem Beginn]].',
    ),
    FillBlankExercise(
      sentence: 'Nachdem er zurückgekehrt war, … → Nach ___ Rückkehr …',
      translation: 'بعد أن عاد … ← بعد عودته …',
      answer: 'seiner',
      distractors: ['seine', 'er'],
      explanation: 'الفاعل [[er]] يصير [[sein-]]، وDativ المؤنّث: [[seiner]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'seitdem sie umgezogen ist',
      answer: 'seit ihrem Umzug',
      distractors: ['nach ihr Umzug', 'seit sie Umzug'],
      optionsAreGerman: true,
      explanation: '[[seitdem → seit]] مع Dativ: [[ihrem Umzug]].',
    ),
    WordOrderExercise(
      sentence: 'Nach dem Essen gehen wir spazieren.',
      translation: 'نتمشّى بعد الأكل.',
      explanation: 'حرف الجر مع الاسم في المكان الأول، ثم الفعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بحرف جر: [[Als sie ankam, regnete es. → ___ ihrer Ankunft '
          'regnete es.]]',
      answer: 'Bei',
      explanation: '[[als]] للّحظة نفسها تصير [[bei]] + Dativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bevor sie heirateten, … → ___ ihrer Hochzeit …',
      translation: 'قبل أن يتزوّجا … ← قبل زواجهما …',
      answer: 'Vor',
      distractors: ['Nach', 'Seit'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence:
          'Nachdem der Chef zurückgetreten war, … → Nach dem Rücktritt ___ '
          '…',
      translation: 'بعد أن استقال المدير … ← بعد استقالة المدير …',
      answer: 'des Chefs',
      distractors: ['der Chef', 'den Chef'],
      topic: 'subject',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'nachdem sie angekommen waren',
      answer: 'nach ihrer Ankunft',
      distractors: ['vor ihrer Ankunft', 'nach sie Ankunft'],
      optionsAreGerman: true,
      topic: 'transform',
    ),
    FillBlankExercise(
      sentence: 'Seit ___ Beförderung hat er wenig Freizeit.',
      translation: 'عنده وقت فراغ قليل منذ ترقيته.',
      answer: 'seiner',
      distractors: ['seine', 'seinen'],
      topic: 'case',
    ),
    WordOrderExercise(
      sentence: 'Seit der Gründung wächst die Firma.',
      translation: 'تنمو الشركة منذ تأسيسها.',
      topic: 'preposition',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما حرف الجر المقابل لـ[[bevor]]؟',
      answer: 'vor',
      distractors: ['seit', 'bei'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: '[[bevor → vor]]: قبل.',
    ),
    FillBlankExercise(
      sentence:
          'Seitdem er krank war, isst er gesund. → ___ seiner Krankheit '
          'isst er gesund.',
      translation: 'منذ مرضه يأكل طعاماً صحّياً.',
      answer: 'Seit',
      distractors: ['Vor', 'Bis'],
      topic: 'preposition',
      explanation: '[[seitdem → seit]]: منذ.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمتين: [[Er arbeitete, bis er starb. → Er arbeitete ___ '
          'seinem Tod.]]',
      answer: 'bis zu',
      topic: 'preposition',
      explanation: '[[bis]] مع جملة تصير [[bis zu]] + Dativ.',
    ),
    FillBlankExercise(
      sentence:
          'Wenn man die Straße überquert, … → ___ Überqueren der Straße …',
      translation: 'عندما نعبر الشارع … ← عند عبور الشارع …',
      answer: 'Beim',
      distractors: ['Nach', 'Vor das'],
      topic: 'preposition',
      explanation: 'التحويل: [[wenn → bei]]: [[bei dem = beim]].',
    ),
    FillBlankExercise(
      sentence: 'Als das Kind geboren wurde, … → Bei der Geburt ___ …',
      translation: 'عندما وُلد الطفل … ← عند ولادة الطفل …',
      answer: 'des Kindes',
      distractors: ['das Kind', 'dem Kind'],
      topic: 'subject',
      explanation: 'الفاعل يصير Genitiv: [[des Kindes]].',
    ),
    FillBlankExercise(
      sentence: 'Nachdem sie abgereist war, … → Nach ___ Abreise …',
      translation: 'بعد أن سافرت … ← بعد سفرها …',
      answer: 'ihrer',
      distractors: ['ihre', 'seiner'],
      topic: 'subject',
      explanation: '[[sie → ihr-]]، وDativ المؤنّث: [[ihrer]].',
    ),
    TypingExercise(
      prompt: 'أكمل بضمير ملكية: [[Bevor ich abfahre, … → Vor ___ Abfahrt …]]',
      answer: 'meiner',
      topic: 'subject',
      explanation: '[[ich → mein-]]، و[[die Abfahrt]] في Dativ: [[meiner]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا يصير الفاعل إذا كان اسماً؟',
      german: 'der Minister trat zurück',
      answer: 'der Rücktritt des Ministers',
      distractors: ['der Rücktritt der Minister', 'der Rücktritt dem Minister'],
      optionsAreGerman: true,
      topic: 'subject',
      explanation: 'الاسم الفاعل يصير Genitiv: [[des Ministers]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'bevor das Konzert beginnt',
      answer: 'vor Beginn des Konzerts',
      distractors: ['nach Beginn des Konzerts', 'vor das Konzert beginnt'],
      optionsAreGerman: true,
      topic: 'transform',
      explanation: '[[vor Beginn]] تعبير شائع بلا أداة، وبعده Genitiv.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة:',
      german: 'nach seiner Rückkehr',
      answer: 'nachdem er zurückgekehrt war',
      distractors: ['bevor er zurückkehrte', 'nachdem seine zurückgekehrt war'],
      optionsAreGerman: true,
      topic: 'transform',
      explanation:
          'حرف الجرّ يصير رابطة، وكلمة الملكية تصير الفاعل، والاسم يصير '
          'فعلاً: [[nach → nachdem]]، و[[seiner → er]].',
    ),
    TypingExercise(
      prompt:
          'حوّل الفعل إلى اسم: [[Die Firma wurde 1990 gegründet. → die ___ '
          'der Firma]]',
      answer: 'Gründung',
      topic: 'transform',
      explanation: 'التحويل: [[gründen → die Gründung]].',
    ),
    WordOrderExercise(
      sentence: 'Vor der Reise packt sie ihren Koffer.',
      translation: 'تجهّز حقيبتها قبل السفر.',
      topic: 'transform',
      explanation: 'المعنى نفسه: [[vor der Reise]] = [[bevor sie reist]].',
    ),
    FillBlankExercise(
      sentence: 'Nach ___ Abschluss sucht er Arbeit.',
      translation: 'يبحث عن عمل بعد تخرّجه.',
      answer: 'seinem',
      distractors: ['seinen', 'sein'],
      topic: 'case',
      explanation: '[[der Abschluss]] في Dativ: [[seinem]].',
    ),
    FillBlankExercise(
      sentence: 'Während ___ Amtszeit stiegen die Löhne.',
      translation: 'ارتفعت الأجور خلال فترة ولايتها.',
      answer: 'ihrer',
      distractors: ['ihre', 'ihren'],
      topic: 'case',
      explanation: '[[während]] مع Genitiv، والمؤنّث: [[ihrer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Seit dem Umzug wohnt er allein.',
      distractors: [
        'Seit den Umzug wohnt er allein.',
        'Seit der Umzug wohnt er allein.',
      ],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[seit]] مع Dativ المذكّر: [[dem Umzug]].',
    ),
  ],
  words: b2NominalTemporalWords,
);
