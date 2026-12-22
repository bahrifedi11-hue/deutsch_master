import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_subjective_sollen_wollen.dart';

const b2SubjectiveSollenWollen = Lesson(
  id: 'b2-16-subjective-sollen-wollen',
  levelCode: 'B2',
  title: 'الادّعاء والإشاعة: sollen و wollen',
  titleGerman: 'Subjektive Modalverben',
  sections: [
    ExplanationSection(
      title: 'sollen: يُقال عنه',
      body:
          'ننقل معلومة سمعناها أو قرأناها، ولسنا متأكّدين منها. الكلام عن '
          'شخص آخر أو عن شيء:',
      phrases: [
        Phrase('Sie soll sehr reich sein.', 'يُقال إنّها غنيّة جداً.'),
        Phrase('Das Hotel soll gut sein.', 'يُقال إنّ الفندق جيّد.'),
      ],
    ),
    ExplanationSection(
      title: 'wollen: يدّعي عن نفسه',
      body: 'الشخص يقول شيئاً عن نفسه، ونحن لا نصدّقه تماماً:',
      phrases: [
        Phrase('Er will ein bekannter Arzt sein.', 'يدّعي أنّه طبيب مشهور.'),
      ],
    ),
    ExplanationSection(
      title: 'في الماضي',
      body:
          'الفعل المساعد يبقى في المضارع، وبعده Partizip II مع [[haben]] '
          'أو [[sein]]:',
      phrases: [
        Phrase('Er will nichts gesehen haben.', 'يدّعي أنّه لم ير شيئاً.'),
        Phrase(
          'Sie soll nach Kanada gezogen sein.',
          'يُقال إنّها انتقلت إلى كندا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'المعنى العادي أم الادّعاء؟',
      body:
          'السياق يحدّد المعنى. إذا جاء بعد الفعل المساعد Partizip II مع '
          '[[haben]] أو [[sein]] فالمعنى غالباً ادّعاء أو إشاعة:',
      phrases: [
        Phrase('Er will Deutsch lernen.', 'يريد أن يتعلّم الألمانية.'),
        Phrase(
          'Er will in einem Monat Deutsch gelernt haben.',
          'يدّعي أنّه تعلّم الألمانية في شهر.',
        ),
        Phrase(
          'Du sollst mehr schlafen, sagt der Arzt.',
          'يقول الطبيب إنّ عليك أن تنام أكثر.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Mann soll viele Leute betrogen haben.',
      'يُقال إنّ الرجل احتال على كثير من الناس.',
    ),
    Phrase(
      'Sie will die Unterschrift nicht gefälscht haben.',
      'تدّعي أنّها لم تزوّر التوقيع.',
    ),
    Phrase('Das Bild soll eine Fälschung sein.', 'يُقال إنّ اللوحة مزوّرة.'),
    Phrase('Er will gestern krank gewesen sein.', 'يدّعي أنّه كان مريضاً أمس.'),
    Phrase(
      'Die Betrüger sollen ins Ausland geflohen sein.',
      'يُقال إنّ المحتالين هربوا إلى الخارج.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence:
          'Man sagt, dass der neue Chef streng ist. → Der neue Chef ___ '
          'streng sein.',
      translation: 'يُقال إنّ المدير الجديد صارم.',
      answer: 'soll',
      distractors: ['will', 'darf'],
      explanation: 'الناس يقولون هذا عنه: [[soll]].',
    ),
    FillBlankExercise(
      sentence:
          'Er sagt, dass er nichts wusste. Ich glaube ihm nicht. → Er ___ '
          'nichts gewusst haben.',
      translation: 'يدّعي أنّه لم يكن يعرف شيئاً.',
      answer: 'will',
      distractors: ['soll', 'muss'],
      explanation: 'هو يقول ذلك عن نفسه: [[will]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie soll früher Sängerin gewesen sein.',
      answer: 'Man sagt, dass sie früher Sängerin war.',
      distractors: ['Sie möchte Sängerin werden.', 'Sie muss Sängerin werden.'],
      optionsAreGerman: true,
      explanation: '[[soll]] مع [[gewesen sein]]: إشاعة عن الماضي.',
    ),
    WordOrderExercise(
      sentence: 'Er will den Dieb gesehen haben.',
      translation: 'يدّعي أنّه رأى السارق.',
      explanation: '[[will]] في المكان الثاني، و[[gesehen haben]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Man sagt, dass er im Lotto gewonnen hat. → Er soll im '
          'Lotto gewonnen ___.]]',
      answer: 'haben',
      explanation: 'الماضي بعد [[soll]]: Partizip II مع [[haben]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence:
          'In der Zeitung steht, dass der Star krank ist. → Der Star ___ '
          'krank sein.',
      translation: 'يُقال إنّ النجم مريض.',
      answer: 'soll',
      distractors: ['will', 'kann'],
      topic: 'sollen',
    ),
    FillBlankExercise(
      sentence:
          'Sie behauptet, dass sie den Dieb kennt. → Sie ___ den Dieb '
          'kennen.',
      translation: 'تدّعي أنّها تعرف السارق.',
      answer: 'will',
      distractors: ['soll', 'darf'],
      topic: 'wollen',
    ),
    FillBlankExercise(
      sentence: 'Der Täter soll mit dem Zug geflohen ___.',
      translation: 'يُقال إنّ الجاني هرب بالقطار.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'past',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Er will das Geld gefunden haben.',
      answer: 'Er behauptet, dass er das Geld gefunden hat.',
      distractors: [
        'Er möchte das Geld finden.',
        'Man sagt, dass er Geld braucht.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Sie soll ihren Mann betrogen haben.',
      translation: 'يُقال إنّها خدعت زوجها.',
      topic: 'past',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence:
          'Ich habe gehört, das Restaurant ist teuer. → Das Restaurant ___ '
          'teuer sein.',
      translation: 'يُقال إنّ المطعم غالٍ.',
      answer: 'soll',
      distractors: ['will', 'mag'],
      topic: 'sollen',
      explanation: 'معلومة سمعناها عن شيء: [[soll]].',
    ),
    WordOrderExercise(
      sentence: 'Der Film soll sehr spannend sein.',
      translation: 'يُقال إنّ الفيلم مشوّق جداً.',
      topic: 'sollen',
      explanation: '[[soll]] ثانياً، و[[sein]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالفعل المساعد: [[Man sagt, dass die Firma pleite ist. → '
          'Die Firma ___ pleite sein.]]',
      answer: 'soll',
      topic: 'sollen',
      explanation: 'إشاعة عن الشركة: [[soll]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من يقول هذه المعلومة؟',
      german: 'Herr Kunz soll sehr krank sein.',
      answer: 'andere Leute',
      distractors: ['Herr Kunz selbst', 'der Chef von Herrn Kunz'],
      optionsAreGerman: true,
      topic: 'sollen',
      explanation: '[[soll]]: الناس يقولون ذلك عنه.',
    ),
    FillBlankExercise(
      sentence:
          'Er sagt, er sei Pilot, aber das stimmt wohl nicht. → Er ___ '
          'Pilot sein.',
      translation: 'يدّعي أنّه طيّار.',
      answer: 'will',
      distractors: ['soll', 'muss'],
      topic: 'wollen',
      explanation: 'الادّعاء عن نفسه: [[will]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من يقول هذه المعلومة؟',
      german: 'Frau Lenz will nichts gehört haben.',
      answer: 'Frau Lenz selbst',
      distractors: ['die Nachbarn', 'die Polizei'],
      optionsAreGerman: true,
      topic: 'wollen',
      explanation: '[[will]]: الشخص يدّعي ذلك عن نفسه.',
    ),
    WordOrderExercise(
      sentence: 'Er will ihre Stimme erkannt haben.',
      translation: 'يدّعي أنّه عرف صوتها.',
      topic: 'wollen',
      explanation: '[[will]] ثانياً، و[[erkannt haben]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بالفعل المساعد: [[Tim behauptet, dass er krank war. → Tim '
          '___ krank gewesen sein.]]',
      answer: 'will',
      topic: 'wollen',
      explanation: 'تيم يقول ذلك عن نفسه: [[will]].',
    ),
    FillBlankExercise(
      sentence: 'Die Betrügerin soll viel Geld gestohlen ___.',
      translation: 'يُقال إنّ المحتالة سرقت مالاً كثيراً.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'past',
      explanation: '[[stehlen]] مع [[haben]] في الماضي.',
    ),
    FillBlankExercise(
      sentence: 'Er will um zehn Uhr nach Hause gegangen ___.',
      translation: 'يدّعي أنّه ذهب إلى البيت في العاشرة.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'past',
      explanation: '[[gehen]] فعل حركة مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie soll in Rom gelebt haben.',
      distractors: [
        'Sie sollte in Rom gelebt hat.',
        'Sie soll in Rom haben gelebt.',
      ],
      optionsAreGerman: true,
      topic: 'past',
      explanation: 'الترتيب: Partizip II ثم [[haben]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Er soll sein Auto verkauft haben.',
      translation: 'يُقال إنّه باع سيارته.',
      topic: 'past',
      explanation: '[[verkauft haben]] معاً في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة تعبّر عن ادّعاء؟',
      answer: 'Er will früher Profi gewesen sein.',
      distractors: [
        'Er will nächstes Jahr Profi werden.',
        'Er will heute zum Training gehen.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[gewesen sein]] عن الماضي، فالمعنى ادّعاء لا إرادة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي طلب وليست إشاعة؟',
      answer: 'Du sollst den Müll hinausbringen.',
      distractors: [
        'Er soll sehr reich sein.',
        'Sie soll in Paris gewohnt haben.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: '[[Du sollst …]] هنا طلب من شخص آخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Die Brücke soll 200 Jahre alt sein.',
      answer: 'Man sagt, dass sie 200 Jahre alt ist.',
      distractors: [
        'Sie muss 200 Jahre halten.',
        'Sie wird in 200 Jahren gebaut.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
      explanation: 'معلومة منقولة عن شيء: يُقال إنّ.',
    ),
  ],
  words: b2SubjectiveSollenWollenWords,
);
