import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a1_communication.dart';

const a1Communication = Lesson(
  id: 'a1-29-communication',
  levelCode: 'A1',
  title: 'الهاتف والإنترنت',
  titleGerman: 'Telefon und Internet',
  sections: [
    ExplanationSection(
      title: 'على الهاتف',
      body: 'نقول في المكالمة:',
      phrases: [
        Phrase('Hier ist Sami Nasser.', 'معك سامي ناصر.'),
        Phrase(
          'Kann ich bitte Frau Roth sprechen?',
          'هل يمكن أن أكلّم السيّدة روت؟',
        ),
        Phrase('Einen Moment, bitte.', 'لحظة من فضلك.'),
        Phrase('Sie ist leider nicht da.', 'للأسف هي ليست هنا.'),
        Phrase('Die Leitung ist besetzt.', 'الخطّ مشغول.'),
      ],
    ),
    ExplanationSection(
      title: 'أفعال منفصلة',
      body:
          '[[zurückrufen]] و[[herunterladen]] فعلان منفصلان:\n'
          '[[Ich rufe dich morgen zurück.]] · [[Lade die App herunter!]]\n'
          'وبعد فعل مساعد يبقيان معاً في الآخر: [[Ich kann dich später zurückrufen.]]',
    ),
    ExplanationSection(
      title: 'البريد الإلكتروني',
      body:
          'رسالة لصديق: البداية [[Liebe Sara,]] (لامرأة) أو [[Lieber Tom,]] (لرجل)، '
          'والنهاية [[Viele Grüße]].\n'
          'رسالة رسمية: البداية [[Sehr geehrte Damen und Herren,]] أو '
          '[[Sehr geehrte Frau Roth,]] / [[Sehr geehrter Herr Klein,]]، '
          'والنهاية [[Mit freundlichen Grüßen]].',
    ),
  ],
  examples: [
    Phrase(
      'Hallo, hier ist Mira. Ist Jonas da?',
      'مرحباً، معك ميرا. هل يوناس هنا؟',
    ),
    Phrase(
      'Er ist nicht da. Er ruft dich später zurück.',
      'ليس هنا. سيعاود الاتّصال بك لاحقاً.',
    ),
    Phrase(
      'Mein Akku ist leer. Hast du ein Ladegerät?',
      'بطاريتي فارغة. هل عندك شاحن؟',
    ),
    Phrase('Ich kann dich nicht erreichen.', 'لا أستطيع الاتّصال بك.'),
    Phrase(
      'Bitte speichern Sie die Datei und drucken Sie sie.',
      'احفظ الملفّ واطبعه من فضلك.',
    ),
    Phrase(
      'Sehr geehrte Frau Roth, vielen Dank für Ihre Nachricht.',
      'السيّدة روت المحترمة، شكراً جزيلاً على رسالتك.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'تتّصل وتريد أن تكلّم السيّد كلاين. ماذا تقول؟',
      answer: 'Kann ich bitte Herrn Klein sprechen?',
      distractors: ['Bin ich Herr Klein?', 'Herr Klein ist leider nicht da.'],
      optionsAreGerman: true,
      explanation:
          'نطلب بأدب بـ[[Kann ich bitte …?]]، والمصدر [[sprechen]] في آخر '
          'الجملة: [[Kann ich bitte … sprechen?]]',
    ),
    FillBlankExercise(
      sentence: 'Ich rufe Sie morgen ___.',
      translation: 'سأعاود الاتّصال بك غداً.',
      answer: 'zurück',
      distractors: ['an', 'herunter'],
      explanation: '[[zurückrufen]]: السابقة [[zurück]] في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Lade die App herunter!',
      translation: 'حمّل التطبيق!',
      explanation: 'الأمر من [[herunterladen]]: [[Lade … herunter!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'تكتب رسالة رسمية إلى شركة لا تعرف فيها أحداً. كيف تبدأ؟',
      answer: 'Sehr geehrte Damen und Herren,',
      distractors: ['Liebe Sara,', 'Hallo Leute,'],
      optionsAreGerman: true,
      explanation: 'البداية الرسمية: [[Sehr geehrte Damen und Herren,]]',
    ),
    FillBlankExercise(
      sentence: 'Mit freundlichen ___',
      translation: 'مع أطيب التحيّات',
      answer: 'Grüßen',
      distractors: ['Gruß', 'Grüße'],
      explanation: 'النهاية الرسمية: [[Mit freundlichen Grüßen]].',
    ),
  ],
  quiz: [
    MultipleChoiceExercise(
      prompt: 'السكرتيرة تقول إنّ المدير غير موجود. ماذا تقول؟',
      answer: 'Er ist leider nicht da.',
      distractors: ['Einen Moment, bitte.', 'Hier ist der Chef.'],
      optionsAreGerman: true,
      topic: 'phone',
    ),
    FillBlankExercise(
      sentence: 'Einen ___, bitte. Ich verbinde.',
      translation: 'لحظة من فضلك. سأحوّلك.',
      answer: 'Moment',
      distractors: ['Anruf', 'Akku'],
      topic: 'phone',
    ),
    FillBlankExercise(
      sentence: 'Kannst du mich heute Abend ___?',
      translation: 'هل تستطيع أن تعاود الاتّصال بي الليلة؟',
      answer: 'zurückrufen',
      distractors: ['rufen zurück', 'zurückrufst'],
      topic: 'separable',
    ),
    FillBlankExercise(
      sentence: 'Ich lade die Datei ___.',
      translation: 'أحمّل الملفّ.',
      answer: 'herunter',
      distractors: ['zurück', 'an'],
      topic: 'separable',
    ),
    MultipleChoiceExercise(
      prompt: 'تكتب لصديقتك لينا. كيف تبدأ؟',
      answer: 'Liebe Lina,',
      distractors: ['Sehr geehrte Lina,', 'Mit freundlichen Grüßen, Lina'],
      optionsAreGerman: true,
      topic: 'email',
    ),
  ],
  support: [
    // ── على الهاتف ──
    FillBlankExercise(
      sentence: '___ ist Karim Saleh.',
      translation: 'معك كريم صالح.',
      answer: 'Hier',
      distractors: ['Da', 'Ich'],
      topic: 'phone',
      explanation: 'على الهاتف: [[Hier ist …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Die Leitung ist besetzt.]]؟',
      answer: 'الخطّ مشغول.',
      distractors: ['البطارية فارغة.', 'الإنترنت بطيء.'],
      topic: 'phone',
      explanation: '[[besetzt]] = مشغول.',
    ),
    WordOrderExercise(
      sentence: 'Kann ich bitte Frau Roth sprechen?',
      translation: 'هل يمكن أن أكلّم السيّدة روت؟',
      topic: 'phone',
      explanation: '[[Kann]] أولاً، و[[sprechen]] في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Sie ist leider nicht ___.',
      translation: 'للأسف هي ليست هنا.',
      answer: 'da',
      distractors: ['hier ist', 'besetzt'],
      topic: 'phone',
      explanation: '[[nicht da]] = غير موجود.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Einen ___, bitte.]] (لحظة)',
      answer: 'Moment',
      topic: 'phone',
      explanation:
          'المدّة تأتي في Akkusativ. [[der Moment]] مذكّر، فتصير [[ein]] ← '
          '[[einen]]: [[Einen Moment, bitte.]]',
    ),
    // ── الأفعال المنفصلة ──
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er ruft mich später zurück.',
      distractors: [
        'Er zurückruft mich später.',
        'Er ruft zurück mich später.',
      ],
      optionsAreGerman: true,
      topic: 'separable',
      explanation: 'السابقة [[zurück]] في آخر الجملة.',
    ),
    WordOrderExercise(
      sentence: 'Ich muss die App herunterladen.',
      translation: 'يجب أن أحمّل التطبيق.',
      topic: 'separable',
      explanation: 'بعد [[muss]] الفعل كاملاً في الآخر: [[herunterladen]].',
    ),
    FillBlankExercise(
      sentence: 'Bitte ___ Sie mich zurück!',
      translation: 'عاود الاتّصال بي من فضلك!',
      answer: 'rufen',
      distractors: ['zurückrufen', 'ruft'],
      topic: 'separable',
      explanation: 'الأمر: [[Rufen Sie … zurück!]]',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Lade das Foto ___!]] (حمّل)',
      answer: 'herunter',
      topic: 'separable',
      explanation:
          'الأمر من الفعل المنفصل [[herunterladen]]: الجذر أولاً، والسابقة في '
          'الآخر: [[Lade … herunter!]]',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[zurückrufen]]؟',
      answer: 'يعاود الاتّصال',
      distractors: ['يحذف رسالة', 'يرسل رسالة'],
      topic: 'separable',
      explanation: '[[zurück]] = رجوعاً، و[[rufen]] = ينادي.',
    ),
    // ── البريد الإلكتروني ──
    FillBlankExercise(
      sentence: '___ Tom,',
      translation: 'عزيزي توم،',
      answer: 'Lieber',
      distractors: ['Liebe', 'Lieben'],
      topic: 'email',
      explanation: 'لرجل: [[Lieber]]، ولامرأة: [[Liebe]].',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تنهي رسالة لصديق؟',
      answer: 'Viele Grüße',
      distractors: ['Sehr geehrte Damen und Herren', 'Guten Appetit'],
      optionsAreGerman: true,
      topic: 'email',
      explanation: 'نهاية غير رسمية: [[Viele Grüße]].',
    ),
    FillBlankExercise(
      sentence: 'Sehr ___ Herr Klein,',
      translation: 'السيّد كلاين المحترم،',
      answer: 'geehrter',
      distractors: ['geehrte', 'lieber'],
      topic: 'email',
      explanation: 'لرجل: [[Sehr geehrter Herr …]]',
    ),
    MultipleChoiceExercise(
      prompt: 'كيف تنهي رسالة رسمية؟',
      answer: 'Mit freundlichen Grüßen',
      distractors: ['Bis bald!', 'Tschüss!'],
      optionsAreGerman: true,
      topic: 'email',
      explanation: 'النهاية الرسمية: [[Mit freundlichen Grüßen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Sehr geehrte Damen und ___,]]',
      answer: 'Herren',
      topic: 'email',
      explanation:
          'نبدأ رسالة رسمية بـ[[Sehr geehrte …]]. [[Damen und Herren]] جمع، '
          'والصفة في الجمع بـ[[-e]]: [[geehrte]].',
    ),
  ],
  words: a1CommunicationWords,
);
