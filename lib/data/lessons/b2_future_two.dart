import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_future_two.dart';

const b2FutureTwo = Lesson(
  id: 'b2-18-future-two',
  levelCode: 'B2',
  title: 'المستقبل التامّ: Futur II',
  titleGerman: 'Futur II',
  sections: [
    ExplanationSection(
      title: 'الصيغة',
      body:
          '[[werden]] في المكان الثاني، وفي الآخر Partizip II مع [[haben]] '
          'أو [[sein]]:',
      phrases: [
        Phrase('Ich werde alles erledigt haben.', 'سأكون قد أنجزت كل شيء.'),
        Phrase('Sie wird schon angekommen sein.', 'ستكون قد وصلت.'),
      ],
    ),
    ExplanationSection(
      title: 'شيء سينتهي قبل وقت في المستقبل',
      body: 'نذكر الوقت غالباً مع [[bis]]:',
      phrases: [
        Phrase(
          'Bis Montag werde ich den Bericht geschrieben haben.',
          'سأكون قد كتبت التقرير حتى يوم الاثنين.',
        ),
        Phrase(
          'In zwei Jahren werden sie das Haus gebaut haben.',
          'بعد سنتين سيكونون قد بنوا البيت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'افتراض عن الماضي',
      body:
          'هذا هو الاستعمال الأكثر. نظنّ أنّ شيئاً حدث، وغالباً مع '
          '[[wohl]] أو [[schon]] أو [[sicher]]:',
      phrases: [
        Phrase('Er wird den Zug verpasst haben.', 'لا بدّ أنّه فوّت القطار.'),
        Phrase('Sie wird es wohl vergessen haben.', 'يبدو أنّها نسيت ذلك.'),
      ],
    ),
    ExplanationSection(
      title: 'haben أم sein؟ وفي الكلام اليومي',
      body:
          'القاعدة كما في Perfekt. وفي الكلام اليومي نستعمل Perfekt غالباً '
          'بدل Futur II إذا كان الوقت واضحاً:',
      phrases: [
        Phrase(
          'Bis Freitag habe ich das gemacht.',
          'سأكون قد فعلت ذلك حتى يوم الجمعة.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Bis zum Sommer werden wir das Projekt abgeschlossen haben.',
      'سنكون قد أنهينا المشروع حتى الصيف.',
    ),
    Phrase(
      'Nächste Woche um diese Zeit werde ich die Prüfung bestanden '
          'haben.',
      'في مثل هذا الوقت من الأسبوع القادم سأكون قد نجحت في الامتحان.',
    ),
    Phrase(
      'Das Team wird den Zeitplan geändert haben.',
      'يبدو أنّ الفريق غيّر الجدول الزمني.',
    ),
    Phrase(
      'Er wird schon nach Hause gegangen sein.',
      'لا بدّ أنّه ذهب إلى البيت.',
    ),
    Phrase(
      'In zehn Jahren wird sich viel verändert haben.',
      'بعد عشر سنوات سيكون الكثير قد تغيّر.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Bis morgen werde ich das Buch gelesen ___.',
      translation: 'سأكون قد قرأت الكتاب حتى الغد.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      explanation: '[[lesen]] مع [[haben]]، والمصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Um acht Uhr ___ der Zug schon abgefahren sein.',
      translation: 'في الثامنة سيكون القطار قد غادر.',
      answer: 'wird',
      distractors: ['ist', 'hat'],
      explanation: 'Futur II يبدأ بـ[[werden]]: [[wird … abgefahren sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Sie ist nicht da. Sie wird den Bus verpasst haben.',
      answer: 'Ich glaube, sie hat den Bus verpasst.',
      distractors: [
        'Sie will den Bus verpassen.',
        'Sie verpasst morgen den Bus.',
      ],
      optionsAreGerman: true,
      explanation: 'افتراض عن شيء حدث في الماضي.',
    ),
    WordOrderExercise(
      sentence: 'Er wird die Nachricht nicht gelesen haben.',
      translation: 'يبدو أنّه لم يقرأ الرسالة.',
      explanation: '[[wird]] ثانياً، و[[gelesen haben]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Bis dahin werden alle Gäste gegangen ___.]]',
      answer: 'sein',
      explanation: '[[gehen]] فعل حركة مع [[sein]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Bis Ende Mai ___ wir das Büro eingerichtet haben.',
      translation: 'سنكون قد جهّزنا المكتب حتى نهاية مايو.',
      answer: 'werden',
      distractors: ['sind', 'haben'],
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: 'In einer Stunde wird das Paket angekommen ___.',
      translation: 'بعد ساعة سيكون الطرد قد وصل.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'aux',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Das Licht ist aus. Er wird eingeschlafen sein.',
      answer: 'Vermutlich schläft er schon.',
      distractors: [
        'Er muss jetzt das Licht ausmachen.',
        'Er geht morgen früh schlafen.',
      ],
      optionsAreGerman: true,
      topic: 'assumption',
    ),
    WordOrderExercise(
      sentence: 'Sie werden den Termin vergessen haben.',
      translation: 'يبدو أنّهم نسوا الموعد.',
      topic: 'form',
    ),
    FillBlankExercise(
      sentence: '___ nächsten Freitag werde ich alles vorbereitet haben.',
      translation: 'سأكون قد حضّرت كل شيء حتى يوم الجمعة القادم.',
      answer: 'Bis',
      distractors: ['Seit', 'Vor'],
      topic: 'bis',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ihr ___ sicher viel gelernt haben.',
      translation: 'لا بدّ أنّكم تعلّمتم الكثير.',
      answer: 'werdet',
      distractors: ['wird', 'seid'],
      topic: 'form',
      explanation: 'مع [[ihr]]: [[werdet]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بفعل [[werden]]: [[Morgen Abend ___ ich die Arbeit beendet '
          'haben.]]',
      answer: 'werde',
      topic: 'form',
      explanation: 'مع [[ich]]: [[werde]].',
    ),
    WordOrderExercise(
      sentence: 'Er wird sein Handy verloren haben.',
      translation: 'يبدو أنّه أضاع هاتفه.',
      topic: 'form',
      explanation: '[[wird]] ثانياً، ثم Partizip II و[[haben]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة هي Futur II؟',
      answer: 'Ich werde es geschafft haben.',
      distractors: ['Ich werde es schaffen.', 'Ich habe es geschafft.'],
      optionsAreGerman: true,
      topic: 'form',
      explanation: 'الصيغة: [[werden]] + Partizip II + [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Bis Mittag wird sie den Kuchen gebacken ___.',
      translation: 'ستكون قد خبزت الكعكة حتى الظهر.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'aux',
      explanation: '[[backen]] مع [[haben]].',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder werden schon aufgestanden ___.',
      translation: 'لا بدّ أنّ الأطفال استيقظوا.',
      answer: 'sein',
      distractors: ['haben', 'werden'],
      topic: 'aux',
      explanation: '[[aufstehen]] مع [[sein]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie werden zu Hause geblieben ___.]]',
      answer: 'sein',
      topic: 'aux',
      explanation: '[[bleiben]] مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er wird nach Wien geflogen sein.',
      distractors: [
        'Er wird nach Wien geflogen haben.',
        'Er wird nach Wien fliegen sein.',
      ],
      optionsAreGerman: true,
      topic: 'aux',
      explanation: '[[fliegen]] هنا فعل حركة مع [[sein]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى هذه الجملة؟',
      german: 'Tom antwortet nicht. Er wird sein Handy vergessen haben.',
      answer: 'Tom hat wohl sein Handy vergessen.',
      distractors: [
        'Tom vergisst sein Handy bestimmt morgen.',
        'Tom darf sein Handy vergessen.',
      ],
      optionsAreGerman: true,
      topic: 'assumption',
      explanation: 'المعنى نفسه: [[wird … haben]] = [[hat wohl]].',
    ),
    FillBlankExercise(
      sentence: 'Der Boden ist nass. Es wird in der Nacht geregnet ___.',
      translation: 'الأرض مبلّلة. يبدو أنّ المطر نزل ليلاً.',
      answer: 'haben',
      distractors: ['sein', 'werden'],
      topic: 'assumption',
      explanation: 'افتراض عن الماضي: [[geregnet haben]].',
    ),
    WordOrderExercise(
      sentence: 'Sie wird den Schlüssel gefunden haben.',
      translation: 'يبدو أنّها وجدت المفتاح.',
      topic: 'assumption',
      explanation: 'افتراض: [[wird … gefunden haben]].',
    ),
    FillBlankExercise(
      sentence: 'Bis ___ werden wir fertig geworden sein.',
      translation: 'سنكون قد انتهينا حتى المساء.',
      answer: 'zum Abend',
      distractors: ['seit Abend', 'den Abend'],
      topic: 'bis',
      explanation: 'مع اسم له أداة نقول [[bis zu]]: [[bis zum Abend]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[___ Dienstag werde ich den Text übersetzt '
          'haben.]] (حتى)',
      answer: 'Bis',
      topic: 'bis',
      explanation: 'الوقت الذي ينتهي قبله العمل: [[bis]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ماذا نعرف من هذه الجملة؟',
      german: 'Bis Freitag werde ich den Bericht beendet haben.',
      answer: 'الجمعة يكون التقرير جاهزاً',
      distractors: ['يبدأ العمل يوم الجمعة', 'انتهى التقرير أمس'],
      topic: 'bis',
      explanation: 'العمل ينتهي قبل يوم الجمعة أو فيه.',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف نقول هذه الجملة غالباً في الكلام اليومي؟',
      german: 'Bis Montag werde ich das gemacht haben.',
      answer: 'Bis Montag habe ich das gemacht.',
      distractors: [
        'Bis Montag machte ich das.',
        'Bis Montag hatte ich das gemacht.',
      ],
      optionsAreGerman: true,
      topic: 'bis',
      explanation: 'إذا كان الوقت واضحاً يكفي Perfekt.',
    ),
  ],
  words: b2FutureTwoWords,
);
