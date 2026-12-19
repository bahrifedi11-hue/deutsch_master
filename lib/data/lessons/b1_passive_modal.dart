import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_passive_modal.dart';

const b1PassiveModal = Lesson(
  id: 'b1-13-passive-modal',
  levelCode: 'B1',
  title: 'القوانين واللوائح: Passiv مع الأفعال المساعدة',
  titleGerman: 'Passiv mit Modalverben',
  sections: [
    ExplanationSection(
      title: 'الشكل',
      body:
          'الفعل المساعد في المكان الثاني، وفي الآخر Partizip II + '
          '[[werden]]:\n'
          '[[werden]] هنا مصدر لا يتغيّر. الفعل المساعد وحده يتصرّف.',
      phrases: [
        Phrase('Der Müll muss getrennt werden.', 'يجب فرز القمامة.'),
        Phrase('Hier darf nicht geraucht werden.', 'لا يُسمح بالتدخين هنا.'),
        Phrase(
          'Das Formular kann online ausgefüllt werden.',
          'يمكن تعبئة الاستمارة عبر الإنترنت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الماضي',
      body: 'الفعل المساعد في Präteritum، والباقي لا يتغيّر:',
      phrases: [
        Phrase(
          'Das Formular musste bis Montag abgegeben werden.',
          'كان يجب تسليم الاستمارة حتى الاثنين.',
        ),
        Phrase(
          'Das Auto konnte nicht repariert werden.',
          'لم يكن إصلاح السيّارة ممكناً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'في الجملة الفرعية',
      body: 'الفعل المساعد في الآخر، بعد [[werden]]:',
      phrases: [
        Phrase(
          'Ich weiß, dass der Antrag unterschrieben werden muss.',
          'أعلم أنّ الطلب يجب أن يُوقَّع.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Schuhe müssen vor der Tür ausgezogen werden.',
      'يجب خلع الأحذية أمام الباب.',
    ),
    Phrase(
      'In der Bibliothek darf nicht telefoniert werden.',
      'لا يُسمح بالتحدّث في الهاتف في المكتبة.',
    ),
    Phrase(
      'Die Karten können auch am Automaten gekauft werden.',
      'يمكن شراء التذاكر من الآلة أيضاً.',
    ),
    Phrase('Die Prüfung musste wiederholt werden.', 'كان يجب إعادة الامتحان.'),
    Phrase(
      'Er sagt, dass die Miete bis zum Dritten bezahlt werden muss.',
      'يقول إنّ الإيجار يجب أن يُدفع حتى اليوم الثالث من الشهر.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Formular muss heute abgegeben ___.',
      translation: 'يجب تسليم الاستمارة اليوم.',
      answer: 'werden',
      distractors: ['wird', 'worden'],
      explanation: 'بعد الفعل المساعد يأتي المصدر [[werden]] في آخر الجملة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Hier darf nicht fotografiert werden.',
      distractors: [
        'Hier darf nicht werden fotografiert.',
        'Hier darf nicht fotografieren werden.',
      ],
      optionsAreGerman: true,
      explanation: 'في الآخر Partizip II ثمّ [[werden]].',
    ),
    FillBlankExercise(
      sentence: 'Die Hunde ___ an der Leine geführt werden.',
      translation: 'يجب أن تُقاد الكلاب بالمقود.',
      answer: 'müssen',
      distractors: ['muss', 'müsst'],
      explanation: '[[die Hunde]] جمع: [[müssen]].',
    ),
    WordOrderExercise(
      sentence: 'Der Antrag muss von beiden Eltern unterschrieben werden.',
      translation: 'يجب أن يوقّع الوالدان الطلب. (Passiv)',
      explanation:
          '[[muss]] في المكان الثاني، وفي الآخر [[unterschrieben werden]].',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى الماضي: [[Der Termin muss verschoben werden. → Der '
          'Termin ___ verschoben werden.]]',
      answer: 'musste',
      explanation: 'في الماضي نغيّر الفعل المساعد فقط: [[muss → musste]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Alte Batterien dürfen nicht in den Müll ___ werden.',
      translation: 'لا يُسمح برمي البطاريات القديمة في القمامة.',
      answer: 'geworfen',
      distractors: ['werfen', 'warf'],
      topic: 'present',
    ),
    FillBlankExercise(
      sentence: 'Gestern ___ das Dach nicht repariert werden, weil es regnete.',
      translation: 'أمس لم يكن إصلاح السقف ممكناً بسبب المطر.',
      answer: 'konnte',
      distractors: ['kann', 'können'],
      topic: 'past',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Ich glaube, dass das Fenster ___.]]',
      answer: 'geschlossen werden muss',
      distractors: ['muss geschlossen werden', 'geschlossen muss werden'],
      optionsAreGerman: true,
      topic: 'subordinate',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Das Wasser kann getrunken werden.',
      answer: 'Man kann das Wasser trinken.',
      distractors: [
        'Man muss das Wasser trinken.',
        'Man darf das Wasser nicht trinken.',
      ],
      optionsAreGerman: true,
      topic: 'present',
    ),
    WordOrderExercise(
      sentence: 'Die Rechnung muss sofort bezahlt werden.',
      translation: 'يجب دفع الفاتورة فوراً.',
      topic: 'present',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Tür darf nicht geöffnet ___.',
      translation: 'لا يجوز فتح الباب.',
      answer: 'werden',
      distractors: ['wird', 'worden'],
      topic: 'present',
      explanation: 'بعد [[darf]] يأتي المصدر [[werden]].',
    ),
    FillBlankExercise(
      sentence: 'Die Medikamente müssen kühl ___ werden.',
      translation: 'يجب حفظ الأدوية في مكان بارد.',
      answer: 'gelagert',
      distractors: ['lagern', 'lagert'],
      topic: 'present',
      explanation: 'قبل [[werden]] يأتي Partizip II: [[gelagert]].',
    ),
    TypingExercise(
      prompt:
          'حوّل إلى Passiv: [[Man muss das Auto waschen. → Das Auto muss '
          '___ werden.]]',
      answer: 'gewaschen',
      topic: 'present',
      explanation: 'Partizip II من [[waschen]] هو [[gewaschen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة تمنع شيئاً؟',
      answer: 'Hier darf nicht gegessen werden.',
      distractors: ['Hier kann gegessen werden.', 'Hier wird viel gegessen.'],
      optionsAreGerman: true,
      topic: 'present',
      explanation: '[[darf nicht]] تعني: ممنوع.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي [[werden]] في الجملة الرئيسية مع فعل مساعد؟',
      answer: 'في آخر الجملة',
      distractors: ['في المكان الثاني', 'في أوّل الجملة'],
      topic: 'present',
      explanation:
          '[[Der Müll muss getrennt werden.]]: الفعل المساعد ثانياً '
          'و[[werden]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Der Text soll bis morgen übersetzt werden.',
      translation: 'يُفترض أن يُترجم النصّ حتى الغد.',
      topic: 'present',
      explanation: '[[soll]] في المكان الثاني، وفي الآخر [[übersetzt werden]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder ___ früh abgeholt werden.',
      translation: 'كان يجب أخذ الأطفال باكراً.',
      answer: 'mussten',
      distractors: ['musste', 'müssen'],
      topic: 'past',
      explanation: 'جمع في الماضي: [[mussten]].',
    ),
    FillBlankExercise(
      sentence: 'Das Spiel ___ nicht beendet werden.',
      translation: 'لم يكن إنهاء المباراة ممكناً.',
      answer: 'konnte',
      distractors: ['konnten', 'können'],
      topic: 'past',
      explanation: '[[das Spiel]] مفرد، والماضي: [[konnte]].',
    ),
    TypingExercise(
      prompt: 'أكمل في الماضي: [[Früher ___ im Zug geraucht werden.]] (dürfen)',
      answer: 'durfte',
      topic: 'past',
      explanation: '[[dürfen]] في Präteritum: [[durfte]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة في الماضي؟',
      answer: 'Der Arzt musste gerufen werden.',
      distractors: ['Der Arzt muss gerufen werden.', 'Der Arzt wird gerufen.'],
      optionsAreGerman: true,
      topic: 'past',
      explanation: '[[musste]] في الماضي، والباقي لا يتغيّر.',
    ),
    FillBlankExercise(
      sentence: 'Sie sagt, dass die Blumen täglich gegossen werden ___.',
      translation: 'تقول إنّ الأزهار يجب أن تُسقى يومياً.',
      answer: 'müssen',
      distractors: ['muss', 'musst'],
      topic: 'subordinate',
      explanation: 'الفعل المصرَّف آخر كلمة، و[[die Blumen]] جمع: [[müssen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Weißt du, ob hier geparkt werden darf?',
      distractors: [
        'Weißt du, ob hier darf geparkt werden?',
        'Weißt du, ob hier geparkt darf werden?',
      ],
      optionsAreGerman: true,
      topic: 'subordinate',
      explanation:
          'في الجملة الفرعية: Partizip II + [[werden]] + الفعل المساعد.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich weiß, dass der Müll getrennt ___ muss.]]',
      answer: 'werden',
      topic: 'subordinate',
      explanation: 'الترتيب: [[getrennt werden muss]].',
    ),
    WordOrderExercise(
      sentence: 'Es ist klar, dass der Fehler korrigiert werden muss.',
      translation: 'من الواضح أنّ الخطأ يجب أن يُصحَّح.',
      topic: 'subordinate',
      explanation:
          'بعد [[dass]] تأتي الأفعال الثلاثة في الآخر، وآخرها [[muss]].',
    ),
    FillBlankExercise(
      sentence: 'Er fragt, wann die Wohnung besichtigt ___ kann.',
      translation: 'يسأل متى يمكن أن تُزار الشقّة.',
      answer: 'werden',
      distractors: ['wird', 'worden'],
      topic: 'subordinate',
      explanation:
          '[[besichtigt werden kann]]: المصدر [[werden]] قبل الفعل المساعد.',
    ),
  ],
  words: b1PassiveModalWords,
);
