import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_relative_prepositions.dart';

const b1RelativePrepositions = Lesson(
  id: 'b1-28-relative-prepositions',
  levelCode: 'B1',
  title: 'أجهزة وتكنولوجيا: الموصول مع حرف جرّ',
  titleGerman: 'Relativsätze mit Präposition',
  sections: [
    ExplanationSection(
      title: 'الحرف أوّلاً',
      body:
          'إذا احتاج الفعل في الجملة الموصولة إلى حرف جرّ، يأتي الحرف في '
          'أوّلها، وبعده الضمير.\n'
          'في العربية يأتي الحرف في الآخر مع ضمير («أعمل به»)، وفي '
          'الألمانية يأتي في الأوّل.',
      phrases: [
        Phrase(
          'Ich arbeite mit dem Gerät. → das Gerät, mit dem ich arbeite',
          'الجهاز الذي أعمل به',
        ),
        Phrase(
          'Ich warte auf den Akku. → der Akku, auf den ich warte',
          'البطارية التي أنتظرها',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أيّ حالة؟',
      body:
          'الحرف يحدّد الحالة: [[mit, von, aus, bei, zu]] مع Dativ، '
          'و[[für, ohne, um]] مع Akkusativ.\n'
          'ومع [[in, an, auf, über]]: Dativ للمكان ([[Wo?]]) وAkkusativ '
          'للاتّجاه ([[Wohin?]]):',
      phrases: [
        Phrase('die Firma, bei der sie arbeitet', 'الشركة التي تعمل فيها'),
        Phrase(
          'das Programm, für das ich bezahlt habe',
          'البرنامج الذي دفعت ثمنه',
        ),
        Phrase('der Ordner, in dem die Fotos sind', 'المجلّد الذي فيه الصور'),
      ],
    ),
    ExplanationSection(
      title: 'مع الأفعال ذات الحروف',
      body:
          'نحتفظ بحرف الفعل وحالته (الدرسان 22 و23):\n'
          '[[das Problem, über das wir gesprochen haben]] (المشكلة التي '
          'تحدّثنا عنها)\n'
          '[[der Kurs, an dem ich teilnehme]] (الدورة التي أشارك فيها)',
    ),
  ],
  examples: [
    Phrase(
      'Das ist der Computer, mit dem ich jeden Tag arbeite.',
      'هذا هو الحاسوب الذي أعمل به كلّ يوم.',
    ),
    Phrase(
      'Die App, über die alle reden, ist kostenlos.',
      'التطبيق الذي يتحدّث عنه الجميع مجّاني.',
    ),
    Phrase(
      'Der Kollege, auf den wir warten, steht im Stau.',
      'الزميل الذي ننتظره عالق في الازدحام.',
    ),
    Phrase(
      'Die Tasche, in der mein Handy war, ist weg.',
      'الحقيبة التي كان فيها هاتفي اختفت.',
    ),
    Phrase(
      'Das sind die Freunde, mit denen ich online spiele.',
      'هؤلاء هم الأصدقاء الذين ألعب معهم على الإنترنت.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Das Handy, mit ___ ich fotografiere, ist alt.',
      translation: 'الهاتف الذي أصوّر به قديم.',
      answer: 'dem',
      distractors: ['das', 'der'],
      explanation: '[[mit]] + Dativ، و[[das Handy]] محايد: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Der Brief, ___ den ich warte, kommt morgen.',
      translation: 'الرسالة التي أنتظرها تصل غداً.',
      answer: 'auf',
      distractors: ['für', 'an'],
      explanation: 'الفعل [[warten auf]]، والحرف يأتي أوّل الجملة الموصولة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das ist die Firma, bei der ich arbeite.',
      distractors: [
        'Das ist die Firma, die ich bei arbeite.',
        'Das ist die Firma, der ich bei arbeite.',
      ],
      optionsAreGerman: true,
      explanation: 'الحرف [[bei]] يأتي قبل الضمير في أوّل الجملة الموصولة.',
    ),
    WordOrderExercise(
      sentence: 'Der Film, über den wir sprechen, ist neu.',
      translation: 'الفيلم الذي نتحدّث عنه جديد.',
      explanation:
          '[[über den]] بعد الفاصلة، والفعل [[sprechen]] قبل الفاصلة '
          'الثانية.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Die Frau, ___ der ich telefoniert habe, war nett.]] (مع)',
      answer: 'mit',
      explanation: '[[telefonieren mit]] + Dativ: [[mit der]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Die Kollegen, mit ___ ich esse, sind lustig.',
      translation: 'الزملاء الذين آكل معهم مرحون.',
      answer: 'denen',
      distractors: ['den', 'die'],
      topic: 'pronoun',
    ),
    FillBlankExercise(
      sentence: 'Das Thema, ___ das wir diskutieren, ist schwierig.',
      translation: 'الموضوع الذي نناقشه صعب.',
      answer: 'über',
      distractors: ['auf', 'an'],
      topic: 'preposition',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Der Stuhl, ___ ich sitze, ist kaputt.]]',
      answer: 'auf dem',
      distractors: ['auf den', 'auf der'],
      optionsAreGerman: true,
      topic: 'pronoun',
    ),
    MultipleChoiceExercise(
      prompt: 'اربط الجملتين: [[Das ist Lena. Ich habe mich in sie verliebt.]]',
      answer: 'Das ist Lena, in die ich mich verliebt habe.',
      distractors: [
        'Das ist Lena, die ich in mich verliebt habe.',
        'Das ist Lena, in der ich mich verliebt habe.',
      ],
      optionsAreGerman: true,
      topic: 'preposition',
    ),
    WordOrderExercise(
      sentence: 'Das Programm, mit dem er arbeitet, kostet nichts.',
      translation: 'البرنامج الذي يعمل به مجّاني.',
      topic: 'pronoun',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Freund, für ___ ich das Geschenk kaufe, wird dreißig.',
      translation: 'الصديق الذي أشتري له الهدية يبلغ الثلاثين.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'pronoun',
      explanation: '[[für]] + Akkusativ، مذكّر: [[den]].',
    ),
    FillBlankExercise(
      sentence: 'Die Stadt, in ___ ich wohne, ist klein.',
      translation: 'المدينة التي أسكن فيها صغيرة.',
      answer: 'der',
      distractors: ['die', 'dem'],
      topic: 'pronoun',
      explanation: 'مكان ([[Wo?]]) مع [[in]] + Dativ، مؤنّث: [[der]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Haus, in ___ wir wohnen, ist alt.]]',
      answer: 'dem',
      topic: 'pronoun',
      explanation: '[[das Haus]] محايد، و[[in]] للمكان مع Dativ: [[dem]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Zug, mit dem ich fahre, ist pünktlich.',
      distractors: [
        'Der Zug, mit den ich fahre, ist pünktlich.',
        'Der Zug, mit der ich fahre, ist pünktlich.',
      ],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: '[[mit]] + Dativ، و[[der Zug]] مذكّر: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Die Leute, von ___ ich dir erzählt habe, kommen heute.',
      translation: 'الناس الذين حدّثتك عنهم يأتون اليوم.',
      answer: 'denen',
      distractors: ['den', 'die'],
      topic: 'pronoun',
      explanation: '[[von]] + Dativ، جمع: [[denen]].',
    ),
    WordOrderExercise(
      sentence: 'Die Schule, in die sie geht, ist groß.',
      translation: 'المدرسة التي تذهب إليها كبيرة.',
      topic: 'pronoun',
      explanation: 'اتّجاه ([[Wohin?]]): [[in]] + Akkusativ: [[in die]].',
    ),
    FillBlankExercise(
      sentence: 'Der Schrank, in ___ die Bücher stehen, ist aus Holz.',
      translation: 'الخزانة التي فيها الكتب من الخشب.',
      answer: 'dem',
      distractors: ['den', 'das'],
      topic: 'pronoun',
      explanation: 'مكان: [[in]] + Dativ، مذكّر: [[dem]].',
    ),
    FillBlankExercise(
      sentence: 'Der Kurs, ___ dem ich teilnehme, beginnt um acht.',
      translation: 'الدورة التي أشارك فيها تبدأ في الثامنة.',
      answer: 'an',
      distractors: ['in', 'von'],
      topic: 'preposition',
      explanation: '[[teilnehmen an]] + Dativ: [[an dem]].',
    ),
    FillBlankExercise(
      sentence: 'Die Reise, ___ die ich mich freue, beginnt morgen.',
      translation: 'الرحلة التي أتطلّع إليها تبدأ غداً.',
      answer: 'auf',
      distractors: ['an', 'für'],
      topic: 'preposition',
      explanation: '[[sich freuen auf]] + Akkusativ: [[auf die]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين يأتي حرف الجرّ؟',
      answer: 'vor dem Relativpronomen',
      distractors: ['am Ende des Satzes', 'nach dem Verb'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation:
          '[[das Gerät, mit dem ich arbeite]]: الحرف أوّلاً، ثمّ الضمير.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Das Kind, ___ das sie sich kümmert, ist krank.]]',
      answer: 'um',
      topic: 'preposition',
      explanation: '[[sich kümmern um]] + Akkusativ: [[um das]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'اربط الجملتين: [[Das ist der Stift. Ich schreibe mit dem '
          'Stift.]]',
      answer: 'Das ist der Stift, mit dem ich schreibe.',
      distractors: [
        'Das ist der Stift, dem ich mit schreibe.',
        'Das ist der Stift, mit den ich schreibe.',
      ],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: 'الحرف [[mit]] في أوّل الجملة الموصولة، والضمير في Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Der Hund, ___ dem sie Angst hat, ist klein.',
      translation: 'الكلب الذي تخاف منه صغير.',
      answer: 'vor',
      distractors: ['von', 'an'],
      topic: 'preposition',
      explanation: '[[Angst haben vor]] + Dativ: [[vor dem]].',
    ),
    WordOrderExercise(
      sentence: 'Die Antwort, auf die ich warte, ist wichtig.',
      translation: 'الجواب الذي أنتظره مهمّ.',
      topic: 'preposition',
      explanation:
          '[[auf die]] بعد الفاصلة مباشرة، والفعل [[warte]] في آخر الجملة '
          'الموصولة.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجملة الأصلية؟',
      german: 'der Freund, an den ich denke',
      answer: 'Ich denke an den Freund.',
      distractors: ['Der Freund denkt an mich.', 'Ich denke mit dem Freund.'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: 'الفعل [[denken an]]، والشخص الذي أفكّر فيه هو الصديق.',
    ),
  ],
  words: b1RelativePrepositionsWords,
);
