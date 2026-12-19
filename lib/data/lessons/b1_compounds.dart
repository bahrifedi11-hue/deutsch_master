import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_compounds.dart';

const b1Compounds = Lesson(
  id: 'b1-40-compounds',
  levelCode: 'B1',
  title: 'مواصلات مستدامة: كلمات من كلمتين',
  titleGerman: 'Komposita und nominalisierter Infinitiv',
  sections: [
    ExplanationSection(
      title: 'الكلمة الأخيرة تقرّر',
      body:
          'الأداة والجمع من الكلمة الأخيرة، وهي التي تقول ما هو الشيء. '
          'والأولى تصفه.\n'
          'النبر (الصوت الأقوى) على الكلمة الأولى: [[RADweg]].',
      phrases: [
        Phrase('der Verkehr + das Mittel → das Verkehrsmittel', 'وسيلة نقل'),
        Phrase('das Rad + der Weg → der Radweg', 'مسار درّاجات'),
        Phrase('die Stadt + der Plan → der Stadtplan', 'خريطة المدينة'),
      ],
    ),
    ExplanationSection(
      title: 'حرف بين الكلمتين',
      body:
          'أحياناً نجد [[-s-]] أو [[-n-]] بين الكلمتين. تأتي [[-s-]] '
          'دائماً بعد [[-ung, -heit, -keit, -schaft]]:',
      phrases: [
        Phrase('die Wohnung + die Tür → die Wohnungstür', 'باب الشقّة'),
        Phrase('die Straße + die Bahn → die Straßenbahn', 'الترام'),
      ],
    ),
    ExplanationSection(
      title: 'المصدر كاسم',
      body:
          'أيّ مصدر يمكن أن يصير اسماً: نكتبه بحرف كبير، وهو دائماً محايد '
          'وبلا جمع:',
      phrases: [
        Phrase('fahren → das Fahren', 'القيادة'),
        Phrase('Rauchen ist hier verboten.', 'التدخين ممنوع هنا.'),
      ],
    ),
    ExplanationSection(
      title: 'beim و zum',
      body: 'مع المصدر كاسم: [[beim]] تعني «أثناء»، و[[zum]] تعني «من أجل»:',
      phrases: [
        Phrase('beim Fahren = während man fährt', 'أثناء القيادة'),
        Phrase('zum Lernen = um zu lernen', 'من أجل الدراسة'),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Der Radweg führt am Fluss entlang.',
      'يمتدّ مسار الدرّاجات على طول النهر.',
    ),
    Phrase(
      'Beim Autofahren darf man nicht telefonieren.',
      'لا يجوز استعمال الهاتف أثناء قيادة السيّارة.',
    ),
    Phrase('Zum Arbeiten brauche ich Ruhe.', 'أحتاج إلى الهدوء من أجل العمل.'),
    Phrase(
      'Das lange Warten am Bahnhof war langweilig.',
      'كان الانتظار الطويل في المحطّة مملّاً.',
    ),
    Phrase(
      'Die Haltestelle der Straßenbahn ist gleich um die Ecke.',
      'محطّة الترام قريبة جدّاً عند الزاوية.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Fahrradschlüssel]] ([[das Fahrrad + der Schlüssel]])؟',
      answer: 'der',
      distractors: ['das', 'die'],
      optionsAreGerman: true,
      explanation: 'الأداة من الكلمة الأخيرة: [[der Schlüssel]].',
    ),
    FillBlankExercise(
      sentence: '___ Kochen höre ich gern Musik.',
      translation: 'أحبّ سماع الموسيقى أثناء الطبخ.',
      answer: 'Beim',
      distractors: ['Zum', 'Am'],
      explanation: 'أثناء: [[beim]] + المصدر كاسم.',
    ),
    TypingExercise(
      prompt: 'ركّب الكلمة: [[die Stadt + der Park → der ___]]',
      answer: 'Stadtpark',
      explanation: 'الكلمتان معاً في كلمة واحدة: [[der Stadtpark]].',
    ),
    WordOrderExercise(
      sentence: 'Das Parken ist in dieser Straße verboten.',
      translation: 'الوقوف ممنوع في هذا الشارع.',
      explanation:
          '[[das Parken]] اسم من المصدر، والفعل [[ist]] في المكان الثاني.',
    ),
    FillBlankExercise(
      sentence: 'Ich brauche meine Brille ___ Lesen.',
      translation: 'أحتاج إلى نظّارتي من أجل القراءة.',
      answer: 'zum',
      distractors: ['beim', 'für'],
      explanation: 'من أجل: [[zum]] + المصدر كاسم.',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Busfahrkarte]] ([[der Bus + die Fahrkarte]])؟',
      answer: 'die',
      distractors: ['der', 'das'],
      optionsAreGerman: true,
      topic: 'article',
    ),
    FillBlankExercise(
      sentence: 'Er hat sich ___ Fußballspielen verletzt.',
      translation: 'أُصيب أثناء لعب كرة القدم.',
      answer: 'beim',
      distractors: ['zum', 'für'],
      topic: 'beim-zum',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كتابة صحيحة؟',
      answer: 'Das Schwimmen macht Spaß.',
      distractors: ['Das schwimmen macht Spaß.', 'Die Schwimmen macht Spaß.'],
      optionsAreGerman: true,
      topic: 'infinitive-noun',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة تعني «باب البيت»؟',
      answer: 'die Haustür',
      distractors: ['das Türhaus', 'der Hausschlüssel'],
      optionsAreGerman: true,
      topic: 'article',
    ),
    WordOrderExercise(
      sentence: 'Das frühe Aufstehen fällt mir schwer.',
      translation: 'الاستيقاظ الباكر صعب عليّ.',
      topic: 'infinitive-noun',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'ما أداة [[Zugticket]] ([[der Zug + das Ticket]])؟',
      answer: 'das',
      distractors: ['der', 'die'],
      optionsAreGerman: true,
      topic: 'article',
      explanation: 'الكلمة الأخيرة [[das Ticket]] تقرّر.',
    ),
    TypingExercise(
      prompt: 'ركّب الكلمة مع [[-s-]]: [[der Verkehr + das Schild → das ___]]',
      answer: 'Verkehrsschild',
      topic: 'article',
      explanation: '[[Verkehr + s + Schild]]: لافتة مرور.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما هو [[das Motorrad]]؟',
      answer: 'درّاجة لها محرّك',
      distractors: ['محرّك درّاجة', 'محلّ درّاجات'],
      topic: 'article',
      explanation: 'الكلمة الأخيرة [[das Rad]] تقول ما هو الشيء.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ كلمة صحيحة؟',
      german: 'die Zeitung + der Artikel',
      answer: 'der Zeitungsartikel',
      distractors: ['die Zeitungartikel', 'der Zeitungartikel'],
      optionsAreGerman: true,
      topic: 'article',
      explanation: 'بعد [[-ung]] نضيف [[-s-]]، والأداة من [[der Artikel]].',
    ),
    FillBlankExercise(
      sentence: 'Wo ist ___ Autoschlüssel?',
      translation: 'أين مفتاح السيّارة؟',
      answer: 'der',
      distractors: ['das', 'die'],
      topic: 'article',
      explanation: '[[das Auto + der Schlüssel]]: الأداة [[der]].',
    ),
    FillBlankExercise(
      sentence: '___ Rauchen schadet der Gesundheit.',
      translation: 'التدخين يضرّ بالصحّة.',
      answer: 'Das',
      distractors: ['Der', 'Die'],
      topic: 'infinitive-noun',
      explanation: 'المصدر كاسم محايد دائماً: [[das Rauchen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الاسم من [[lesen]]؟',
      answer: 'das Lesen',
      distractors: ['die Lesen', 'der Lesen'],
      optionsAreGerman: true,
      topic: 'infinitive-noun',
      explanation: 'محايد وبحرف كبير.',
    ),
    TypingExercise(
      prompt: 'حوّل المصدر إلى اسم: [[reisen → das ___]]',
      answer: 'Reisen',
      topic: 'infinitive-noun',
      explanation: '[[das Reisen]]: السفر، بحرف كبير.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة لها نفس المعنى؟',
      german: 'Schwimmen ist gesund.',
      answer: 'Es ist gesund zu schwimmen.',
      distractors: [
        'Ich bin gesund und schwimme.',
        'Man soll gesund schwimmen.',
      ],
      optionsAreGerman: true,
      topic: 'infinitive-noun',
      explanation: '[[Schwimmen]] هنا اسم: السباحة.',
    ),
    WordOrderExercise(
      sentence: 'Langes Sitzen ist nicht gut für den Rücken.',
      translation: 'الجلوس الطويل ليس جيّداً للظهر.',
      topic: 'infinitive-noun',
      explanation: '[[langes Sitzen]]: محايد بلا أداة، فالصفة بـ[[-es]].',
    ),
    FillBlankExercise(
      sentence: '___ Essen spricht man nicht mit vollem Mund.',
      translation: 'لا يتكلّم المرء أثناء الأكل وفمه ممتلئ.',
      answer: 'Beim',
      distractors: ['Zum', 'Vom'],
      topic: 'beim-zum',
      explanation: 'أثناء: [[beim]].',
    ),
    FillBlankExercise(
      sentence: 'Hast du etwas ___ Schreiben?',
      translation: 'هل معك شيء للكتابة؟',
      answer: 'zum',
      distractors: ['beim', 'vom'],
      topic: 'beim-zum',
      explanation: 'للغرض: [[zum Schreiben]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[beim Arbeiten]]؟',
      answer: 'während man arbeitet',
      distractors: ['um zu arbeiten', 'nachdem man gearbeitet hat'],
      optionsAreGerman: true,
      topic: 'beim-zum',
      explanation: '[[beim]] = أثناء.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie hat sich ___ Kochen verbrannt.]] (أثناء)',
      answer: 'beim',
      topic: 'beim-zum',
      explanation: '[[bei + dem = beim]] + المصدر كاسم.',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Wir gehen in den Park, ___.]] (الغرض)',
      answer: 'zum Joggen',
      distractors: ['beim Joggen', 'vom Joggen'],
      optionsAreGerman: true,
      topic: 'beim-zum',
      explanation: 'الغرض: [[zum]] + المصدر كاسم.',
    ),
  ],
  words: b1CompoundsWords,
);
