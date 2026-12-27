import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_insofar_clauses.dart';

const c1InsofarClauses = Lesson(
  id: 'c1-01-insofar-clauses',
  levelCode: 'C1',
  title: 'إلى أيّ حدّ؟ insofern و inwieweit و soweit',
  titleGerman: 'Insofern, insoweit, inwiefern',
  sections: [
    ExplanationSection(
      title: 'insofern …, als …',
      body:
          'نحدّد بها الجهة التي تصحّ منها الفكرة. [[insofern]] (أو '
          '[[insoweit]]) في الجملة الرئيسية، و[[als]] تبدأ الجملة الفرعية '
          'والفعل في آخرها:',
      phrases: [
        Phrase(
          'Das ist insofern wichtig, als es alle betrifft.',
          'هذا مهمّ من حيث إنّه يخصّ الجميع.',
        ),
        Phrase(
          'Der Vergleich hilft insoweit, als er das Problem zeigt.',
          'تفيد المقارنة بقدر ما تُظهر المشكلة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'inwiefern و inwieweit',
      body:
          'في السؤال المباشر وغير المباشر. [[inwiefern]] = من أيّ ناحية، '
          'و[[inwieweit]] = إلى أيّ حدّ:',
      phrases: [
        Phrase(
          'Es ist unklar, inwieweit das stimmt.',
          'ليس واضحاً إلى أيّ حدّ يصحّ هذا.',
        ),
        Phrase(
          'Inwiefern hat sich die Lage verändert?',
          'من أيّ ناحية تغيّر الوضع؟',
        ),
      ],
    ),
    ExplanationSection(
      title: 'soweit: على قدر ما',
      body: 'أداة ربط تحدّ من كلامنا، والفعل في آخر جملتها:',
      phrases: [
        Phrase(
          'Soweit ich weiß, ist die Studie noch nicht erschienen.',
          'على حدّ علمي لم تصدر الدراسة بعد.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'insofern وحدها',
      body:
          'بلا [[als]] تعني «لذلك» أو «من هذه الناحية»، وتكون في أول '
          'الجملة أو وسطها:',
      phrases: [
        Phrase(
          'Er war dabei. Insofern kann er davon berichten.',
          'كان حاضراً، ولذلك يستطيع أن يروي ما حدث.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Kritik ist insofern berechtigt, als wichtige Daten fehlen.',
      'النقد محقّ من حيث إنّ بيانات مهمّة ناقصة.',
    ),
    Phrase(
      'Die Forscher prüfen, inwieweit die Ergebnisse übertragbar sind.',
      'يفحص الباحثون إلى أيّ حدّ يمكن تطبيق النتائج على حالات أخرى.',
    ),
    Phrase(
      'Soweit bekannt, wurde niemand verletzt.',
      'حسب المعلوم لم يُصب أحد.',
    ),
    Phrase(
      'Können Sie erklären, inwiefern sich beide Modelle unterscheiden?',
      'هل يمكنكم أن تشرحوا من أيّ ناحية يختلف النموذجان؟',
    ),
    Phrase(
      'Der Text ist kurz, insofern lohnt sich das Lesen auch abends.',
      'النصّ قصير، ولذلك يستحقّ القراءة حتى في المساء.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Einwand ist insofern falsch, ___ er alte Zahlen benutzt.',
      translation: 'الاعتراض خاطئ من حيث إنّه يستعمل أرقاماً قديمة.',
      answer: 'als',
      distractors: ['dass', 'ob'],
      explanation: 'بعد [[insofern]] تأتي الجملة الفرعية مع [[als]].',
    ),
    FillBlankExercise(
      sentence: 'Es wird diskutiert, ___ der Mensch frei ist.',
      translation: 'يُناقَش إلى أيّ حدّ يكون الإنسان حرّاً.',
      answer: 'inwieweit',
      distractors: ['insoweit', 'soweit'],
      explanation:
          'سؤال غير مباشر بعد [[diskutieren]]: نحتاج إلى أداة استفهام تبدأ '
          'بـ[[in-wie-]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Soweit ich mich erinnere, war sie dagegen.',
      distractors: [
        'Soweit ich erinnere mich, war sie dagegen.',
        'Soweit ich mich erinnere, sie war dagegen.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[soweit]] تبدأ جملة فرعية فعلها في الآخر، وبعدها يأتي الفعل '
          'الرئيسي مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Soweit ich weiß, wohnt er noch hier.',
      translation: 'على حدّ علمي ما زال يسكن هنا.',
      explanation: 'جملة [[soweit]] أولاً، ثم الفعل [[wohnt]] قبل الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Die These ist insofern neu, ___ niemand sie '
          'bisher geprüft hat.]]',
      answer: 'als',
      explanation:
          '[[insofern]] تعلن الحدّ، و[[als]] تُدخل الجملة التي تشرحه، والفعل '
          'في آخرها: [[insofern …, als …]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'Das Buch ist insofern nützlich, ___ es viele Beispiele enthält.',
      translation: 'الكتاب مفيد من حيث إنّه يحوي أمثلة كثيرة.',
      answer: 'als',
      distractors: ['ob', 'wie'],
      topic: 'als',
    ),
    FillBlankExercise(
      sentence: 'Mich interessiert, ___ Ihre Methode besser ist.',
      translation: 'يهمّني أن أعرف من أيّ ناحية طريقتكم أفضل.',
      answer: 'inwiefern',
      distractors: ['insofern', 'soweit'],
      topic: 'question',
    ),
    FillBlankExercise(
      sentence: '___ ich sehe, sind alle Fragen beantwortet.',
      translation: 'على ما أرى أُجيب عن كل الأسئلة.',
      answer: 'Soweit',
      distractors: ['Inwieweit', 'Insofern'],
      topic: 'soweit',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Es ist unklar, inwieweit er davon wusste.',
      answer: 'Man weiß nicht, wie viel er davon wusste.',
      distractors: [
        'Man weiß, dass er alles wusste.',
        'Man weiß nicht, wann er davon erfuhr.',
      ],
      optionsAreGerman: true,
      topic: 'question',
    ),
    WordOrderExercise(
      sentence: 'Soweit wir wissen, ist das Gebäude leer.',
      translation: 'على حدّ علمنا المبنى فارغ.',
      topic: 'soweit',
    ),
  ],
  support: [
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sein Rat war insofern gut, ___ er uns Zeit '
          'gespart hat.]]',
      answer: 'als',
      topic: 'als',
      explanation: '[[insofern]] في الجملة الرئيسية و[[als]] في الفرعية.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Fall ist insofern besonders, als es keine Zeugen gibt.',
      distractors: [
        'Der Fall ist insofern besonders, als gibt es keine Zeugen.',
        'Der Fall ist insofern besonders, wenn es keine Zeugen gibt.',
      ],
      optionsAreGerman: true,
      topic: 'als',
      explanation: 'جملة [[als]] فرعية: الفعل [[gibt]] في آخرها.',
    ),
    FillBlankExercise(
      sentence: 'Der Plan ist ___ riskant, als er viel Geld kostet.',
      translation: 'الخطّة فيها مخاطرة من حيث إنّها تكلّف مالاً كثيراً.',
      answer: 'insofern',
      distractors: ['inwiefern', 'soweit'],
      topic: 'als',
      explanation:
          'قبل [[…, als]] تأتي [[insofern]]، أما [[inwiefern]] فللسؤال.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Reform hilft nur insoweit, als sie Zeit spart.',
      answer: 'الإصلاح يفيد في توفير الوقت فقط',
      distractors: ['الإصلاح لا يفيد أبداً', 'الإصلاح يفيد في كل شيء'],
      topic: 'als',
      explanation: '[[insoweit …, als …]] ترسم حدود الفائدة.',
    ),
    FillBlankExercise(
      sentence: 'Niemand kann sagen, ___ das Klima die Ernte beeinflusst.',
      translation: 'لا أحد يستطيع أن يقول إلى أيّ حدّ يؤثّر المناخ في المحصول.',
      answer: 'inwieweit',
      distractors: ['insoweit', 'insofern'],
      topic: 'question',
      explanation: 'بعد [[sagen]] سؤال غير مباشر: [[inwieweit]].',
    ),
    FillBlankExercise(
      sentence: '___ unterscheiden sich die beiden Texte?',
      translation: 'من أيّ ناحية يختلف النصّان؟',
      answer: 'Inwiefern',
      distractors: ['Insofern', 'Soweit'],
      topic: 'question',
      explanation: 'سؤال مباشر: كلمة الاستفهام [[inwiefern]].',
    ),
    WordOrderExercise(
      sentence: 'Er fragt, inwiefern der Plan neu ist.',
      translation: 'يسأل من أيّ ناحية الخطّة جديدة.',
      topic: 'question',
      explanation: 'السؤال غير المباشر جملة فرعية: الفعل في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Erklären Sie, inwieweit das möglich ist.',
      distractors: [
        'Erklären Sie, inwieweit ist das möglich.',
        'Erklären Sie, insoweit das möglich ist.',
      ],
      optionsAreGerman: true,
      topic: 'question',
      explanation: 'الفعل في آخر السؤال غير المباشر، والأداة [[inwieweit]].',
    ),
    FillBlankExercise(
      sentence: '___ mir bekannt ist, beginnt der Kurs im Mai.',
      translation: 'على حدّ علمي يبدأ الدرس في مايو.',
      answer: 'Soweit',
      distractors: ['Inwiefern', 'Insofern'],
      topic: 'soweit',
      explanation: 'للحدّ من الكلام: [[soweit mir bekannt ist]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ ich das beurteilen kann, ist die Arbeit '
          'gut.]] (على قدر ما)',
      answer: 'Soweit',
      topic: 'soweit',
      explanation: '[[soweit]] تبدأ جملة فرعية: الفعل [[kann]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Soweit ich weiß, ist sie verreist.',
      answer: 'أظنّ أنّها مسافرة، ولست متأكّداً تماماً',
      distractors: ['أنا متأكّد أنّها مسافرة', 'لا أعرف شيئاً عنها'],
      topic: 'soweit',
      explanation: '[[soweit ich weiß]] تعني «على حدّ علمي».',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Soweit bekannt, gab es keinen Schaden.',
      distractors: [
        'Soweit bekannt, es gab keinen Schaden.',
        'Inwieweit bekannt, gab es keinen Schaden.',
      ],
      optionsAreGerman: true,
      topic: 'soweit',
      explanation: 'بعد [[soweit bekannt]] يأتي الفعل قبل الفاعل.',
    ),
    FillBlankExercise(
      sentence: 'Sie spricht Polnisch. ___ kann sie uns helfen.',
      translation: 'تتكلّم البولندية، ومن هذه الناحية تستطيع أن تساعدنا.',
      answer: 'Insofern',
      distractors: ['Inwiefern', 'Soweit'],
      topic: 'als',
      explanation:
          'بلا [[als]] تعني [[insofern]] «من هذه الناحية»، والفعل بعدها '
          'مباشرة.',
    ),
    WordOrderExercise(
      sentence: 'Insofern hat sie völlig recht.',
      translation: 'من هذه الناحية معها كل الحق.',
      topic: 'als',
      explanation: '[[insofern]] في المكان الأول، ثم الفعل.',
    ),
    FillBlankExercise(
      sentence: 'Es bleibt offen, ___ die Zahlen stimmen.',
      translation: 'يبقى السؤال مفتوحاً إلى أيّ حدّ تصحّ الأرقام.',
      answer: 'inwieweit',
      distractors: ['soweit', 'insofern'],
      topic: 'question',
      explanation: '[[es bleibt offen]] يتبعها سؤال غير مباشر.',
    ),
  ],
  words: c1InsofarClausesWords,
);
