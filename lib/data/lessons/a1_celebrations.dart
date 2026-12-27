import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_celebrations.dart';

const a1Celebrations = Lesson(
  id: 'a1-30-celebrations',
  levelCode: 'A1',
  title: 'الأعياد والتهاني',
  titleGerman: 'Feste und Glückwünsche',
  sections: [
    ExplanationSection(
      title: 'التهاني',
      body:
          'نتمنّى للشخص شيئاً جميلاً، '
          'لذلك التهنئة في Akkusativ (كأنّنا نقول [[Ich wünsche dir …]]):',
      phrases: [
        Phrase('Herzlichen Glückwunsch zum Geburtstag!', 'عيد ميلاد سعيد!'),
        Phrase('Alles Gute!', 'كلّ الخير لك!'),
        Phrase('Frohes Fest!', 'عيد سعيد!'),
        Phrase('Ramadan Kareem!', 'رمضان كريم!'),
        Phrase('Frohe Weihnachten!', 'عيد ميلاد مجيد!'),
        Phrase('Frohes neues Jahr!', 'سنة جديدة سعيدة!'),
      ],
    ),
    ExplanationSection(
      title: 'zum و zur',
      body:
          'بعد [[Glückwunsch]] و[[Alles Gute]] نقول المناسبة بـ[[zum]] أو [[zur]]، أي [[zu]] + Dativ:\n'
          '[[zum Geburtstag]]، [[zum Zuckerfest]] (der/das ← [[zum]])\n'
          '[[zur Hochzeit]]، [[zur Prüfung]] (die ← [[zur]])',
    ),
    ExplanationSection(
      title: 'schenken: يهدي',
      body:
          '[[schenken]] يأخذ شخصاً وشيئاً: [[Ich schenke meiner Mutter Blumen.]] '
          '[[Was schenkst du deinem Bruder?]]\n'
          'الشخص يأتي في Dativ: [[meine Mutter → meiner Mutter]]، '
          '[[dein Bruder → deinem Bruder]].',
    ),
    ExplanationSection(
      title: 'الدعوة المكتوبة',
      body: 'الدعوة تجيب عن: ماذا؟ متى؟ أين؟',
      phrases: [
        Phrase('Ich feiere meinen Geburtstag.', 'أحتفل بعيد ميلادي.'),
        Phrase(
          'Wann? Am Samstag, um 18 Uhr.',
          'متى؟ يوم السبت في السادسة مساءً.',
        ),
        Phrase('Wo? Bei mir zu Hause.', 'أين؟ عندي في البيت.'),
        Phrase('Bitte antworte bis Freitag.', 'من فضلك أجب قبل الجمعة.'),
      ],
    ),
  ],
  examples: [
    Phrase('Herzlichen Glückwunsch zur Hochzeit!', 'تهانينا بالزواج!'),
    Phrase(
      'Zum Zuckerfest backt meine Oma Kuchen.',
      'في عيد الفطر تخبز جدّتي الكعك.',
    ),
    Phrase('Was schenkst du deiner Schwester?', 'ماذا تهدي أختك؟'),
    Phrase(
      'Wir feiern Silvester mit Freunden.',
      'نحتفل بليلة رأس السنة مع الأصدقاء.',
    ),
    Phrase(
      'Im Ramadan gibt es viele Traditionen.',
      'في رمضان توجد تقاليد كثيرة.',
    ),
    Phrase('Die Torte ist eine Überraschung!', 'التورتة مفاجأة!'),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'صديقك عنده عيد ميلاد اليوم. ماذا تقول؟',
      answer: 'Herzlichen Glückwunsch zum Geburtstag!',
      distractors: ['Gute Besserung!', 'Guten Appetit!'],
      optionsAreGerman: true,
      explanation:
          'التهنئة بعيد الميلاد: [[Herzlichen Glückwunsch zum Geburtstag!]]',
    ),
    FillBlankExercise(
      sentence: 'Alles Gute ___ Hochzeit!',
      translation: 'كلّ الخير لكما بمناسبة الزواج!',
      answer: 'zur',
      distractors: ['zum', 'zu'],
      explanation:
          'بعد [[zu]] يأتي Dativ. [[die]] تصير [[der]]، و[[zu + der = zur]]: '
          '[[zur Hochzeit]].',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ meinem Vater ein Buch.',
      translation: 'أهدي أبي كتاباً.',
      answer: 'schenke',
      distractors: ['schenkt', 'schenken'],
      explanation: '[[schenken]] مع [[ich]]: [[schenke]].',
    ),
    MultipleChoiceExercise(
      prompt: 'بماذا تهنّئ صديقاً مسلماً في بداية رمضان؟',
      answer: 'Ramadan Kareem!',
      distractors: ['Frohe Weihnachten!', 'Frohes neues Jahr!'],
      optionsAreGerman: true,
      explanation: 'في رمضان: [[Ramadan Kareem!]]',
    ),
    WordOrderExercise(
      sentence: 'Bitte antworte bis Freitag.',
      translation: 'من فضلك أجب قبل الجمعة.',
      explanation: 'جملة شائعة في آخر الدعوة.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Herzlichen Glückwunsch ___ Geburtstag!',
      translation: 'عيد ميلاد سعيد!',
      answer: 'zum',
      distractors: ['zur', 'am'],
      topic: 'wishes',
    ),
    MultipleChoiceExercise(
      prompt: 'في 31 ديسمبر ليلاً، ماذا تقول لأصدقائك؟',
      answer: 'Frohes neues Jahr!',
      distractors: ['Gute Besserung!', 'Ramadan Kareem!'],
      optionsAreGerman: true,
      topic: 'wishes',
    ),
    FillBlankExercise(
      sentence: 'Was ___ du deiner Mutter?',
      translation: 'ماذا تهدي أمّك؟',
      answer: 'schenkst',
      distractors: ['schenkt', 'schenke'],
      topic: 'schenken',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich schenke meiner Schwester eine Tasche.',
      distractors: [
        'Ich schenke eine Tasche meine Schwester von.',
        'Ich schenken meiner Schwester eine Tasche.',
      ],
      optionsAreGerman: true,
      topic: 'schenken',
    ),
    MultipleChoiceExercise(
      prompt: 'في الدعوة: [[Bitte antworte bis Mittwoch.]] ماذا يعني؟',
      answer: 'أجب قبل الأربعاء.',
      distractors: ['الحفلة يوم الأربعاء.', 'تعال يوم الأربعاء.'],
      topic: 'invitation',
    ),
  ],
  support: [
    // ── التهاني ──
    FillBlankExercise(
      sentence: 'Alles Gute ___ Zuckerfest!',
      translation: 'عيد فطر سعيد!',
      answer: 'zum',
      distractors: ['zur', 'im'],
      topic: 'wishes',
      explanation:
          'بعد [[zu]] يأتي Dativ. [[das]] تصير [[dem]]، و[[zu + dem = zum]]: '
          '[[zum Zuckerfest]].',
    ),
    MultipleChoiceExercise(
      prompt: 'صديقتك نجحت في الامتحان. ماذا تقول؟',
      answer: 'Herzlichen Glückwunsch zur Prüfung!',
      distractors: [
        'Herzlichen Glückwunsch zum Prüfung!',
        'Gute Besserung zur Prüfung!',
      ],
      optionsAreGerman: true,
      topic: 'wishes',
      explanation:
          'بعد [[zu]] يأتي Dativ. [[die]] تصير [[der]]، و[[zu + der = zur]]: '
          '[[zur Prüfung]].',
    ),
    FillBlankExercise(
      sentence: 'Frohe ___!',
      translation: 'عيد ميلاد مجيد!',
      answer: 'Weihnachten',
      distractors: ['Ostern', 'Silvester'],
      topic: 'wishes',
      explanation: 'التهنئة: [[Frohe Weihnachten!]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Alles ___!]] (كلّ الخير)',
      answer: 'Gute',
      topic: 'wishes',
      explanation: '[[Alles Gute!]]',
    ),
    WordOrderExercise(
      sentence: 'Herzlichen Glückwunsch zum Geburtstag!',
      translation: 'عيد ميلاد سعيد!',
      topic: 'wishes',
      explanation:
          'بعد [[Glückwunsch]] نقول المناسبة بـ[[zu]] + Dativ. [[der '
          'Geburtstag]] مذكّر: [[zu + dem = zum]].',
    ),
    // ── schenken ──
    FillBlankExercise(
      sentence: 'Er ___ seiner Frau Blumen.',
      translation: 'يهدي زوجته زهوراً.',
      answer: 'schenkt',
      distractors: ['schenkst', 'schenken'],
      topic: 'schenken',
      explanation: 'مع [[er]] ينتهي الفعل بـ[[-t]]: [[er schenkt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى الجملة؟',
      german: 'Was schenken wir Opa?',
      answer: 'ماذا نهدي جدّي؟',
      distractors: ['ماذا يهدينا جدّي؟', 'متى نزور جدّي؟'],
      topic: 'schenken',
      explanation: '[[schenken]] = يهدي، و[[wir]] الفاعل.',
    ),
    WordOrderExercise(
      sentence: 'Wir schenken dem Kind einen Ball.',
      translation: 'نهدي الطفل كرة.',
      topic: 'schenken',
      explanation: 'الفعل ثانياً، ثم الشخص ثم الشيء.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ___ dir ein Buch.]] (أهدي)',
      answer: 'schenke',
      topic: 'schenken',
      explanation: 'مع [[ich]] ينتهي الفعل بـ[[-e]]: [[ich schenke]].',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ uns einen Kuchen? Danke!',
      translation: 'تهدوننا كعكة؟ شكراً!',
      answer: 'schenkt',
      distractors: ['schenken', 'schenkst'],
      topic: 'schenken',
      explanation: 'مع [[ihr]] ينتهي الفعل بـ[[-t]]: [[ihr schenkt]].',
    ),
    // ── الدعوة ──
    MultipleChoiceExercise(
      prompt: 'في الدعوة: [[Wo? Bei mir zu Hause.]] أين الحفلة؟',
      answer: 'في بيت صاحب الدعوة',
      distractors: ['في مطعم', 'في المدرسة'],
      topic: 'invitation',
      explanation: '[[bei mir zu Hause]] = عندي في البيت.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ am Samstag meinen Geburtstag.',
      translation: 'أحتفل يوم السبت بعيد ميلادي.',
      answer: 'feiere',
      distractors: ['feiert', 'feiern'],
      topic: 'invitation',
      explanation: '[[feiern]] مع [[ich]]: [[feiere]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الذي تسأل عنه الدعوة عادةً؟',
      answer: 'Was? Wann? Wo?',
      distractors: ['Wer? Wie alt? Warum?', 'Wie viel? Welche Farbe?'],
      optionsAreGerman: true,
      topic: 'invitation',
      explanation: 'الدعوة تذكر المناسبة والوقت والمكان.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Bitte ___ bis Freitag.]] (أجب)',
      answer: 'antworte',
      topic: 'invitation',
      explanation: 'الأمر من [[antworten]] مع [[du]]: [[antworte]].',
    ),
    WordOrderExercise(
      sentence: 'Die Feier beginnt um acht Uhr.',
      translation: 'الحفلة تبدأ في الثامنة.',
      topic: 'invitation',
      explanation: 'الفعل [[beginnt]] ثانياً.',
    ),
  ],
  words: a1CelebrationsWords,
);
