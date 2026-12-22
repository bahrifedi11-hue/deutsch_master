import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/c1_homonyms_false_friends.dart';

const c1HomonymsFalseFriends = Lesson(
  id: 'c1-22-homonyms-false-friends',
  levelCode: 'C1',
  title: 'أزواج تلتبس: effektiv أم effizient؟',
  titleGerman: 'Verwechslungspaare',
  sections: [
    ExplanationSection(
      title: 'كلمات متقاربة',
      body:
          '[[effektiv]]: يحقّق الهدف. [[effizient]]: يحقّقه بأقلّ جهد. '
          '[[sensibel]]: حسّاس (شخص، موضوع). [[sensitiv]]: يستجيب بدقّة '
          '(جهاز، بشرة):',
      phrases: [
        Phrase(
          'Das Mittel ist effektiv, aber teuer.',
          'الدواء فعّال لكنّه غالٍ.',
        ),
        Phrase(
          'Er arbeitet effizient und geht früh nach Hause.',
          'يعمل بكفاءة ويذهب إلى البيت باكراً.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'كلمة واحدة وأداتان',
      body:
          'الأداة تغيّر المعنى: [[der Band]] مجلّد · [[das Band]] شريط · '
          '[[die Band]] فرقة. و[[der Erbe]] وارث · [[das Erbe]] إرث:',
      phrases: [
        Phrase('Der Erbe verkaufte das ganze Erbe.', 'باع الوارث الإرث كلّه.'),
      ],
    ),
    ExplanationSection(
      title: 'جمعان بمعنيين',
      body:
          '[[die Bank]]: [[die Banken]] مصارف و[[die Bänke]] مقاعد. [[das '
          'Wort]]: [[die Wörter]] كلمات مفردة و[[die Worte]] كلام له معنى:',
      phrases: [
        Phrase(
          'Mit diesen Worten verließ er den Raum.',
          'بهذه الكلمات غادر الغرفة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أفعال متشابهة',
      body: '[[erben]] يرث · [[vererben]] يورث · [[enterben]] يحرم من الإرث:',
      phrases: [
        Phrase(
          'Sie vererbte ihm das Haus, und er erbte auch die Schulden.',
          'أورثته البيت، فورث الديون أيضاً.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase('Der Text hat 200 Wörter.', 'في النصّ 200 كلمة.'),
    Phrase(
      'Der dritte Band der Reihe ist vergriffen.',
      'المجلّد الثالث من السلسلة نفد.',
    ),
    Phrase('Im Park stehen neue Bänke.', 'في الحديقة مقاعد جديدة.'),
    Phrase('Das ist ein sensibles Thema.', 'هذا موضوع حسّاس.'),
    Phrase(
      'Der Großvater hinterließ einen kleinen Nachlass.',
      'ترك الجدّ تركة صغيرة.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Die neue Maschine braucht halb so viel Strom. Sie ist sehr ___.',
      translation: 'الآلة الجديدة تستهلك نصف الكهرباء. إنّها عالية الكفاءة.',
      answer: 'effizient',
      distractors: ['sensibel', 'sensitiv'],
      explanation: 'نفس النتيجة بجهد أقلّ: [[effizient]].',
    ),
    FillBlankExercise(
      sentence: '___ Band spielt heute im Klub.',
      translation: 'تعزف الفرقة اليوم في النادي.',
      answer: 'Die',
      distractors: ['Der', 'Das'],
      explanation: 'فرقة موسيقية: [[die Band]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الجمع الصحيح؟ (مصارف)',
      answer: 'die Banken',
      distractors: ['die Bänke', 'die Banks'],
      optionsAreGerman: true,
      explanation: '[[die Bank]] للمال: [[die Banken]].',
    ),
    WordOrderExercise(
      sentence: 'Er vererbte seiner Tochter das alte Haus.',
      translation: 'أورث ابنته البيت القديم.',
      explanation: '[[jemandem etwas vererben]]: Dativ ثم Akkusativ.',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[Mein Bruder ist ___ Erbe. Er bekommt alles.]]',
      answer: 'der',
      explanation: 'الوارث شخص مذكّر: [[der Erbe]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Schreiben Sie bitte 150 ___ über Ihre Stadt.',
      translation: 'اكتبوا من فضلكم 150 كلمة عن مدينتكم.',
      answer: 'Wörter',
      distractors: ['Worte', 'Worten'],
      topic: 'plural',
    ),
    FillBlankExercise(
      sentence: '___ Band um das Geschenk ist rot.',
      translation: 'الشريط حول الهديّة أحمر.',
      answer: 'Das',
      distractors: ['Der', 'Die'],
      topic: 'article',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تناسب شخصاً يتأثّر بسرعة؟',
      answer: 'sensibel',
      distractors: ['effektiv', 'effizient'],
      optionsAreGerman: true,
      topic: 'pairs',
    ),
    FillBlankExercise(
      sentence:
          'Der reiche Onkel wollte seinen Neffen ___, weil er ihn hasste.',
      translation:
          'أراد العمّ الغنيّ أن يحرم ابن أخيه من الإرث لأنّه كان يكرهه.',
      answer: 'enterben',
      distractors: ['erben', 'beerben lassen'],
      topic: 'verbs',
    ),
    WordOrderExercise(
      sentence: 'Die Kinder erben das Haus gemeinsam.',
      translation: 'يرث الأطفال البيت معاً.',
      topic: 'verbs',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Werbung war ___: Der Verkauf stieg sofort.',
      translation: 'كان الإعلان فعّالاً، فارتفعت المبيعات فوراً.',
      answer: 'effektiv',
      distractors: ['sensibel', 'schwül'],
      topic: 'pairs',
      explanation: 'تحقّق الهدف: [[effektiv]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[effektiv]] و[[effizient]]؟',
      answer: 'الأول يصل إلى الهدف، والثاني بجهد قليل',
      distractors: ['الأول للأشخاص، والثاني للحيوانات', 'لا فرق'],
      topic: 'pairs',
      explanation: '[[effizient]] = نتيجة جيّدة بوقت ومال أقلّ.',
    ),
    FillBlankExercise(
      sentence: 'Meine Haut ist ___. Ich vertrage keine Seife.',
      translation: 'بشرتي حسّاسة، لا أتحمّل الصابون.',
      answer: 'empfindlich',
      distractors: ['effizient', 'effektiv'],
      topic: 'pairs',
      explanation: 'للبشرة: [[empfindlich]] (أو [[sensitiv]] على العلب).',
    ),
    FillBlankExercise(
      sentence: 'Der erste ___ des Lexikons geht von A bis C.',
      translation: 'المجلّد الأول من الموسوعة من A إلى C.',
      answer: 'Band',
      distractors: ['Bande', 'Bänder'],
      topic: 'article',
      explanation: 'مجلّد: [[der Band]].',
    ),
    TypingExercise(
      prompt: 'أكمل بأداة: [[___ Erbe war klein: ein Sofa und 200 Euro.]]',
      answer: 'Das',
      topic: 'article',
      explanation: 'المال والأشياء: [[das Erbe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نقصد بـ[[der Erbe]]؟',
      answer: 'الشخص الذي يرث',
      distractors: ['المال الموروث', 'الوصيّة'],
      topic: 'article',
      explanation: '[[der Erbe]] شخص، و[[das Erbe]] ما يرثه.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Die Band gab ein Konzert.',
      distractors: ['Das Band gab ein Konzert.', 'Der Band gab ein Konzert.'],
      optionsAreGerman: true,
      topic: 'article',
      explanation: 'الفرقة: [[die Band]].',
    ),
    FillBlankExercise(
      sentence: 'Auf den ___ im Park sitzen alte Leute.',
      translation: 'يجلس كبار السنّ على مقاعد الحديقة.',
      answer: 'Bänken',
      distractors: ['Banken', 'Bank'],
      topic: 'plural',
      explanation: 'مقاعد: [[die Bänke]]، وفي Dativ [[den Bänken]].',
    ),
    FillBlankExercise(
      sentence: 'Mit wenigen ___ erklärte sie alles.',
      translation: 'شرحت كل شيء بكلام قليل.',
      answer: 'Worten',
      distractors: ['Wörtern', 'Wort'],
      topic: 'plural',
      explanation: 'كلام له معنى: [[die Worte]].',
    ),
    TypingExercise(
      prompt: 'أكمل بالجمع: [[In der Liste stehen zwanzig ___.]] (das Wort)',
      answer: 'Wörter',
      topic: 'plural',
      explanation: 'كلمات مفردة نعدّها: [[Wörter]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Viele Banken haben Filialen geschlossen.',
      distractors: [
        'Viele Bänke haben Filialen geschlossen.',
        'Viele Bank haben Filialen geschlossen.',
      ],
      optionsAreGerman: true,
      topic: 'plural',
      explanation: 'المصارف: [[die Banken]].',
    ),
    FillBlankExercise(
      sentence: 'Von seiner Tante ___ er 10 000 Euro. Jetzt ist er glücklich.',
      translation: 'ورث عن خالته 10000 يورو، وهو الآن سعيد.',
      answer: 'erbte',
      distractors: ['vererbte', 'enterbte'],
      topic: 'verbs',
      explanation: 'هو من يأخذ: [[erben]].',
    ),
    FillBlankExercise(
      sentence:
          'Sie ___ ihr Klavier der Musikschule. Nach ihrem Tod wurde es '
          'abgeholt.',
      translation: 'أورثت بيانوها لمدرسة الموسيقى.',
      answer: 'vererbte',
      distractors: ['erbte', 'enterbte'],
      topic: 'verbs',
      explanation: 'هي من تعطي: [[vererben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Der Vater hat ihn enterbt.',
      answer: 'لن يرث شيئاً من أبيه',
      distractors: ['ورث كل شيء', 'أبوه ورث منه'],
      topic: 'verbs',
      explanation: '[[enterben]] = يحرم من الإرث.',
    ),
    WordOrderExercise(
      sentence: 'Sie hinterließ ihren Kindern viele Schulden.',
      translation: 'تركت لأولادها ديوناً كثيرة.',
      topic: 'verbs',
      explanation: '[[hinterlassen]] غير منفصل: [[hinterließ]].',
    ),
  ],
  words: c1HomonymsFalseFriendsWords,
);
