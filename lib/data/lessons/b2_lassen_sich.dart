import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_lassen_sich.dart';

const b2LassenSich = Lesson(
  id: 'b2-08-lassen-sich',
  levelCode: 'B2',
  title: 'بديل Passiv: الصيغة sich lassen واللاحقة -bar',
  titleGerman: 'lassen sich und -bar',
  sections: [
    ExplanationSection(
      title: 'الصيغة sich lassen + مصدر',
      body:
          'معناها «يمكن أن يُفعل». الفاعل هو الشيء، والمصدر في الآخر بلا '
          '[[zu]].\n'
          'في الماضي: [[ließ sich]] للمفرد و[[ließen sich]] للجمع.',
      phrases: [
        Phrase('Das Fenster lässt sich öffnen.', 'يمكن فتح النافذة.'),
        Phrase(
          'Die Geräte lassen sich leicht verbinden.',
          'يمكن ربط الأجهزة بسهولة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'اللاحقة -bar',
      body: 'جذر الفعل مع [[-bar]] يعطي صفة بمعنى «قابل لـ»:',
      phrases: [
        Phrase('Der Fehler ist vermeidbar.', 'الخطأ يمكن تجنّبه.'),
        Phrase('Die Batterie ist austauschbar.', 'البطارية قابلة للتبديل.'),
      ],
    ),
    ExplanationSection(
      title: 'أربع صيغ لمعنى واحد',
      body: 'كلها تعني أن المشكلة يمكن حلّها:',
      phrases: [
        Phrase('Das Problem kann gelöst werden.', 'يمكن حل المشكلة.'),
        Phrase('Das Problem ist zu lösen.', 'يمكن حل المشكلة.'),
        Phrase('Das Problem lässt sich lösen.', 'يمكن حل المشكلة.'),
        Phrase('Das Problem ist lösbar.', 'المشكلة قابلة للحل.'),
      ],
    ),
    ExplanationSection(
      title: 'انتبه: معنى آخر للفعل lassen',
      body: 'إذا كان الفاعل شخصاً يطلب من غيره عملاً، فالمعنى مختلف:',
      phrases: [
        Phrase('Ich lasse mein Handy reparieren.', 'أعطي هاتفي لمن يصلّحه.'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Die Heizung lässt sich mit dem Handy steuern.',
      'يمكن التحكّم في التدفئة بالهاتف.',
    ),
    Phrase(
      'Das alte Programm ließ sich nicht mehr öffnen.',
      'لم يعد فتح البرنامج القديم ممكناً.',
    ),
    Phrase('Dieses Wasser ist nicht trinkbar.', 'هذا الماء غير صالح للشرب.'),
    Phrase(
      'Solche Fehler lassen sich kaum vermeiden.',
      'لا يكاد المرء يستطيع تجنّب مثل هذه الأخطاء.',
    ),
    Phrase(
      'Das Passwort ist jederzeit änderbar.',
      'كلمة السر قابلة للتغيير في أي وقت.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Die Tür ___ sich nicht schließen.',
      translation: 'لا يمكن إغلاق الباب.',
      answer: 'lässt',
      distractors: ['ist', 'wird'],
      explanation: 'الصيغة [[sich lassen]] + مصدر: [[lässt sich … schließen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Das Gerät kann repariert werden.',
      answer: 'Das Gerät lässt sich reparieren.',
      distractors: [
        'Das Gerät lässt reparieren.',
        'Das Gerät muss repariert werden.',
      ],
      optionsAreGerman: true,
      explanation:
          '[[lässt sich]] = يمكن. بلا [[sich]] الجملة خاطئة، و[[muss]] '
          'معناها «يجب».',
    ),
    FillBlankExercise(
      sentence: 'Dieser Pilz ist giftig, er ist nicht ___.',
      translation: 'هذا الفطر سامّ، فهو غير صالح للأكل.',
      answer: 'essbar',
      distractors: ['gegessen', 'zu essbar'],
      explanation: 'الجذر [[ess-]] مع [[-bar]] = قابل للأكل.',
    ),
    WordOrderExercise(
      sentence: 'Das Licht lässt sich automatisch steuern.',
      translation: 'يمكن التحكّم في الضوء آلياً.',
      explanation: '[[lässt sich]] ثم المصدر [[steuern]] في الآخر بلا [[zu]].',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة من [[bezahlen]] مع [[-bar]]: [[Die Miete ist hoch, '
          'aber noch ___.]]',
      answer: 'bezahlbar',
      explanation: 'الجذر [[bezahl-]] مع [[-bar]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Das Problem lässt ___ schnell lösen.',
      translation: 'يمكن حل المشكلة بسرعة.',
      answer: 'sich',
      distractors: ['zu', 'es'],
      topic: 'lassen',
    ),
    MultipleChoiceExercise(
      prompt: 'أي صفة معناها «يمكن تجنّبه»؟',
      answer: 'vermeidbar',
      distractors: ['vermieden', 'vermeidend'],
      optionsAreGerman: true,
      topic: 'bar',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Text ist leicht zu lesen.',
      answer: 'Der Text lässt sich leicht lesen.',
      distractors: [
        'Der Text muss gelesen werden.',
        'Der Text wird gerade gelesen.',
      ],
      optionsAreGerman: true,
      topic: 'same',
    ),
    FillBlankExercise(
      sentence: 'Gestern ___ sich der Computer nicht starten.',
      translation: 'أمس لم يكن تشغيل الحاسوب ممكناً.',
      answer: 'ließ',
      distractors: ['lässt', 'gelassen'],
      topic: 'past',
    ),
    WordOrderExercise(
      sentence: 'Das Fenster lässt sich leicht öffnen.',
      translation: 'يمكن فتح النافذة بسهولة.',
      topic: 'lassen',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Die Fotos ___ sich leicht verschicken.',
      translation: 'يمكن إرسال الصور بسهولة.',
      answer: 'lassen',
      distractors: ['lässt', 'werden'],
      topic: 'lassen',
      explanation: 'الفاعل جمع: [[lassen sich]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Das lässt sich erklären.',
      distractors: ['Das lässt sich zu erklären.', 'Das lässt sich erklärt.'],
      optionsAreGerman: true,
      topic: 'lassen',
      explanation: 'بعد [[sich lassen]] يأتي المصدر بلا [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Der Termin lässt sich nicht verschieben.',
      translation: 'لا يمكن تأجيل الموعد.',
      topic: 'lassen',
      explanation: '[[nicht]] قبل المصدر الذي في الآخر.',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Man kann das Sofa nicht waschen. → Das Sofa '
          '___ sich nicht waschen.]]',
      answer: 'lässt',
      topic: 'lassen',
      explanation: 'الفاعل مفرد: [[lässt sich]].',
    ),
    FillBlankExercise(
      sentence: 'Der Ton war sehr leise und kaum ___.',
      translation: 'كان الصوت خافتاً جداً ولا يكاد يُسمع.',
      answer: 'hörbar',
      distractors: ['hören', 'zu hörbar'],
      topic: 'bar',
      explanation: 'الجذر [[hör-]] مع [[-bar]] = مسموع.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das Messer ist nicht mehr brauchbar.',
      answer: 'Man kann es nicht mehr benutzen.',
      distractors: ['Man braucht viele Messer.', 'Man muss es benutzen.'],
      optionsAreGerman: true,
      topic: 'bar',
      explanation: '[[brauchbar]] = صالح للاستعمال.',
    ),
    TypingExercise(
      prompt:
          'اكتب الصفة من [[liefern]] مع [[-bar]]: [[Das Buch ist sofort '
          '___.]]',
      answer: 'lieferbar',
      topic: 'bar',
      explanation: 'الجذر [[liefer-]] مع [[-bar]].',
    ),
    WordOrderExercise(
      sentence: 'Diese Batterie ist leider nicht austauschbar.',
      translation: 'للأسف هذه البطارية غير قابلة للتبديل.',
      topic: 'bar',
      explanation: 'الصفة في آخر الجملة بعد [[nicht]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها معنى مختلف؟',
      answer: 'Ich lasse das Auto reparieren.',
      distractors: [
        'Das Auto lässt sich reparieren.',
        'Das Auto kann repariert werden.',
      ],
      optionsAreGerman: true,
      topic: 'same',
      explanation:
          '[[ich lasse]]: شخص آخر يصلّح السيارة لي. الجملتان الأخريان '
          'معناهما «يمكن».',
    ),
    FillBlankExercise(
      sentence: '„Die Schrift ist lesbar“ heißt: Man ___ sie lesen.',
      translation: '«الكتابة مقروءة» تعني: يمكن قراءتها.',
      answer: 'kann',
      distractors: ['muss', 'will'],
      topic: 'same',
      explanation: '[[-bar]] تعبّر عن الإمكان: [[kann]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Der Fehler ist vermeidbar.',
      answer: 'Der Fehler kann vermieden werden.',
      distractors: [
        'Der Fehler muss vermieden werden.',
        'Der Fehler ist vermieden worden.',
      ],
      optionsAreGerman: true,
      topic: 'same',
      explanation: '[[vermeidbar]] = [[kann vermieden werden]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Wort kann übersetzt werden. → Das Wort '
          'lässt sich ___.]]',
      answer: 'übersetzen',
      topic: 'same',
      explanation: 'بعد [[lässt sich]] يأتي المصدر: [[übersetzen]].',
    ),
    FillBlankExercise(
      sentence: 'Früher ___ sich die Geräte nicht verbinden.',
      translation: 'قديماً لم يكن ربط الأجهزة ممكناً.',
      answer: 'ließen',
      distractors: ['lassen', 'gelassen'],
      topic: 'past',
      explanation: '[[früher]] ماضٍ، والفاعل جمع: [[ließen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الماضي من [[es lässt sich ändern]]؟',
      answer: 'es ließ sich ändern',
      distractors: ['es lasste sich ändern', 'es gelassen sich ändern'],
      optionsAreGerman: true,
      topic: 'past',
      explanation: '[[lassen]] فعل غير منتظم: [[ließ]].',
    ),
    WordOrderExercise(
      sentence: 'Der Motor ließ sich nicht starten.',
      translation: 'لم يكن تشغيل المحرّك ممكناً.',
      topic: 'past',
      explanation: '[[ließ sich]] ثم [[nicht]] ثم المصدر.',
    ),
  ],
  words: b2LassenSichWords,
);
