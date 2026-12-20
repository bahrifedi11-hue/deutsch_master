import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_receive_passive.dart';

const b2ReceivePassive = Lesson(
  id: 'b2-10-receive-passive',
  levelCode: 'B2',
  title: 'الصيغة bekommen + Partizip II',
  titleGerman: 'bekommen-Passiv',
  sections: [
    ExplanationSection(
      title: 'الفكرة',
      body:
          'في هذه الصيغة نركّز على الشخص الذي يستلم شيئاً، لا على من يعطي. '
          '[[bekommen]] في المكان الثاني، وPartizip II في الآخر.\n'
          'في الكلام غير الرسمي نقول أيضاً [[kriegen]]:',
      phrases: [
        Phrase('Er bekommt das Paket geschickt.', 'يُرسَل إليه الطرد.'),
        Phrase('Ich kriege das Essen gebracht.', 'يُحضَر إليّ الطعام.'),
      ],
    ),
    ExplanationSection(
      title: 'كيف نحوّل الجملة؟',
      body:
          'الشخص في Dativ يصير فاعلاً، ويبقى Akkusativ كما هو.\n'
          'قارن مع Passiv العادي، حيث يبقى الشخص في Dativ:',
      phrases: [
        Phrase(
          'Man schenkt ihm ein Buch. → Er bekommt ein Buch geschenkt.',
          'يُهدى إليه كتاب.',
        ),
        Phrase('Ihm wird ein Buch geschenkt.', 'يُهدى إليه كتاب.'),
      ],
    ),
    ExplanationSection(
      title: 'الأزمنة',
      body: 'نغيّر [[bekommen]] فقط، ويبقى Partizip II:',
      phrases: [
        Phrase('Sie bekam den Schlüssel gebracht.', 'أُحضر إليها المفتاح.'),
        Phrase(
          'Sie hat den Schlüssel gebracht bekommen.',
          'أُحضر إليها المفتاح.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'أين نستعملها؟',
      body:
          'في الكلام اليومي كثيراً، مع أفعال مثل [[schicken]] '
          'و[[schenken]] و[[bringen]] و[[erklären]] و[[zeigen]]. في النص '
          'الرسمي نفضّل Passiv العادي.',
    ),
  ],
  examples: [
    Phrase(
      'Wir bekommen die Möbel nach Hause geliefert.',
      'يُوصَل إلينا الأثاث إلى البيت.',
    ),
    Phrase(
      'Die Kundin bekam das Geld zurückgezahlt.',
      'أُعيد المال إلى الزبونة.',
    ),
    Phrase('Hast du das Buch geschenkt bekommen?', 'هل أُهدي إليك الكتاب؟'),
    Phrase('Ich habe alles genau erklärt bekommen.', 'شُرح لي كل شيء بدقة.'),
    Phrase(
      'Mein Opa kriegt jeden Tag die Zeitung gebracht.',
      'تُحضَر الجريدة إلى جدّي كل يوم.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Sie bekommt jede Woche Blumen ___.',
      translation: 'تُرسَل إليها الأزهار كل أسبوع.',
      answer: 'geschickt',
      distractors: ['schicken', 'schickt'],
      explanation: '[[bekommen]] + Partizip II في الآخر: [[geschickt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى الصيغة مع [[bekommen]].',
      german: 'Man bringt dem Nachbarn das Essen.',
      answer: 'Der Nachbar bekommt das Essen gebracht.',
      distractors: [
        'Dem Nachbarn bekommt das Essen gebracht.',
        'Das Essen bekommt dem Nachbarn gebracht.',
      ],
      optionsAreGerman: true,
      explanation: 'Dativ [[dem Nachbarn]] يصير فاعلاً: [[der Nachbar]].',
    ),
    FillBlankExercise(
      sentence: '___ bekommt ein Fahrrad geschenkt.',
      translation: 'تُهدى إليه دراجة.',
      answer: 'Er',
      distractors: ['Ihm', 'Ihn'],
      explanation: 'الشخص الذي يستلم هو الفاعل: [[er]].',
    ),
    WordOrderExercise(
      sentence: 'Wir bekommen das Essen gebracht.',
      translation: 'يُحضَر إلينا الطعام.',
      explanation: '[[bekommen]] في المكان الثاني، وPartizip II في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بصيغة من [[bekommen]]: [[Ich habe die Regeln erklärt '
          '___.]] (Perfekt)',
      answer: 'bekommen',
      explanation: 'في Perfekt يأتي [[bekommen]] في آخر الجملة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Mein Bruder bekommt das Auto ___.',
      translation: 'تُصلَّح السيارة لأخي.',
      answer: 'repariert',
      distractors: ['reparieren', 'reparierte'],
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: '___ bekommt den Weg gezeigt.',
      translation: 'يُدَلّ على الطريق.',
      answer: 'Er',
      distractors: ['Ihm', 'Ihn'],
      topic: 'subject',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى الصيغة مع [[bekommen]].',
      german: 'Man schickt ihr die Karten.',
      answer: 'Sie bekommt die Karten geschickt.',
      distractors: [
        'Ihr wird die Karten geschickt bekommen.',
        'Sie bekommt die Karten schicken.',
      ],
      optionsAreGerman: true,
      topic: 'convert',
    ),
    FillBlankExercise(
      sentence: 'Gestern ___ ich ein Paket gebracht.',
      translation: 'أمس أُحضر إليّ طرد.',
      answer: 'bekam',
      distractors: ['bekomme', 'bekommen'],
      topic: 'tense',
    ),
    WordOrderExercise(
      sentence: 'Sie bekommt die Blumen geliefert.',
      translation: 'تُوصَل إليها الأزهار.',
      topic: 'form',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Kinder ___ ein Buch vorgelesen.',
      translation: 'يُقرأ للأطفال كتاب.',
      answer: 'bekommen',
      distractors: ['bekommt', 'werden'],
      topic: 'form',
      explanation: 'الفاعل جمع، وهو من يستلم: [[bekommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich bekomme das erklärt.',
      distractors: ['Ich bekomme das erklären.', 'Ich bekomme das zu erklärt.'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'Partizip II في الآخر: [[erklärt]].',
    ),
    WordOrderExercise(
      sentence: 'Er bekommt die Haare geschnitten.',
      translation: 'يُقَصّ له شعره.',
      topic: 'form',
      explanation: 'Partizip II [[geschnitten]] في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بـPartizip II من [[schenken]]: [[Sie bekommt einen Ring '
          '___.]]',
      answer: 'geschenkt',
      topic: 'form',
      explanation: '[[schenken]] فعل منتظم: [[geschenkt]].',
    ),
    FillBlankExercise(
      sentence: '___ bekommen die Briefe geschickt.',
      translation: 'تُرسَل إلينا الرسائل.',
      answer: 'Wir',
      distractors: ['Uns', 'Unser'],
      topic: 'subject',
      explanation: 'من يستلم هو الفاعل في Nominativ: [[wir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'من الذي يستلم؟',
      german: 'Der Nachbar bekommt ein Paket gebracht.',
      answer: 'der Nachbar',
      distractors: ['das Paket', 'der Briefträger'],
      optionsAreGerman: true,
      topic: 'subject',
      explanation: 'الفاعل في هذه الصيغة هو من يستلم.',
    ),
    FillBlankExercise(
      sentence: '___ Kunde bekommt das Geld zurückgezahlt.',
      translation: 'يُعاد المال إلى الزبون.',
      answer: 'Der',
      distractors: ['Dem', 'Den'],
      topic: 'subject',
      explanation: '[[der Kunde]] هو الفاعل في Nominativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Ihm wird ein Zimmer gezeigt.',
      answer: 'Er bekommt ein Zimmer gezeigt.',
      distractors: ['Er zeigt ein Zimmer.', 'Er hat ein Zimmer gezeigt.'],
      optionsAreGerman: true,
      topic: 'convert',
      explanation: '[[ihm]] يصير [[er]]، ومن يرى الغرفة يبقى نفسه.',
    ),
    TypingExercise(
      prompt:
          'أكمل بصيغة من [[bekommen]]: [[Man liefert uns die Möbel. → Wir '
          '___ die Möbel geliefert.]]',
      answer: 'bekommen',
      topic: 'convert',
      explanation: 'الفاعل [[wir]]، والزمن مضارع: [[bekommen]].',
    ),
    WordOrderExercise(
      sentence: 'Ihm wird ein Buch geschenkt.',
      translation: 'يُهدى إليه كتاب.',
      topic: 'convert',
      explanation: 'هذا Passiv العادي: الشخص يبقى في Dativ [[ihm]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى الصيغة مع [[bekommen]].',
      german: 'Man erklärt mir die Regel.',
      answer: 'Ich bekomme die Regel erklärt.',
      distractors: [
        'Mir bekomme die Regel erklärt.',
        'Ich bekomme der Regel erklärt.',
      ],
      optionsAreGerman: true,
      topic: 'convert',
      explanation: '[[mir]] يصير [[ich]]، وAkkusativ [[die Regel]] يبقى.',
    ),
    FillBlankExercise(
      sentence: 'Er hat das Geld zurückgezahlt ___.',
      translation: 'أُعيد إليه المال.',
      answer: 'bekommen',
      distractors: ['bekam', 'bekommt'],
      topic: 'tense',
      explanation: 'Perfekt: [[hat]] … Partizip II ثم [[bekommen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة في الماضي؟',
      answer: 'Sie bekam ein Bild geschenkt.',
      distractors: [
        'Sie bekommt ein Bild geschenkt.',
        'Sie wird ein Bild geschenkt bekommen.',
      ],
      optionsAreGerman: true,
      topic: 'tense',
      explanation: '[[bekam]] هو Präteritum من [[bekommen]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بصيغة من [[bekommen]]: [[Letztes Jahr ___ wir den Umzug '
          'bezahlt.]] (Präteritum)',
      answer: 'bekamen',
      topic: 'tense',
      explanation: 'Präteritum من [[bekommen]] مع [[wir]]: [[bekamen]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe alles gezeigt bekommen.',
      translation: 'أُريتُ كل شيء.',
      topic: 'tense',
      explanation: 'في الآخر: Partizip II ثم [[bekommen]].',
    ),
  ],
  words: b2ReceivePassiveWords,
);
