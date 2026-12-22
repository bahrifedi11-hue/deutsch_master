import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_modal_clauses.dart';

const b2ModalClauses = Lesson(
  id: 'b2-45-modal-clauses',
  levelCode: 'B2',
  title: 'الوسيلة والنتيجة: dadurch, dass و indem و ohne dass',
  titleGerman: 'Modalsätze',
  sections: [
    ExplanationSection(
      title: 'الوسيلة: كيف؟',
      body: '[[indem]] و[[dadurch, dass]] بالمعنى نفسه، والفعل في الآخر:',
      phrases: [
        Phrase(
          'Man bleibt gesund, indem man viel Gemüse isst.',
          'يبقى المرء بصحّة جيّدة بأكل خضار كثيرة.',
        ),
        Phrase(
          'Man bleibt dadurch gesund, dass man viel Gemüse isst.',
          'يبقى المرء بصحّة جيّدة بأكل خضار كثيرة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الصيغة الاسمية: durch',
      body: '[[durch]] + Akkusativ:',
      phrases: [
        Phrase(
          'Durch regelmäßiges Üben lernt man schneller.',
          'يتعلّم المرء أسرع بالتمرّن المنتظم.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'ohne dass و anstatt dass',
      body:
          'إذا كان الفاعل مختلفاً في الجملتين. وإذا كان واحداً نستعمل '
          '[[ohne … zu]] و[[anstatt … zu]]:',
      phrases: [
        Phrase('Er ging, ohne dass ich es merkte.', 'ذهب بلا أن ألاحظ ذلك.'),
        Phrase(
          'Er ging, ohne sich zu verabschieden.',
          'ذهب بلا أن يودّع أحداً.',
        ),
        Phrase(
          'Anstatt dass er mir hilft, sieht er fern.',
          'يشاهد التلفاز بدلاً من أن يساعدني.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الدرجة والنتيجة: so / derart …, dass',
      body: '[[derart]] أقوى وأكثر رسمية من [[so]]:',
      phrases: [
        Phrase(
          'Das Essen war derart salzig, dass niemand es aß.',
          'كان الطعام مالحاً إلى درجة أنّ أحداً لم يأكله.',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Sie spart Geld, indem sie selbst kocht.',
      'توفّر المال بأن تطبخ بنفسها.',
    ),
    Phrase(
      'Dadurch, dass die Milch gekühlt wird, bleibt sie länger frisch.',
      'يبقى الحليب طازجاً مدّة أطول لأنّه يُبرَّد.',
    ),
    Phrase(
      'Die Firma änderte das Rezept, ohne dass die Kunden es wussten.',
      'غيّرت الشركة الوصفة بلا علم الزبائن.',
    ),
    Phrase(
      'Durch Kochen werden viele Bakterien zerstört.',
      'تُقتل بكتيريا كثيرة بالطبخ.',
    ),
    Phrase(
      'Er hatte so großen Hunger, dass er drei Teller aß.',
      'كان جائعاً إلى درجة أنّه أكل ثلاثة أطباق.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Man kann Energie sparen, ___ man das Licht ausmacht.',
      translation: 'يمكن توفير الطاقة بإطفاء النور.',
      answer: 'indem',
      distractors: ['ohne dass', 'damit'],
      explanation: 'نقول كيف نفعل الشيء: [[indem]].',
    ),
    FillBlankExercise(
      sentence: 'Sie verließ das Haus, ___ jemand sie sah.',
      translation: 'غادرت البيت بلا أن يراها أحد.',
      answer: 'ohne dass',
      distractors: ['ohne zu', 'indem'],
      explanation: 'الفاعل مختلف ([[sie]] و[[jemand]]): [[ohne dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب اسمي:',
      german: 'indem man regelmäßig trainiert',
      answer: 'durch regelmäßiges Training',
      distractors: [
        'ohne regelmäßiges Training',
        'trotz regelmäßigem Training',
      ],
      optionsAreGerman: true,
      explanation: 'الوسيلة باسم: [[durch]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Er lernt Deutsch, indem er viel liest.',
      translation: 'يتعلّم الألمانية بالقراءة الكثيرة.',
      explanation: 'الفعل [[liest]] في آخر جملة [[indem]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Der Film war ___ langweilig, dass ich '
          'einschlief.]] (كلمة رسمية أقوى من so)',
      answer: 'derart',
      explanation: '[[derart …, dass]]: إلى درجة أنّ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Er wurde reich, ___ er Häuser verkaufte.',
      translation: 'صار غنيّاً ببيع البيوت.',
      answer: 'indem',
      distractors: ['ohne dass', 'damit'],
      topic: 'means',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er weckte mich, indem er laut sang.',
      answer: 'Er weckte mich dadurch, dass er laut sang.',
      distractors: [
        'Er weckte mich, ohne laut zu singen.',
        'Er weckte mich, damit ich laut singe.',
      ],
      optionsAreGerman: true,
      topic: 'means',
    ),
    FillBlankExercise(
      sentence: 'Das Kind spielt mit dem Handy, ___ die Eltern es merken.',
      translation: 'يلعب الطفل بالهاتف بلا أن ينتبه الوالدان.',
      answer: 'ohne dass',
      distractors: ['ohne zu', 'um'],
      topic: 'without',
    ),
    FillBlankExercise(
      sentence: 'Es war so kalt, ___ der See zufror.',
      translation: 'كان الجوّ بارداً إلى درجة أنّ البحيرة تجمّدت.',
      answer: 'dass',
      distractors: ['als', 'indem'],
      topic: 'degree',
    ),
    WordOrderExercise(
      sentence: 'Durch viel Übung wurde sie besser.',
      translation: 'تحسّنت بكثرة التمرين.',
      topic: 'durch',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Man macht den Salat besser, ___ man etwas Zitrone dazugibt.',
      translation: 'تصير السلطة أفضل بإضافة قليل من الليمون.',
      answer: 'indem',
      distractors: ['anstatt dass', 'bevor'],
      topic: 'means',
      explanation: 'الطريقة: [[indem]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sie half ihm ___, dass sie ihm Geld gab.]] '
          '(بأن)',
      answer: 'dadurch',
      topic: 'means',
      explanation: 'الصيغة: [[dadurch, dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er bleibt fit, indem er schwimmt.',
      distractors: [
        'Er bleibt fit, indem er zu schwimmen.',
        'Er bleibt fit, indem schwimmt er.',
      ],
      optionsAreGerman: true,
      topic: 'means',
      explanation: 'بعد [[indem]] الفاعل، والفعل المصرَّف في الآخر.',
    ),
    WordOrderExercise(
      sentence: 'Sie beruhigt das Kind, indem sie singt.',
      translation: 'تهدّئ الطفل بالغناء.',
      topic: 'means',
      explanation: 'الجملة الرئيسية، ثم [[indem]] والفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Das Brot wird ___ Hefe locker.',
      translation: 'يصير الخبز طريّاً بالخميرة.',
      answer: 'durch',
      distractors: ['indem', 'ohne dass'],
      topic: 'durch',
      explanation: 'بعدها اسم لا جملة: [[durch]].',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى جملة:',
      german: 'durch langsames Essen',
      answer: 'indem man langsam isst',
      distractors: ['ohne dass man langsam isst', 'bevor man langsam isst'],
      optionsAreGerman: true,
      topic: 'durch',
      explanation: '[[durch]] + اسم = [[indem]] + جملة.',
    ),
    TypingExercise(
      prompt: 'أكمل بحرف جر: [[Man lernt Kochen nur ___ Kochen.]] (الوسيلة)',
      answer: 'durch',
      topic: 'durch',
      explanation: 'الوسيلة مع اسم: [[durch]].',
    ),
    FillBlankExercise(
      sentence: 'Er fuhr weg, ohne dass wir ___.',
      translation: 'رحل بلا أن نودّعه.',
      answer: 'uns verabschiedeten',
      distractors: ['uns zu verabschieden', 'verabschieden uns'],
      topic: 'without',
      explanation: 'بعد [[ohne dass]] فاعل وفعل مصرَّف في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'الفاعل واحد. أي صيغة أبسط؟',
      german: 'Sie ging, ___',
      answer: 'ohne etwas zu sagen.',
      distractors: ['ohne dass sie zu sagen etwas.', 'ohne etwas sagen.'],
      optionsAreGerman: true,
      topic: 'without',
      explanation: 'إذا كان الفاعل واحداً: [[ohne … zu]].',
    ),
    FillBlankExercise(
      sentence: '___ dass er arbeitet, schläft er den ganzen Tag.',
      translation: 'ينام طول النهار بدلاً من أن يعمل.',
      answer: 'Anstatt',
      distractors: ['Indem', 'Durch'],
      topic: 'without',
      explanation: '[[anstatt dass]] = بدلاً من أن.',
    ),
    WordOrderExercise(
      sentence: 'Er kam herein, ohne dass jemand klingelte.',
      translation: 'دخل بلا أن يرنّ أحد الجرس.',
      topic: 'without',
      explanation: '[[ohne dass]] ثم الفاعل، والفعل في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Die Suppe war ___ heiß, dass er sich verbrannte.',
      translation: 'كان الحساء ساخناً إلى درجة أنّه احترق به.',
      answer: 'derart',
      distractors: ['sehr', 'zu'],
      topic: 'degree',
      explanation: 'مع [[dass]] للنتيجة: [[derart]] أو [[so]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة لها المعنى نفسه؟',
      german: 'Er war derart müde, dass er sofort einschlief.',
      answer: 'Er war so müde, dass er sofort einschlief.',
      distractors: [
        'Er war müde, ohne dass er einschlief.',
        'Er war nicht müde und schlief nicht ein.',
      ],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: 'المعنى نفسه: [[derart … dass]] = [[so … dass]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة من حرفين: [[Es war ___ laut, dass ich nichts '
          'verstand.]]',
      answer: 'so',
      topic: 'degree',
      explanation: 'الدرجة ثم النتيجة: [[so … dass]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Der Kuchen war so süß, dass ich ihn nicht aß.',
      distractors: [
        'Der Kuchen war so süß, dass ich nicht aß ihn.',
        'Der Kuchen war sehr süß, dass ich ihn nicht aß.',
      ],
      optionsAreGerman: true,
      topic: 'degree',
      explanation: '[[so]] مع [[dass]]، والفعل في الآخر.',
    ),
  ],
  words: b2ModalClausesWords,
);
