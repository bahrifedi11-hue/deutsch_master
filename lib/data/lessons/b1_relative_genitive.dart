import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_relative_genitive.dart';

const b1RelativeGenitive = Lesson(
  id: 'b1-29-relative-genitive',
  levelCode: 'B1',
  title: 'كتب وأدب: dessen و deren',
  titleGerman: 'Relativsätze im Genitiv',
  sections: [
    ExplanationSection(
      title: 'الملكية في الجملة الموصولة',
      body:
          'للتعبير عن الملكية نستعمل [[dessen]] و[[deren]] (الذي … ـه / '
          'التي … ـها):',
      phrases: [
        Phrase(
          'der Autor, dessen Roman ich lese',
          'الكاتب الذي أقرأ روايته (مذكّر)',
        ),
        Phrase(
          'das Kind, dessen Eltern arbeiten',
          'الطفل الذي يعمل والداه (محايد)',
        ),
        Phrase(
          'die Autorin, deren Buch ich lese',
          'الكاتبة التي أقرأ كتابها (مؤنّث)',
        ),
        Phrase('die Leute, deren Haus alt ist', 'الناس الذين بيتهم قديم (جمع)'),
      ],
    ),
    ExplanationSection(
      title: 'من أين تأتي؟',
      body:
          '[[Der Autor ist berühmt. Sein Roman ist neu.]]\n'
          '[[Der Autor, dessen Roman neu ist, ist berühmt.]]\n'
          '[[sein]] تصير [[dessen]]، و[[ihr]] تصير [[deren]].',
    ),
    ExplanationSection(
      title: 'بلا أداة',
      body:
          'الاسم بعد [[dessen]] و[[deren]] يأتي دائماً بلا أداة، والصفة '
          'تأخذ نهايات الأسماء بلا أداة: [[der Autor, dessen neuer Roman '
          '…]]',
    ),
    ExplanationSection(
      title: 'الضمير ينظر إلى الوراء',
      body:
          'نختار [[dessen]] أو [[deren]] حسب صاحب الشيء (قبل الفاصلة)، لا '
          'حسب الشيء نفسه:\n'
          '[[die Frau, deren Sohn …]]: المرأة مؤنّث، إذن [[deren]]، مع أنّ '
          '[[Sohn]] مذكّر.',
    ),
  ],
  examples: [
    Phrase(
      'Das ist der Schriftsteller, dessen Bücher ich liebe.',
      'هذا هو الكاتب الذي أحبّ كتبه.',
    ),
    Phrase(
      'Die Dichterin, deren Texte wir lesen, lebt in Prag.',
      'الشاعرة التي نقرأ نصوصها تعيش في براغ.',
    ),
    Phrase(
      'Ich kenne ein Mädchen, dessen Vater Schauspieler ist.',
      'أعرف فتاة أبوها ممثّل.',
    ),
    Phrase(
      'Autoren, deren Romane verfilmt werden, verdienen oft gut.',
      'الكتّاب الذين تتحوّل رواياتهم إلى أفلام يكسبون غالباً جيّداً.',
    ),
    Phrase(
      'Ein Buch, dessen Ende man kennt, ist nicht spannend.',
      'الكتاب الذي تعرف نهايته غير مشوّق.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Mann, ___ Auto hier steht, ist mein Chef.',
      translation: 'الرجل الذي تقف سيّارته هنا هو مديري.',
      answer: 'dessen',
      distractors: ['deren', 'dem'],
      explanation: 'صاحب السيّارة [[der Mann]] مذكّر: [[dessen]].',
    ),
    FillBlankExercise(
      sentence: 'Die Autorin, ___ Roman ich lese, kommt aus Zürich.',
      translation: 'الكاتبة التي أقرأ روايتها من زيورخ.',
      answer: 'deren',
      distractors: ['dessen', 'die'],
      explanation: 'صاحبة الرواية مؤنّث: [[deren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Kind, dessen Mutter krank ist, bleibt bei uns.',
      distractors: [
        'Das Kind, dessen die Mutter krank ist, bleibt bei uns.',
        'Das Kind, deren Mutter krank ist, bleibt bei uns.',
      ],
      optionsAreGerman: true,
      explanation: 'محايد: [[dessen]]، والاسم بعده بلا أداة.',
    ),
    WordOrderExercise(
      sentence: 'Ich suche das Buch, dessen Titel ich vergessen habe.',
      translation: 'أبحث عن الكتاب الذي نسيت عنوانه.',
      explanation:
          '[[dessen Titel]] بعد الفاصلة، وفي الآخر [[vergessen habe]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Nachbarn, ___ Hund immer bellt, ziehen um.]]',
      answer: 'deren',
      explanation: 'أصحاب الكلب جمع: [[deren]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Sänger, ___ Lieder alle kennen, gibt ein Konzert.',
      translation: 'المغنّي الذي يعرف الجميع أغانيه يقيم حفلاً.',
      answer: 'dessen',
      distractors: ['deren', 'den'],
      topic: 'dessen-deren',
    ),
    FillBlankExercise(
      sentence: 'Die Schüler, ___ Noten gut sind, bekommen einen Preis.',
      translation: 'التلاميذ الذين درجاتهم جيّدة ينالون جائزة.',
      answer: 'deren',
      distractors: ['dessen', 'denen'],
      topic: 'dessen-deren',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Die Frau, deren Tasche weg ist, weint.',
      distractors: [
        'Die Frau, deren die Tasche weg ist, weint.',
        'Die Frau, die Tasche weg ist, weint.',
      ],
      optionsAreGerman: true,
      topic: 'no-article',
    ),
    MultipleChoiceExercise(
      prompt: 'اربط الجملتين: [[Das ist Herr Adam. Seine Tochter ist Ärztin.]]',
      answer: 'Das ist Herr Adam, dessen Tochter Ärztin ist.',
      distractors: [
        'Das ist Herr Adam, deren Tochter Ärztin ist.',
        'Das ist Herr Adam, dessen Tochter ist Ärztin.',
      ],
      optionsAreGerman: true,
      topic: 'connect',
    ),
    WordOrderExercise(
      sentence: 'Die Familie, deren Haus brennt, steht auf der Straße.',
      translation: 'العائلة التي يحترق بيتها واقفة في الشارع.',
      topic: 'connect',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Das Hotel, ___ Zimmer so klein waren, war teuer.',
      translation: 'الفندق الذي كانت غرفه صغيرة جدّاً كان غالياً.',
      answer: 'dessen',
      distractors: ['deren', 'das'],
      topic: 'dessen-deren',
      explanation: '[[das Hotel]] محايد: [[dessen]].',
    ),
    FillBlankExercise(
      sentence: 'Meine Freundin, ___ Bruder in Wien lebt, fährt oft hin.',
      translation: 'صديقتي التي يعيش أخوها في فيينا تسافر إليها كثيراً.',
      answer: 'deren',
      distractors: ['dessen', 'der'],
      topic: 'dessen-deren',
      explanation: 'الصديقة مؤنّث: [[deren]]، مع أنّ [[Bruder]] مذكّر.',
    ),
    MultipleChoiceExercise(
      prompt: 'حسب ماذا نختار [[dessen]] أو [[deren]]؟',
      answer: 'nach dem Nomen vor dem Komma',
      distractors: ['nach dem Nomen danach', 'nach dem Verb'],
      optionsAreGerman: true,
      topic: 'dessen-deren',
      explanation: 'ننظر إلى صاحب الشيء قبل الفاصلة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Der Student, ___ Laptop kaputt ist, braucht Hilfe.]]',
      answer: 'dessen',
      topic: 'dessen-deren',
      explanation: 'مذكّر: [[dessen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[die Stadt, ___ Geschichte ich erzähle]]',
      answer: 'deren',
      distractors: ['dessen', 'der'],
      optionsAreGerman: true,
      topic: 'dessen-deren',
      explanation: '[[die Stadt]] مؤنّث: [[deren]].',
    ),
    FillBlankExercise(
      sentence: 'Eltern, ___ Kinder klein sind, schlafen wenig.',
      translation: 'الآباء الذين أطفالهم صغار ينامون قليلاً.',
      answer: 'deren',
      distractors: ['dessen', 'denen'],
      topic: 'dessen-deren',
      explanation: 'جمع: [[deren]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'der Autor, dessen neues Buch ich lese',
      distractors: [
        'der Autor, dessen das neue Buch ich lese',
        'der Autor, dessen neuen Buch ich lese',
      ],
      optionsAreGerman: true,
      topic: 'no-article',
      explanation: 'بلا أداة، والصفة تأخذ نهاية [[das]]: [[neues]].',
    ),
    FillBlankExercise(
      sentence: 'Der Maler, dessen ___ hier hängen, ist jung.',
      translation: 'الرسّام الذي تُعلَّق لوحاته هنا شابّ.',
      answer: 'Bilder',
      distractors: ['die Bilder', 'den Bildern'],
      topic: 'no-article',
      explanation: 'بعد [[dessen]] يأتي الاسم بلا أداة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا لا يجوز بعد [[deren]]؟',
      answer: 'أداة مثل [[die]]',
      distractors: ['صفة', 'اسم جمع'],
      topic: 'no-article',
      explanation: '[[deren Buch]]، لا [[deren das Buch]].',
    ),
    WordOrderExercise(
      sentence: 'Die Band, deren neue Lieder ich mag, spielt heute.',
      translation: 'الفرقة التي تعجبني أغانيها الجديدة تعزف اليوم.',
      topic: 'no-article',
      explanation: '[[deren]] ثمّ الصفة والاسم بلا أداة: [[neue Lieder]].',
    ),
    MultipleChoiceExercise(
      prompt: 'اربط: [[Die Frau ist nett. Ihr Mann arbeitet hier.]]',
      answer: 'Die Frau, deren Mann hier arbeitet, ist nett.',
      distractors: [
        'Die Frau, dessen Mann hier arbeitet, ist nett.',
        'Die Frau, deren Mann arbeitet hier, ist nett.',
      ],
      optionsAreGerman: true,
      topic: 'connect',
      explanation: '[[ihr]] تصير [[deren]]، والفعل في الآخر.',
    ),
    TypingExercise(
      prompt:
          'اربط: [[Der Junge weint. Sein Rad ist weg. → Der Junge, ___ Rad '
          'weg ist, weint.]]',
      answer: 'dessen',
      topic: 'connect',
      explanation: '[[sein]] تصير [[dessen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Das ist der Lehrer, dessen Sohn ich kenne.',
      answer: 'Ich kenne den Sohn des Lehrers.',
      distractors: [
        'Der Lehrer kennt meinen Sohn.',
        'Ich bin der Sohn des Lehrers.',
      ],
      optionsAreGerman: true,
      topic: 'connect',
      explanation: '[[dessen Sohn]] = [[der Sohn des Lehrers]].',
    ),
    FillBlankExercise(
      sentence: 'Das ist die Schauspielerin, deren Film ich gestern ___.',
      translation: 'هذه هي الممثّلة التي شاهدت فيلمها أمس.',
      answer: 'gesehen habe',
      distractors: ['habe gesehen', 'sehen habe'],
      topic: 'connect',
      explanation: 'الفعل المصرَّف آخر كلمة: [[gesehen habe]].',
    ),
    WordOrderExercise(
      sentence: 'Das ist der Arzt, dessen Praxis geschlossen ist.',
      translation: 'هذا هو الطبيب الذي عيادته مغلقة.',
      topic: 'connect',
      explanation: '[[dessen Praxis]] أوّلاً، و[[ist]] في الآخر.',
    ),
  ],
  words: b1RelativeGenitiveWords,
);
