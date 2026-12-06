import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_family_celebrations.dart';

const a2FamilyCelebrations = Lesson(
  id: 'a2-33-family-celebrations',
  levelCode: 'A2',
  titleArabic: 'أعياد العائلة: المفعولان',
  titleGerman: 'Familienfeste: Dativ und Akkusativ',
  sections: [
    ExplanationSection(
      title: 'الشخص والشيء',
      body:
          'مع [[geben، schenken، schicken، zeigen، bringen، überreichen]] '
          'مفعولان: الشخص في Dativ (لمن؟)، والشيء في Akkusativ (ماذا؟):\n'
          '[[Wir schenken dem Brautpaar einen Gutschein.]]',
    ),
    ExplanationSection(
      title: 'الترتيب',
      body: 'القاعدة حسب نوع المفعولين:',
      phrases: [
        Phrase(
          'Wir schenken dem Brautpaar einen Gutschein.',
          'اسمان: Dativ قبل Akkusativ',
        ),
        Phrase(
          'Wir schenken ihm einen Gutschein.',
          'ضمير واسم: الضمير أوّلاً',
        ),
        Phrase(
          'Wir schenken ihn dem Brautpaar.',
          'ضمير واسم: الضمير أوّلاً',
        ),
        Phrase(
          'Wir schenken ihn ihm.',
          'ضميران: Akkusativ قبل Dativ',
        ),
      ],
    ),
    ExplanationSection(
      title: 'تذكير بالضمائر',
      body:
          'Akkusativ: [[ihn، sie، es، sie]]\n'
          'Dativ: [[ihm، ihr، ihm، ihnen]]\n'
          '[[Zeig mir das Foto!]] ← [[Zeig es mir!]]',
    ),
  ],
  examples: [
    Phrase(
      'Die Großeltern schenken dem Baby einen Teddy.',
      'الجدّان يهديان الرضيع دبّاً.',
    ),
    Phrase(
      'Ich zeige dir die Fotos von der Hochzeit.',
      'أُريك صور العرس.',
    ),
    Phrase(
      'Der Trauzeuge bringt dem Bräutigam die Ringe.',
      'شاهد العقد يحضر الخواتم للعريس.',
    ),
    Phrase(
      'Hast du die Einladung? – Ja, Lisa hat sie mir geschickt.',
      'هل عندك الدعوة؟ – نعم، ليزا أرسلتها لي.',
    ),
    Phrase(
      'Wir überreichen sie ihnen nach der Zeremonie.',
      'نسلّمها لهم بعد المراسم.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Wir schenken ___ Brautpaar eine Kaffeemaschine.',
      translation: 'نهدي العروسين آلة قهوة.',
      answer: 'dem',
      distractors: ['das', 'den'],
      explanation: 'الشخص في Dativ: [[das Brautpaar → dem Brautpaar]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ ترتيب صحيح؟',
      answer: 'Ich gebe meiner Schwester das Buch.',
      distractors: [
        'Ich gebe das Buch meiner Schwester das.',
        'Ich gebe meine Schwester dem Buch.',
      ],
      optionsAreGerman: true,
      explanation: 'اسمان: Dativ ([[meiner Schwester]]) قبل Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Das Foto? Ich zeige ___ dir morgen.',
      translation: 'الصورة؟ أُريك إيّاها غداً.',
      answer: 'es',
      distractors: ['ihm', 'ihn'],
      explanation:
          'ضميران: Akkusativ ([[es]] لـ[[das Foto]]) قبل Dativ ([[dir]]).',
    ),
    WordOrderExercise(
      sentence: 'Wir schenken ihm einen Gutschein.',
      translation: 'نهديه قسيمة شراء.',
      explanation: 'ضمير واسم: الضمير [[ihm]] أوّلاً.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Der Ring? Er hat ___ ihr bei der Verlobung gegeben.]]',
      answer: 'ihn',
      explanation: '[[der Ring]] في Akkusativ: [[ihn]]، قبل [[ihr]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Der Fotograf schickt ___ Gästen die Fotos.',
      translation: 'المصوّر يرسل الصور إلى الضيوف.',
      answer: 'den',
      distractors: ['die', 'dem'],
      topic: 'two-objects',
    ),
    FillBlankExercise(
      sentence: 'Ich bringe ___ Oma ein Stück Kuchen.',
      translation: 'أحضر لجدّتي قطعة كعك.',
      answer: 'meiner',
      distractors: ['meine', 'meinen'],
      topic: 'two-objects',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Wir schenken ihr einen Blumenstrauß.',
      distractors: [
        'Wir schenken einen Blumenstrauß ihr.',
        'Wir schenken sie einen Blumenstrauß.',
      ],
      optionsAreGerman: true,
      topic: 'pronoun-order',
    ),
    FillBlankExercise(
      sentence: 'Die Einladung? Ich schicke sie ___ heute.',
      translation: 'الدعوة؟ أرسلها لكم اليوم.',
      answer: 'euch',
      distractors: ['ihr', 'eure'],
      topic: 'pronoun-order',
    ),
    WordOrderExercise(
      sentence: 'Ich gebe ihn dir morgen zurück.',
      translation: 'أُرجعه لك غداً.',
      topic: 'pronoun-order',
    ),
  ],
  support: [
    // ── المفعولان ──
    FillBlankExercise(
      sentence: 'Sie zeigt ___ Gästen das Brautkleid.',
      translation: 'تُري الضيوف فستان العروس.',
      answer: 'den',
      distractors: ['die', 'der'],
      topic: 'two-objects',
      explanation: 'الجمع في Dativ: [[den Gästen]].',
    ),
    MultipleChoiceExercise(
      prompt: 'في [[Ich schenke dem Kind einen Ball.]] ما الذي في Dativ؟',
      answer: 'dem Kind',
      distractors: ['einen Ball', 'Ich'],
      optionsAreGerman: true,
      topic: 'two-objects',
      explanation: 'الشخص الذي يأخذ الهدية: Dativ.',
    ),
    FillBlankExercise(
      sentence: 'Wir überreichen ___ Bräutigam die Ringe.',
      translation: 'نسلّم العريس الخواتم.',
      answer: 'dem',
      distractors: ['den', 'der'],
      topic: 'two-objects',
      explanation: '[[der Bräutigam]] في Dativ: [[dem]].',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich schicke ___ Schwiegermutter eine Karte.]] (meine)',
      answer: 'meiner',
      topic: 'two-objects',
      explanation: 'المؤنّث في Dativ: [[meiner]].',
    ),
    WordOrderExercise(
      sentence: 'Der Opa gibt dem Enkel ein Geschenk.',
      translation: 'الجدّ يعطي الحفيد هدية.',
      topic: 'two-objects',
      explanation: 'اسمان: Dativ [[dem Enkel]] قبل Akkusativ.',
    ),
    FillBlankExercise(
      sentence: 'Wir schenken unseren Eltern ___ Reise.',
      translation: 'نهدي والدينا رحلة.',
      answer: 'eine',
      distractors: ['einer', 'einen'],
      topic: 'two-objects',
      explanation: 'الشيء في Akkusativ: [[eine Reise]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Die Braut zeigt ___ Freundin den Ring.]]',
      answer: 'ihrer',
      distractors: ['ihre', 'ihren'],
      optionsAreGerman: true,
      topic: 'two-objects',
      explanation: 'الشخص المؤنّث في Dativ: [[ihrer Freundin]].',
    ),
    // ── ترتيب الضمائر ──
    FillBlankExercise(
      sentence: 'Der Kuchen ist für Oma. Ich bringe ___ ihr.',
      translation: 'الكعكة لجدّتي. أحضرها لها.',
      answer: 'ihn',
      distractors: ['ihm', 'er'],
      topic: 'pronoun-order',
      explanation: 'ضميران: Akkusativ ([[ihn]]) قبل Dativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الترتيب مع ضميرين؟',
      answer: 'Akkusativ قبل Dativ',
      distractors: ['Dativ قبل Akkusativ', 'لا يهمّ'],
      topic: 'pronoun-order',
      explanation: '[[Ich gebe es dir.]]',
    ),
    FillBlankExercise(
      sentence: 'Ich schenke ___ eine Uhr.',
      translation: 'أهديه ساعة.',
      answer: 'ihm',
      distractors: ['ihn', 'er'],
      topic: 'pronoun-order',
      explanation: 'ضمير الشخص في Dativ: [[ihm]]، قبل الاسم.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Die Fotos? Ich schicke ___ euch morgen.]]',
      answer: 'sie',
      topic: 'pronoun-order',
      explanation: '[[die Fotos]] في Akkusativ: [[sie]]، قبل [[euch]].',
    ),
    WordOrderExercise(
      sentence: 'Wir geben es ihnen nach der Feier.',
      translation: 'نعطيه لهم بعد الحفلة.',
      topic: 'pronoun-order',
      explanation: '[[es]] (Akkusativ) قبل [[ihnen]] (Dativ).',
    ),
    FillBlankExercise(
      sentence: 'Zeig ___ bitte das Video!',
      translation: 'أرني الفيديو من فضلك!',
      answer: 'mir',
      distractors: ['mich', 'ich'],
      topic: 'pronoun-order',
      explanation: 'الشخص في Dativ: [[mir]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Der Gutschein? Wir schenken ihn dem Brautpaar.',
      distractors: [
        'Der Gutschein? Wir schenken dem Brautpaar ihn.',
        'Der Gutschein? Wir schenken ihm dem Brautpaar.',
      ],
      optionsAreGerman: true,
      topic: 'pronoun-order',
      explanation: 'ضمير واسم: الضمير [[ihn]] أوّلاً.',
    ),
    FillBlankExercise(
      sentence: 'Das Brautkleid? Die Mutter hat ___ ihr geschenkt.',
      translation: 'فستان العروس؟ أهدتها إيّاه أمّها.',
      answer: 'es',
      distractors: ['ihm', 'sie'],
      topic: 'pronoun-order',
      explanation: '[[das Brautkleid]] في Akkusativ: [[es]].',
    ),
  ],
  words: a2FamilyCelebrationsWords,
);
