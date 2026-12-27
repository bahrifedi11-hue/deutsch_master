import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_imperative.dart';

const a1Imperative = Lesson(
  id: 'a1-23-imperative',
  levelCode: 'A1',
  title: 'في المدينة: الأمر',
  titleGerman: 'In der Stadt: Imperativ',
  sections: [
    ExplanationSection(
      title: 'الأمر مع Sie',
      body:
          'للاحترام: الفعل أولاً ثم [[Sie]]، كأنه سؤال لكن بعلامة تعجّب أو نقطة:\n'
          '[[Gehen Sie geradeaus!]] · [[Nehmen Sie den Bus!]]\n'
          'ونضيف [[bitte]] للتهذيب: [[Warten Sie bitte hier.]]',
    ),
    ExplanationSection(
      title: 'الأمر مع du',
      body:
          'نأخذ صيغة [[du]] في المضارع، ونحذف [[du]] و[[-st]]:\n'
          '[[du kommst → Komm!]] · [[du gehst → Geh!]] · [[du wartest → Warte!]]\n'
          'تغيّر [[e → i/ie]] يبقى: [[du nimmst → Nimm!]] · [[du siehst → Sieh!]]\n'
          'أما [[a → ä]] فلا يبقى: [[du läufst → Lauf!]] · [[du fährst → Fahr!]]',
    ),
    ExplanationSection(
      title: 'الأمر مع ihr',
      body:
          'مثل المضارع تماماً دون [[ihr]]: [[ihr kommt → Kommt!]] · '
          '[[ihr wartet → Wartet!]]',
    ),
    ExplanationSection(
      title: 'الفعل المنفصل و sein',
      body:
          'السابقة تذهب إلى الآخر: [[Biegen Sie links ab!]] · [[Steig hier aus!]]\n'
          '[[sein]] شاذّ: [[Sei leise!]] (du) · [[Seid pünktlich!]] (ihr) · '
          '[[Seien Sie vorsichtig!]] (Sie)',
    ),
    ExplanationSection(
      title: 'وصف الطريق',
      body: 'نصف الطريق بهذه الجمل:',
      phrases: [
        Phrase('Gehen Sie geradeaus.', 'امشِ مستقيماً.'),
        Phrase('Biegen Sie rechts ab.', 'انعطف يميناً.'),
        Phrase('Gehen Sie bis zur Ampel.', 'امشِ حتى الإشارة.'),
        Phrase('Die Post ist neben der Bank.', 'البريد بجانب البنك.'),
        Phrase('Das Museum ist gegenüber vom Park.', 'المتحف مقابل الحديقة.'),
        Phrase('Die Apotheke ist an der Ecke.', 'الصيدلية عند الزاوية.'),
      ],
    ),
  ],
  examples: [
    Phrase('Entschuldigung, wo ist das Rathaus?', 'عفواً، أين مبنى البلدية؟'),
    Phrase(
      'Gehen Sie hier geradeaus und dann links.',
      'امشِ مستقيماً ثمّ يساراً.',
    ),
    Phrase('Nimm die zweite Straße rechts!', 'خذ الشارع الثاني على اليمين!'),
    Phrase('Überqueren Sie die Brücke.', 'اعبر الجسر.'),
    Phrase('Kinder, wartet an der Ampel!', 'يا أطفال، انتظروا عند الإشارة!'),
    Phrase('Sei bitte pünktlich!', 'كن في الموعد من فضلك!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أيّ أمر صحيح مع [[Sie]]؟',
      answer: 'Gehen Sie geradeaus!',
      distractors: ['Sie gehen geradeaus!', 'Geht Sie geradeaus!'],
      optionsAreGerman: true,
      explanation: 'مع [[Sie]]: الفعل أولاً ثم [[Sie]].',
    ),
    FillBlankExercise(
      sentence: '___ die erste Straße links!',
      translation: 'خذ الشارع الأوّل على اليسار!',
      answer: 'Nimm',
      distractors: ['Nehm', 'Nimmst'],
      explanation: '[[du nimmst]] ← نحذف [[du]] و[[-st]]: [[Nimm!]] (التغيير [[e → i]] يبقى).',
    ),
    FillBlankExercise(
      sentence: 'Biegen Sie an der Kreuzung rechts ___!',
      translation: 'انعطف يميناً عند المفترق!',
      answer: 'ab',
      distractors: ['an', 'auf'],
      explanation: '[[abbiegen]] فعل منفصل: السابقة [[ab]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'تقول لصديقك: كن هادئاً!',
      answer: 'Sei leise!',
      distractors: ['Bist leise!', 'Sein leise!'],
      optionsAreGerman: true,
      explanation: '[[sein]] شاذّ في الأمر: [[Sei!]] مع [[du]].',
    ),
    WordOrderExercise(
      sentence: 'Die Bank ist neben der Post.',
      translation: 'البنك بجانب البريد.',
      explanation:
          'السؤال [[Wo?]] (أين؟) ← [[neben]] (بجانب) + Dativ. [[die Post]] '
          'مؤنّث، و[[die]] تصير [[der]]: [[neben der Post]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Warten ___ bitte hier!',
      translation: 'انتظر هنا من فضلك!',
      answer: 'Sie',
      distractors: ['du', 'ihr'],
      topic: 'sie',
    ),
    FillBlankExercise(
      sentence: '___ schnell, der Bus kommt!',
      translation: 'اركض بسرعة، الحافلة قادمة!',
      answer: 'Lauf',
      distractors: ['Läuf', 'Läufst'],
      topic: 'du',
    ),
    FillBlankExercise(
      sentence: '___ mal! Da ist die Moschee.',
      translation: 'انظر! هناك المسجد.',
      answer: 'Sieh',
      distractors: ['Seh', 'Siehst'],
      topic: 'du',
    ),
    MultipleChoiceExercise(
      prompt: 'تقول لمجموعة أطفال: تعالوا!',
      answer: 'Kommt!',
      distractors: ['Kommen!', 'Komm ihr!'],
      optionsAreGerman: true,
      topic: 'ihr-sep',
    ),
    WordOrderExercise(
      sentence: 'Steigen Sie am Rathaus aus!',
      translation: 'انزل عند مبنى البلدية!',
      topic: 'ihr-sep',
    ),
  ],
  support: [
    // ── Sie ──
    WordOrderExercise(
      sentence: 'Nehmen Sie bitte den Bus!',
      translation: 'خذ الحافلة من فضلك!',
      topic: 'sie',
      explanation: 'الفعل [[Nehmen]] أولاً ثم [[Sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ أمر صحيح؟',
      answer: 'Überqueren Sie die Straße!',
      distractors: ['Sie überqueren die Straße!', 'Überquerst Sie die Straße!'],
      optionsAreGerman: true,
      topic: 'sie',
      explanation: 'مع [[Sie]]: المصدر أولاً ثم [[Sie]].',
    ),
    FillBlankExercise(
      sentence: '___ Sie bitte vorsichtig!',
      translation: 'كن حذراً من فضلك!',
      answer: 'Seien',
      distractors: ['Sind', 'Sei'],
      topic: 'sie',
      explanation: '[[sein]] مع [[Sie]] في الأمر: [[Seien Sie …!]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ Sie geradeaus!]] (امشِ)',
      answer: 'Gehen',
      topic: 'sie',
      explanation:
          'الأمر مع [[Sie]]: المصدر أولاً ثم [[Sie]]: [[Gehen Sie '
          'geradeaus!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Gehen Sie die Straße entlang.',
      answer: 'امشِ على طول الشارع.',
      distractors: ['اعبر الشارع.', 'انعطف عند الشارع.'],
      topic: 'sie',
      explanation: '[[entlang]] = على طول.',
    ),
    // ── du ──
    FillBlankExercise(
      sentence: '___ bitte langsam!',
      translation: 'تكلّم ببطء من فضلك!',
      answer: 'Sprich',
      distractors: ['Sprech', 'Sprichst'],
      topic: 'du',
      explanation: '[[du sprichst]] ← [[Sprich!]] ([[e → i]] يبقى).',
    ),
    FillBlankExercise(
      sentence: '___ an der Ampel!',
      translation: 'انتظر عند الإشارة!',
      answer: 'Warte',
      distractors: ['Wartest', 'Wart'],
      topic: 'du',
      explanation: 'الجذع ينتهي بـ[[t]]، فنضيف [[e]]: [[Warte!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الأمر من [[fahren]] مع [[du]]؟',
      answer: 'Fahr!',
      distractors: ['Fähr!', 'Fährst!'],
      optionsAreGerman: true,
      topic: 'du',
      explanation: 'تغيّر [[a → ä]] لا يبقى في الأمر: [[Fahr!]]',
    ),
    TypingExercise(
      prompt: 'اكتب الأمر من [[kommen]] مع [[du]]',
      answer: 'Komm',
      topic: 'du',
      explanation:
          'الأمر مع [[du]]: نأخذ صيغة [[du]] ونحذف [[-st]] والضمير: [[du '
          'kommst]] ← [[Komm!]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ أمر صحيح؟',
      answer: 'Gib mir den Stadtplan!',
      distractors: ['Geb mir den Stadtplan!', 'Gibst mir den Stadtplan!'],
      optionsAreGerman: true,
      topic: 'du',
      explanation:
          'الأمر مع [[du]]: نأخذ صيغة [[du]] ونحذف [[-st]] والضمير: [[du '
          'gibst]] ← [[Gib!]].',
    ),
    // ── ihr والفعل المنفصل ──
    FillBlankExercise(
      sentence: 'Kinder, ___ leise!',
      translation: 'يا أطفال، كونوا هادئين!',
      answer: 'seid',
      distractors: ['sind', 'sei'],
      topic: 'ihr-sep',
      explanation: '[[sein]] مع [[ihr]]: [[Seid!]]',
    ),
    FillBlankExercise(
      sentence: 'Steig an der Haltestelle ___!',
      translation: 'انزل عند الموقف!',
      answer: 'aus',
      distractors: ['ab', 'an'],
      topic: 'ihr-sep',
      explanation: '[[aussteigen]]: السابقة [[aus]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ أمر صحيح مع [[ihr]]؟',
      answer: 'Wartet hier!',
      distractors: ['Warten hier!', 'Wartest hier!'],
      optionsAreGerman: true,
      topic: 'ihr-sep',
      explanation: 'مع [[ihr]]: مثل المضارع دون الضمير: [[Wartet!]]',
    ),
    WordOrderExercise(
      sentence: 'Biegen Sie an der Kirche links ab!',
      translation: 'انعطف يساراً عند الكنيسة!',
      topic: 'ihr-sep',
      explanation: '[[Biegen]] أولاً، و[[ab]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ruf mich morgen ___!]] (اتّصل بي)',
      answer: 'an',
      topic: 'ihr-sep',
      explanation:
          'في الأمر أيضاً ينفصل الفعل: الجذر أولاً، والسابقة في الآخر. '
          '[[anrufen]]: [[Ruf … an!]]',
    ),
  ],
  words: a1ImperativeWords,
);
