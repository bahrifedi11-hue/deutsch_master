import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_housing.dart';

const a1Housing = Lesson(
  id: 'a1-22-housing',
  levelCode: 'A1',
  title: 'السكن',
  titleGerman: 'Wohnen',
  sections: [
    ExplanationSection(
      title: 'es gibt: يوجد',
      body:
          'نصف البيت بـ[[es gibt]]، والاسم بعده في Akkusativ:\n'
          '[[In der Wohnung gibt es einen Balkon.]] (المذكّر: [[einen]])\n'
          '[[Es gibt eine Küche und ein Bad.]] (المؤنّث والمحايد بلا تغيير)\n'
          'وفي السؤال: [[Gibt es einen Aufzug?]]',
    ),
    ExplanationSection(
      title: 'الوصف بـ sein',
      body:
          'الصفة بعد [[sein]] بلا نهاية: [[Das Zimmer ist hell und ruhig.]] '
          '[[Die Küche ist klein, aber gemütlich.]]',
    ),
    ExplanationSection(
      title: 'أين؟ in + Dativ',
      body:
          'مع السؤال [[Wo?]] (أين؟) يأتي بعد [[in]] الـDativ: [[der]] '
          'و[[das]] تصيران [[dem]]، و[[die]] تصير [[der]]. ونقول [[in + dem = '
          'im]]:',
      phrases: [
        Phrase('im Wohnzimmer', 'في غرفة الجلوس'),
        Phrase('im Schlafzimmer', 'في غرفة النوم'),
        Phrase('in der Küche', 'في المطبخ'),
        Phrase('im Bad', 'في الحمّام'),
        Phrase('im ersten Stock', 'في الطابق الأوّل'),
        Phrase('im Keller', 'في القبو'),
      ],
    ),
    ExplanationSection(
      title: 'إعلان شقّة',
      body: 'الإعلانات قصيرة وفيها اختصارات:',
      phrases: [
        Phrase('3 Zi.', '3 غرف (Zimmer)'),
        Phrase('60 qm', '60 متراً مربّعاً'),
        Phrase('Kaltmiete 600 €', 'الإيجار دون المصاريف'),
        Phrase('+ 120 € Nebenkosten', 'والمصاريف الإضافية (ماء، تدفئة…)'),
        Phrase('EG', 'الطابق الأرضي (Erdgeschoss)'),
      ],
    ),
  ],
  examples: [
    Phrase('Unsere Wohnung hat drei Zimmer.', 'شقّتنا فيها ثلاث غرف.'),
    Phrase(
      'Es gibt einen Balkon, aber keinen Aufzug.',
      'توجد شرفة، لكن لا يوجد مصعد.',
    ),
    Phrase('Die Küche ist klein, aber hell.', 'المطبخ صغير لكنه مضيء.'),
    Phrase('Wie hoch ist die Miete?', 'كم الإيجار؟'),
    Phrase('Wir wohnen im zweiten Stock.', 'نسكن في الطابق الثاني.'),
    Phrase('Im Mai ziehen wir um.', 'في مايو ننتقل.'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'In der Wohnung gibt es ___ Balkon.',
      translation: 'في الشقّة شرفة.',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      explanation: '[[es gibt]] يأخذ Akkusativ، و[[der Balkon]] مذكّر: [[einen Balkon]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[3 Zi., 70 qm]] في الإعلان؟',
      answer: '3 غرف، 70 متراً مربّعاً',
      distractors: ['3 طوابق، 70 يورو', '3 أشخاص، 70 سنة'],
      explanation: '[[Zi.]] = [[Zimmer]]، و[[qm]] = متر مربّع.',
    ),
    FillBlankExercise(
      sentence: 'Das Sofa steht ___ Wohnzimmer.',
      translation: 'الأريكة في غرفة الجلوس.',
      answer: 'im',
      distractors: ['in der', 'am'],
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[das Wohnzimmer]] محايد: '
          '[[in + dem = im]]، إذن [[im Wohnzimmer]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Das Schlafzimmer ist ruhig.',
      distractors: [
        'Das Schlafzimmer ist ruhiges.',
        'Das Schlafzimmer ruhig ist.',
      ],
      optionsAreGerman: true,
      explanation: 'الصفة بعد [[ist]] بلا نهاية.',
    ),
    WordOrderExercise(
      sentence: 'Gibt es hier einen Keller?',
      translation: 'هل يوجد هنا قبو؟',
      explanation: 'السؤال: [[Gibt es …?]] و[[der Keller]] ← [[einen Keller]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Im Haus gibt es ___ Aufzug.',
      translation: 'في المبنى مصعد.',
      answer: 'einen',
      distractors: ['ein', 'einer'],
      topic: 'es-gibt',
    ),
    FillBlankExercise(
      sentence: 'Es gibt ___ Küche und zwei Bäder.',
      translation: 'يوجد مطبخ وحمّامان.',
      answer: 'eine',
      distractors: ['einen', 'ein'],
      topic: 'es-gibt',
    ),
    FillBlankExercise(
      sentence: 'Meine Mutter kocht ___ Küche.',
      translation: 'أمّي تطبخ في المطبخ.',
      answer: 'in der',
      distractors: ['im', 'am'],
      topic: 'rooms',
    ),
    MultipleChoiceExercise(
      prompt: 'في الإعلان: [[Kaltmiete 500 € + 100 € Nebenkosten]]. كم تدفع كلّ شهر؟',
      answer: '600 يورو',
      distractors: ['500 يورو', '100 يورو'],
      topic: 'ad',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[möbliert]] في الإعلان؟',
      answer: 'مفروش',
      distractors: ['مضيء', 'هادئ'],
      topic: 'ad',
    ),
  ],
  support: [
    // ── es gibt ──
    FillBlankExercise(
      sentence: 'Gibt es hier ___ Supermarkt?',
      translation: 'هل يوجد هنا سوبرماركت؟',
      answer: 'einen',
      distractors: ['ein', 'eine'],
      topic: 'es-gibt',
      explanation: '[[der Supermarkt]] مذكّر بعد [[es gibt]]: [[einen]].',
    ),
    FillBlankExercise(
      sentence: 'Im Haus gibt es ___ Aufzug. Wir nehmen die Treppe.',
      translation: 'لا يوجد مصعد في المبنى. نأخذ الدرج.',
      answer: 'keinen',
      distractors: ['kein', 'nicht'],
      topic: 'es-gibt',
      explanation: 'النفي مع المذكّر في Akkusativ: [[keinen Aufzug]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Es gibt ein Kinderzimmer.',
      distractors: [
        'Es gibt einen Kinderzimmer.',
        'Es gibt eine Kinderzimmer.',
      ],
      optionsAreGerman: true,
      topic: 'es-gibt',
      explanation: '[[das Kinderzimmer]] محايد: [[ein]] بلا تغيير.',
    ),
    WordOrderExercise(
      sentence: 'In der Wohnung gibt es zwei Bäder.',
      translation: 'في الشقّة حمّامان.',
      topic: 'es-gibt',
      explanation: 'بعد [[In der Wohnung]] الفعل [[gibt]] ثم [[es]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Es gibt ___ Balkon.]] (أداة النكرة)',
      answer: 'einen',
      topic: 'es-gibt',
      explanation:
          'بعد [[es gibt]] أو [[haben]] يأتي Akkusativ. المذكّر فقط يتغيّر: '
          '[[ein]] ← [[einen]]: [[einen Balkon]].',
    ),
    // ── أين؟ ──
    FillBlankExercise(
      sentence: 'Das Bett steht ___ Schlafzimmer.',
      translation: 'السرير في غرفة النوم.',
      answer: 'im',
      distractors: ['in der', 'am'],
      topic: 'rooms',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[das Schlafzimmer]] '
          'محايد: [[in + dem = im]]، إذن [[im Schlafzimmer]].',
    ),
    FillBlankExercise(
      sentence: 'Die Handtücher sind ___ Bad.',
      translation: 'المناشف في الحمّام.',
      answer: 'im',
      distractors: ['in der', 'auf'],
      topic: 'rooms',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[das Bad]] محايد: [[in + '
          'dem = im]]، إذن [[im Bad]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تقول «في الطابق الأوّل»؟',
      answer: 'im ersten Stock',
      distractors: ['in der erste Stock', 'am ersten Stock'],
      optionsAreGerman: true,
      topic: 'rooms',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[der Stock]] مذكّر: [[in '
          '+ dem = im]]، والصفة بعدها بـ[[-en]]: [[im ersten Stock]].',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder spielen im Kinderzimmer.',
      translation: 'الأطفال يلعبون في غرفة الأطفال.',
      topic: 'rooms',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[das Kinderzimmer]] '
          'محايد: [[in + dem = im]]، إذن [[im Kinderzimmer]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir essen ___ der Küche.]]',
      answer: 'in',
      topic: 'rooms',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[in]] + Dativ. [[die Küche]] مؤنّث، '
          'و[[die]] تصير [[der]]: [[in der Küche]].',
    ),
    // ── الإعلان ──
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Nebenkosten]]؟',
      answer: 'المصاريف الإضافية (ماء، تدفئة…)',
      distractors: ['الإيجار دون مصاريف', 'سعر الأثاث'],
      topic: 'ad',
      explanation: '[[die Nebenkosten]] تُضاف إلى الإيجار.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[EG]] في الإعلان؟',
      answer: 'الطابق الأرضي',
      distractors: ['مطبخ كبير', 'مع شرفة'],
      topic: 'ad',
      explanation: '[[EG]] = [[Erdgeschoss]] = الطابق الأرضي.',
    ),
    FillBlankExercise(
      sentence: 'Die Wohnung hat 80 ___.',
      translation: 'مساحة الشقّة 80 متراً مربّعاً.',
      answer: 'Quadratmeter',
      distractors: ['Zimmer', 'Euro'],
      topic: 'ad',
      explanation: '[[qm]] = [[Quadratmeter]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Kaltmiete]]؟',
      answer: 'الإيجار دون المصاريف الإضافية',
      distractors: ['إيجار شقّة باردة', 'الإيجار مع كلّ المصاريف'],
      topic: 'ad',
      explanation: '[[Kaltmiete]] الإيجار وحده، ثم تُضاف [[Nebenkosten]].',
    ),
    TypingExercise(
      prompt: 'ما الكلمة الكاملة للاختصار [[Zi.]]؟',
      answer: 'Zimmer',
      topic: 'ad',
      explanation: '[[Zi.]] = [[Zimmer]] (غرفة).',
    ),
  ],
  words: a1HousingWords,
);
