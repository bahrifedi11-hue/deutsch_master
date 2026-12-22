import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_konjunktiv_one_present.dart';

const b2KonjunktivOnePresent = Lesson(
  id: 'b2-11-konjunktiv-one-present',
  levelCode: 'B2',
  title: 'نقل الكلام في الحاضر: Konjunktiv I',
  titleGerman: 'Indirekte Rede: Gegenwart',
  sections: [
    ExplanationSection(
      title: 'لماذا نستعمل Konjunktiv I؟',
      body:
          'في الأخبار والنصوص الرسمية ننقل كلام شخص آخر بلا حكم: لا نقول '
          'إنّه صحيح ولا إنّه خطأ. لذلك نستعمل Konjunktiv I.\n'
          'في الكلام اليومي يكفي غالباً المضارع العادي مع [[dass]].',
      phrases: [
        Phrase(
          'Der Minister sagt: „Ich habe keine Zeit.“',
          'يقول الوزير: «ليس عندي وقت».',
        ),
        Phrase(
          'Der Minister sagt, er habe keine Zeit.',
          'يقول الوزير إنّه ليس عنده وقت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الصيغة',
      body:
          'جذر الفعل مع [[-e]] للضمائر [[er / sie / es]]. لا يتغيّر حرف '
          'العلّة، ولا توجد [[-t]]:\n'
          '[[er kommt → er komme]] · [[sie fährt → sie fahre]] · [[er kann '
          '→ er könne]] · [[sie weiß → sie wisse]]',
      phrases: [
        Phrase(
          'Die Redakteurin sagt, sie schreibe gerade einen Artikel.',
          'تقول المحرّرة إنّها تكتب مقالاً الآن.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الفعل sein',
      body:
          'صيغته خاصّة، وهي الأكثر استعمالاً: [[er sei]] للمفرد، و[[sie '
          'seien]] للجمع.',
      phrases: [
        Phrase(
          'Der Sprecher sagt, die Lage sei ruhig.',
          'يقول المتحدّث إنّ الوضع هادئ.',
        ),
        Phrase('Er sagt, die Straßen seien frei.', 'يقول إنّ الشوارع خالية.'),
      ],
    ),
    ExplanationSection(
      title: 'بـdass أو بلا dass، والضمائر',
      body:
          'مع [[dass]] يأتي الفعل في الآخر، وبدونها يأتي في المكان '
          'الثاني.\n'
          'الضمائر تتغيّر حسب من ينقل الكلام: [[ich → er / sie]] و[[mein → '
          'sein / ihr]].',
      phrases: [
        Phrase('Sie sagt, dass ihr Mann krank sei.', 'تقول إنّ زوجها مريض.'),
        Phrase('Sie sagt, ihr Mann sei krank.', 'تقول إنّ زوجها مريض.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Zeitung schreibt, der Chef wolle die Firma verkaufen.',
      'تكتب الجريدة أنّ المدير يريد بيع الشركة.',
    ),
    Phrase(
      'Ein Experte meint, die Lage werde bald besser.',
      'يرى خبير أنّ الوضع سيتحسّن قريباً.',
    ),
    Phrase(
      'Der Bürgermeister erklärt, die Stadt habe genug Geld.',
      'يصرّح رئيس البلدية بأنّ المدينة عندها مال كافٍ.',
    ),
    Phrase(
      'Sie betont, dass sie nichts davon wisse.',
      'تؤكّد أنّها لا تعرف شيئاً عن ذلك.',
    ),
    Phrase(
      'Der Trainer sagt, seine Spieler seien müde.',
      'يقول المدرّب إنّ لاعبيه متعبون.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Der Sprecher sagt, die Regierung ___ einen neuen Plan.',
      translation: 'يقول المتحدّث إنّ الحكومة عندها خطّة جديدة.',
      answer: 'habe',
      distractors: ['haben', 'hast'],
      explanation:
          'مع [[die Regierung]] (مفرد) تكون صيغة Konjunktiv I هي [[habe]].',
    ),
    FillBlankExercise(
      sentence: 'Der Direktor sagt, die Zahlen ___ gut.',
      translation: 'يقول المدير إنّ الأرقام جيّدة.',
      answer: 'seien',
      distractors: ['sei', 'ist'],
      explanation: '[[die Zahlen]] جمع، وصيغة [[sein]] للجمع هي [[seien]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Tim sagt: „Ich kann nicht kommen.“',
      answer: 'Tim sagt, er könne nicht kommen.',
      distractors: [
        'Tim sagt, ich könne nicht kommen.',
        'Tim sagt, er könne kommen.',
      ],
      optionsAreGerman: true,
      explanation:
          'الضمير [[ich]] يصير [[er]]، و[[kann]] يصير [[könne]]، ويبقى '
          'النفي.',
    ),
    WordOrderExercise(
      sentence: 'Sie sagt, dass sie Hilfe brauche.',
      translation: 'تقول إنّها تحتاج إلى مساعدة.',
      explanation: 'مع [[dass]] يأتي الفعل [[brauche]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'اكتب صيغة Konjunktiv I: [[er kommt → er ___]]',
      answer: 'komme',
      explanation: 'جذر الفعل [[komm-]] مع [[-e]]: [[er komme]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Arzt sagt, der Patient ___ wieder gesund.',
      translation: 'يقول الطبيب إنّ المريض تعافى.',
      answer: 'sei',
      distractors: ['seien', 'sein'],
      topic: 'sein',
    ),
    FillBlankExercise(
      sentence: 'Die Ministerin sagt, sie ___ das Problem genau.',
      translation: 'تقول الوزيرة إنّها تعرف المشكلة بدقّة.',
      answer: 'kenne',
      distractors: ['kennst', 'gekannt'],
      topic: 'form',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Anna sagt: „Mein Chef hat Urlaub.“',
      answer: 'Anna sagt, ihr Chef habe Urlaub.',
      distractors: [
        'Anna sagt, mein Chef habe Urlaub.',
        'Anna sagt, ihr Chef habe keinen Urlaub.',
      ],
      optionsAreGerman: true,
      topic: 'pronoun',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, dass er nichts wisse.',
      translation: 'يقول إنّه لا يعرف شيئاً.',
      topic: 'order',
    ),
    MultipleChoiceExercise(
      prompt: 'لماذا تستعمل الجرائد Konjunktiv I؟',
      answer: 'لنقل الكلام بلا حكم',
      distractors: ['للتعبير عن أمنية', 'للتعبير عن أمر'],
      topic: 'use',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Der Zeuge sagt, das Auto ___ rot.',
      translation: 'يقول الشاهد إنّ السيارة حمراء.',
      answer: 'sei',
      distractors: ['seien', 'sein'],
      topic: 'sein',
      explanation: '[[das Auto]] مفرد: [[sei]].',
    ),
    FillBlankExercise(
      sentence: 'Die Lehrerin sagt, alle Kinder ___ da.',
      translation: 'تقول المعلّمة إنّ كل الأطفال حاضرون.',
      answer: 'seien',
      distractors: ['sei', 'seid'],
      topic: 'sein',
      explanation: '[[alle Kinder]] جمع: [[seien]].',
    ),
    TypingExercise(
      prompt: 'أكمل بـKonjunktiv I من [[sein]]: [[Er sagt, er ___ zufrieden.]]',
      answer: 'sei',
      topic: 'sein',
      explanation: 'مع [[er]] تكون الصيغة [[sei]].',
    ),
    FillBlankExercise(
      sentence: 'Der Nachbar sagt, sein Sohn ___ gut Tennis.',
      translation: 'يقول الجار إنّ ابنه يلعب التنس جيّداً.',
      answer: 'spiele',
      distractors: ['spielst', 'gespielt'],
      topic: 'form',
      explanation: 'الجذر [[spiel-]] مع [[-e]]: [[spiele]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما صيغة Konjunktiv I للفعل [[sie fährt]]؟',
      answer: 'sie fahre',
      distractors: ['sie führe', 'sie fuhr'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'الجذر [[fahr-]] بلا تغيير مع [[-e]]: [[fahre]].',
    ),
    TypingExercise(
      prompt: 'اكتب صيغة Konjunktiv I: [[er muss → er ___]]',
      answer: 'müsse',
      topic: 'form',
      explanation: 'الجذر من المصدر [[müssen]] مع [[-e]]: [[müsse]].',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, sie könne gut kochen.',
      translation: 'يقول إنّها تستطيع الطبخ جيّداً.',
      topic: 'form',
      explanation: '[[könne]] في المكان الثاني، والمصدر في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى كلام منقول:',
      german: 'Paul sagt: „Meine Frau ist Ärztin.“',
      answer: 'Paul sagt, seine Frau sei Ärztin.',
      distractors: [
        'Paul sagt, meine Frau sei Ärztin.',
        'Paul sagt, ihre Frau sei Ärztin.',
      ],
      optionsAreGerman: true,
      topic: 'pronoun',
      explanation: 'المتكلّم رجل: [[meine]] تصير [[seine]].',
    ),
    FillBlankExercise(
      sentence: 'Lena sagt: „Ich habe Hunger.“ → Lena sagt, ___ habe Hunger.',
      translation: 'تقول لينا: «أنا جائعة». ← تقول لينا إنّها جائعة.',
      answer: 'sie',
      distractors: ['ich', 'er'],
      topic: 'pronoun',
      explanation: '[[ich]] في كلام [[Lena]] تصير [[sie]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie sagt, dass sie müde sei.',
      distractors: [
        'Sie sagt, dass sie sei müde.',
        'Sie sagt, dass sei sie müde.',
      ],
      optionsAreGerman: true,
      topic: 'order',
      explanation: 'مع [[dass]] يأتي الفعل المصرَّف في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er sagt, sein Bruder sei Arzt.',
      translation: 'يقول إنّ أخاه طبيب.',
      topic: 'order',
      explanation:
          'بلا [[dass]] يأتي الفعل في المكان الثاني بعد [[sein Bruder]].',
    ),
    FillBlankExercise(
      sentence: 'Der Chef sagt, dass die Firma neue Leute ___.',
      translation: 'يقول المدير إنّ الشركة تبحث عن موظّفين جدد.',
      answer: 'suche',
      distractors: ['suchen', 'gesucht'],
      topic: 'order',
      explanation: 'الفعل في الآخر، والفاعل [[die Firma]]: [[suche]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نجد Konjunktiv I كثيراً؟',
      answer: 'في الأخبار والجرائد',
      distractors: ['في الحديث بين الأصدقاء', 'في قوائم التسوّق'],
      topic: 'use',
      explanation: 'هي صيغة رسمية لنقل الكلام.',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نعرف من هذه الجملة؟',
      german: 'Die Firma sagt, das Produkt sei sicher.',
      answer: 'الشركة تقول هذا، والكاتب لا يحكم',
      distractors: [
        'الكاتب متأكّد أنّ المنتج آمن',
        'الكاتب متأكّد أنّ المنتج خطير',
      ],
      topic: 'use',
      explanation: '[[sei]] تعني: هذا كلام الشركة، لا رأي الكاتب.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تنقل الكلام بأسلوب الأخبار؟',
      answer: 'Der Präsident sagt, er habe keine Angst.',
      distractors: [
        'Der Präsident sagt: „Ich habe keine Angst.“',
        'Der Präsident hat keine Angst.',
      ],
      optionsAreGerman: true,
      topic: 'use',
      explanation: 'الكلام المنقول مع [[er habe]] هو أسلوب الأخبار.',
    ),
  ],
  words: b2KonjunktivOnePresentWords,
);
