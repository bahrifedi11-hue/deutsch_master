import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_purpose.dart';

const b1Purpose = Lesson(
  id: 'b1-17-purpose',
  levelCode: 'B1',
  title: 'الدراسة في الجامعة: لأيّ هدف؟',
  titleGerman: 'Finalsätze: um … zu und damit',
  sections: [
    ExplanationSection(
      title: 'um … zu: الفاعل نفسه',
      body:
          'للتعبير عن الهدف نستعمل [[um … zu]] + المصدر، إذا كان الفاعل '
          'واحداً في الجملتين. ولا نكرّر الفاعل:\n'
          'مع الأفعال المنفصلة تأتي [[zu]] في الوسط: [[um früher '
          'anzukommen]].\n'
          'ومع فعل مساعد قبله: [[um gut schlafen zu können]].',
      phrases: [
        Phrase(
          'Ich lerne Deutsch, um in Wien zu studieren.',
          'أتعلّم الألمانية لكي أدرس في فيينا.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'damit: فاعلان مختلفان',
      body:
          '[[damit]] تبدأ جملة فرعية، والفعل المصرَّف في آخرها:\n'
          'مع نفس الفاعل الاثنان ممكنان، لكنّ [[um … zu]] أجمل. أمّا مع '
          'فاعلين مختلفين فلا تجوز إلّا [[damit]].',
      phrases: [
        Phrase(
          'Ich erkläre es langsam, damit du es verstehst.',
          'أشرحه ببطء لكي تفهمه أنت.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'السؤال عن الهدف',
      body: '[[Wozu?]] (لأيّ هدف؟)، أو [[Wofür?]] (لأجل ماذا؟):',
      phrases: [
        Phrase(
          'Wozu brauchst du das Buch? – Um die Prüfung vorzubereiten.',
          'لماذا تحتاج إلى الكتاب؟ – لأحضّر الامتحان.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'um … zu أم weil؟',
      body:
          '[[weil]] للسبب (ما كان قبل)، و[[um … zu]] للهدف (ما نريد أن '
          'يكون):\n'
          '[[Ich lerne, weil ich morgen eine Prüfung habe.]]\n'
          '[[Ich lerne, um die Prüfung zu bestehen.]]',
    ),
  ],
  examples: [
    Phrase(
      'Sie spart Geld, um ein Jahr im Ausland zu studieren.',
      'توفّر المال لكي تدرس سنة في الخارج.',
    ),
    Phrase(
      'Ich schreibe alles auf, um nichts zu vergessen.',
      'أكتب كلّ شيء لكي لا أنسى شيئاً.',
    ),
    Phrase(
      'Die Professorin spricht laut, damit alle sie hören.',
      'تتكلّم الأستاذة بصوت عالٍ لكي يسمعها الجميع.',
    ),
    Phrase(
      'Er steht früh auf, um pünktlich anzukommen.',
      'يستيقظ باكراً لكي يصل في الموعد.',
    ),
    Phrase(
      'Mach bitte die Tür zu, damit wir in Ruhe lernen können!',
      'أغلق الباب من فضلك لكي نتمكّن من الدراسة بهدوء!',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich gehe in die Bibliothek, ___ ein Buch auszuleihen.',
      translation: 'أذهب إلى المكتبة لأستعير كتاباً.',
      answer: 'um',
      distractors: ['damit', 'weil'],
      explanation:
          'الفاعل نفسه، وفي الآخر [[auszuleihen]] مع [[zu]]: [[um … zu]].',
    ),
    FillBlankExercise(
      sentence: 'Ich leihe dir mein Buch, ___ du besser lernen kannst.',
      translation: 'أعيرك كتابي لكي تدرس أفضل.',
      answer: 'damit',
      distractors: ['um', 'dass'],
      explanation: 'الفاعل مختلف ([[ich]] و[[du]]): [[damit]].',
    ),
    WordOrderExercise(
      sentence: 'Er lernt viel, um gute Noten zu bekommen.',
      translation: 'يدرس كثيراً ليحصل على درجات جيّدة.',
      explanation: '[[um]] بعد الفاصلة، و[[zu bekommen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sie ruft an, um einen Termin zu machen.',
      distractors: [
        'Sie ruft an, um einen Termin machen.',
        'Sie ruft an, um sie einen Termin zu machen.',
      ],
      optionsAreGerman: true,
      explanation: 'مع [[um]] نحتاج إلى [[zu]] + المصدر، ولا نكرّر الفاعل.',
    ),
    TypingExercise(
      prompt:
          'أكمل السؤال عن الهدف: [[___ brauchst du den Laptop? – Um zu '
          'arbeiten.]]',
      answer: 'Wozu',
      explanation: 'نسأل عن الهدف بـ[[wozu]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Sie fährt nach Bonn, um ihre Eltern ___ besuchen.',
      translation: 'تسافر إلى بون لتزور والديها.',
      answer: 'zu',
      distractors: ['für', 'nach'],
      topic: 'um-zu',
    ),
    FillBlankExercise(
      sentence:
          'Der Dozent schreibt an die Tafel, ___ alle mitschreiben können.',
      translation: 'يكتب المحاضر على السبّورة ليتمكّن الجميع من الكتابة معه.',
      answer: 'damit',
      distractors: ['um', 'obwohl'],
      topic: 'damit',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich bringe dir Tee, damit du gesund wirst.',
      distractors: [
        'Ich bringe dir Tee, um du gesund wirst.',
        'Ich bringe dir Tee, damit gesund zu werden.',
      ],
      optionsAreGerman: true,
      topic: 'um-or-damit',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل (الهدف): [[Er nimmt ein Taxi, ___.]]',
      answer: 'um schneller am Bahnhof zu sein',
      distractors: [
        'damit schneller am Bahnhof zu sein',
        'um er schneller am Bahnhof ist',
      ],
      optionsAreGerman: true,
      topic: 'um-or-damit',
    ),
    WordOrderExercise(
      sentence: 'Wir stehen früh auf, um den Zug zu nehmen.',
      translation: 'نستيقظ باكراً لنأخذ القطار.',
      topic: 'um-zu',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Ich mache einen Kurs, um besser schreiben ___ können.',
      translation: 'أحضر دورة لكي أكتب أفضل.',
      answer: 'zu',
      distractors: ['um', 'und'],
      topic: 'um-zu',
      explanation:
          '[[zu]] تأتي بين الفعل والفعل المساعد: [[schreiben zu können]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er steht um fünf auf, um ___.]]',
      answer: 'früh anzufangen',
      distractors: ['früh zu anfangen', 'früh anfangen'],
      optionsAreGerman: true,
      topic: 'um-zu',
      explanation: 'الفعل المنفصل: [[zu]] بين البادئة والفعل: [[anzufangen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sie lernt Englisch, ___ in London zu arbeiten.]] (لكي)',
      answer: 'um',
      topic: 'um-zu',
      explanation: 'الفاعل نفسه مع [[zu]] + المصدر: [[um]].',
    ),
    WordOrderExercise(
      sentence: 'Ich brauche Ruhe, um mich zu konzentrieren.',
      translation: 'أحتاج إلى الهدوء لأركّز.',
      topic: 'um-zu',
      explanation:
          '[[um]] أوّلاً، ثمّ [[mich]]، و[[zu konzentrieren]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الهدف؟',
      german: 'Lea jobbt am Abend, um ihr Studium zu bezahlen.',
      answer: 'ihr Studium bezahlen',
      distractors: ['am Abend jobben', 'das Studium beenden'],
      optionsAreGerman: true,
      topic: 'um-zu',
      explanation: 'ما بعد [[um … zu]] هو الهدف.',
    ),
    FillBlankExercise(
      sentence: 'Ich schicke dir den Plan, damit du alles ___.',
      translation: 'أرسل إليك الخطّة لكي تعرف كلّ شيء.',
      answer: 'weißt',
      distractors: ['wissen', 'zu wissen'],
      topic: 'damit',
      explanation: 'بعد [[damit]] فعل مصرَّف في الآخر: [[du … weißt]].',
    ),
    FillBlankExercise(
      sentence: 'Die Eltern arbeiten viel, ___ ihre Kinder studieren können.',
      translation: 'يعمل الوالدان كثيراً ليتمكّن أولادهما من الدراسة.',
      answer: 'damit',
      distractors: ['um', 'trotzdem'],
      topic: 'damit',
      explanation: 'فاعلان مختلفان: [[damit]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Sprich lauter, damit ich dich höre!',
      distractors: [
        'Sprich lauter, damit ich höre dich!',
        'Sprich lauter, damit ich dich zu hören!',
      ],
      optionsAreGerman: true,
      topic: 'damit',
      explanation: 'الفعل المصرَّف في آخر جملة [[damit]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir sind leise, ___ das Baby schläft.]] (لكي)',
      answer: 'damit',
      topic: 'damit',
      explanation: 'الفاعل مختلف ([[wir]] و[[das Baby]]): [[damit]].',
    ),
    WordOrderExercise(
      sentence: 'Ich rufe an, damit ihr euch keine Sorgen macht.',
      translation: 'أتّصل لكي لا تقلقوا.',
      topic: 'damit',
      explanation: '[[damit]] ثمّ الفاعل [[ihr]]، والفعل [[macht]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'متى لا يجوز استعمال [[um … zu]]؟',
      answer: 'إذا كان الفاعلان مختلفين',
      distractors: ['إذا كان الفعل منفصلاً', 'إذا كانت الجملة قصيرة'],
      topic: 'um-or-damit',
      explanation: '[[um … zu]] بلا فاعل خاصّ بها، فيجب أن يكون الفاعل نفسه.',
    ),
    FillBlankExercise(
      sentence: 'Ich öffne das Fenster, ___ frische Luft hereinkommt.',
      translation: 'أفتح النافذة ليدخل هواء نقيّ.',
      answer: 'damit',
      distractors: ['um', 'wozu'],
      topic: 'um-or-damit',
      explanation: 'الفاعل الثاني [[frische Luft]]، والفعل مصرَّف: [[damit]].',
    ),
    FillBlankExercise(
      sentence: 'Ich öffne das Fenster, ___ frische Luft zu bekommen.',
      translation: 'أفتح النافذة لأحصل على هواء نقيّ.',
      answer: 'um',
      distractors: ['damit', 'weil'],
      topic: 'um-or-damit',
      explanation: 'هنا [[zu bekommen]] والفاعل نفسه: [[um]].',
    ),
    MultipleChoiceExercise(
      prompt:
          'سبب أم هدف؟ أكمل: [[Ich lerne heute, ___ ich gestern krank '
          'war.]]',
      answer: 'weil',
      distractors: ['damit', 'um'],
      optionsAreGerman: true,
      topic: 'um-or-damit',
      explanation: 'المرض أمس سبب، لا هدف: [[weil]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ سؤال يسأل عن الهدف؟',
      answer: 'Wozu machst du das?',
      distractors: ['Wie machst du das?', 'Wann machst du das?'],
      optionsAreGerman: true,
      topic: 'um-or-damit',
      explanation: '[[wozu]]: لأيّ هدف؟',
    ),
  ],
  words: b1PurposeWords,
);
