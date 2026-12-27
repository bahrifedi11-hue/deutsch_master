import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b1_verbs_prep_acc.dart';

const b1VerbsPrepAcc = Lesson(
  id: 'b1-22-verbs-prep-acc',
  levelCode: 'B1',
  title: 'الحبّ والعلاقات: أفعال مع حرف جرّ (Akkusativ)',
  titleGerman: 'Verben mit Präposition + Akkusativ',
  sections: [
    ExplanationSection(
      title: 'الحرف جزء من الفعل',
      body:
          'أفعال كثيرة يأتي معها حرف جرّ ثابت، ولا يمكن تخمينه من العربية. '
          'نحفظه مع الفعل كأنّهما كلمة واحدة:',
      phrases: [
        Phrase('denken an', 'يفكّر في'),
        Phrase('sich freuen auf', 'يتطلّع إلى (شيء قادم)'),
        Phrase('sich freuen über', 'يفرح بـ (شيء حدث)'),
        Phrase('sich verlieben in', 'يقع في حبّ'),
        Phrase('sich verlassen auf', 'يعتمد على'),
        Phrase('sich kümmern um', 'يعتني بـ'),
        Phrase('sich ärgern über', 'ينزعج من'),
        Phrase('warten auf', 'ينتظر'),
      ],
    ),
    ExplanationSection(
      title: 'الحالة: Akkusativ',
      body:
          'مع هذه الأفعال يأتي الاسم بعد الحرف في Akkusativ:\n'
          '[[Ich denke oft an meinen Freund.]]\n'
          '[[Er hat sich in die neue Kollegin verliebt.]]',
    ),
    ExplanationSection(
      title: 'auf أم über؟',
      body:
          '[[sich freuen auf]] لشيء لم يحدث بعد: [[Ich freue mich auf den '
          'Urlaub.]]\n'
          '[[sich freuen über]] لشيء موجود أو حدث: [[Ich freue mich über '
          'das Geschenk.]]',
    ),
    ExplanationSection(
      title: 'الترتيب',
      body:
          'الحرف مع اسمه مجموعة واحدة، وتأتي غالباً قرب آخر الجملة: [[Wir '
          'kümmern uns heute um die Kinder.]]',
    ),
  ],
  examples: [
    Phrase('Ich denke jeden Tag an meine Familie.', 'أفكّر كلّ يوم في عائلتي.'),
    Phrase('Sie hat sich in ihren Nachbarn verliebt.', 'وقعت في حبّ جارها.'),
    Phrase(
      'Auf meine beste Freundin kann ich mich immer verlassen.',
      'أستطيع دائماً الاعتماد على صديقتي المقرّبة.',
    ),
    Phrase(
      'Wir freuen uns sehr auf die Hochzeit.',
      'نتطلّع كثيراً إلى حفل الزفاف.',
    ),
    Phrase(
      'Er ärgert sich über den langen Streit.',
      'هو منزعج من الشجار الطويل.',
    ),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich freue mich ___ das nächste Wochenende.',
      translation: 'أتطلّع إلى نهاية الأسبوع القادمة.',
      answer: 'auf',
      distractors: ['über', 'an'],
      explanation: 'الشيء لم يحدث بعد، فنقول [[sich freuen auf]].',
    ),
    FillBlankExercise(
      sentence: 'Denkst du noch oft an ___ Ex-Freund?',
      translation: 'هل ما زلت تفكّرين كثيراً في صديقك السابق؟',
      answer: 'deinen',
      distractors: ['deinem', 'dein'],
      explanation: '[[denken an]] + Akkusativ: [[deinen Ex-Freund]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يناسب؟ [[Er kümmert sich ___ seine kranke Frau.]]',
      answer: 'um',
      distractors: ['für', 'auf'],
      optionsAreGerman: true,
      explanation:
          'مع كل فعل حرف جرّ خاصّ به، وهنا: [[sich kümmern um]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Sie wartet seit einer Stunde auf ihren Mann.',
      translation: 'تنتظر زوجها منذ ساعة.',
      explanation: '[[auf ihren Mann]] مجموعة واحدة في آخر الجملة.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich habe mich ___ ihn verliebt.]]',
      answer: 'in',
      explanation: '[[sich verlieben in]] + Akkusativ.',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Kann ich mich ___ dich verlassen?',
      translation: 'هل يمكنني الاعتماد عليك؟',
      answer: 'auf',
      distractors: ['an', 'über'],
      topic: 'preposition',
    ),
    FillBlankExercise(
      sentence: 'Lena ärgert sich über ___ Bruder.',
      translation: 'لينا منزعجة من أخيها.',
      answer: 'ihren',
      distractors: ['ihrem', 'ihr'],
      topic: 'case',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Danke für die Blumen! Ich freue mich sehr ___.]]',
      answer: 'über die Blumen',
      distractors: ['auf die Blumen', 'an die Blumen'],
      optionsAreGerman: true,
      topic: 'auf-ueber',
    ),
    FillBlankExercise(
      sentence: 'Wer kümmert sich heute ___ das Baby?',
      translation: 'من يعتني اليوم بالرضيع؟',
      answer: 'um',
      distractors: ['für', 'an'],
      topic: 'preposition',
    ),
    WordOrderExercise(
      sentence: 'Er denkt immer an den nächsten Tag.',
      translation: 'يفكّر دائماً في اليوم التالي.',
      topic: 'case',
    ),
  ],
  support: [
    FillBlankExercise(
      sentence: 'Wir warten ___ deine Antwort.',
      translation: 'ننتظر جوابك.',
      answer: 'auf',
      distractors: ['für', 'an'],
      topic: 'preposition',
      explanation: '[[warten auf]] + Akkusativ.',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ حرف يأتي مع [[denken]]؟',
      answer: 'an',
      distractors: ['auf', 'um'],
      optionsAreGerman: true,
      topic: 'preposition',
      explanation: '[[denken an]]: يفكّر في.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich ärgere mich ___ das Wetter.]]',
      answer: 'über',
      topic: 'preposition',
      explanation: '[[sich ärgern über]]: ينزعج من.',
    ),
    FillBlankExercise(
      sentence: 'Paul hat sich ___ eine Ärztin verliebt.',
      translation: 'وقع باول في حبّ طبيبة.',
      answer: 'in',
      distractors: ['an', 'auf'],
      topic: 'preposition',
      explanation: '[[sich verlieben in]] + Akkusativ.',
    ),
    WordOrderExercise(
      sentence: 'Du kannst dich immer auf mich verlassen.',
      translation: 'يمكنك الاعتماد عليّ دائماً.',
      topic: 'preposition',
      explanation: '[[auf mich]] قبل المصدر [[verlassen]] الذي يأتي في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich warte auf ___ Bus.',
      translation: 'أنتظر الحافلة.',
      answer: 'den',
      distractors: ['dem', 'der'],
      topic: 'case',
      explanation: '[[warten auf]] + Akkusativ: [[den Bus]].',
    ),
    FillBlankExercise(
      sentence: 'Sie kümmert sich um ___ Vater.',
      translation: 'تعتني بأبيها.',
      answer: 'ihren',
      distractors: ['ihrem', 'ihrer'],
      topic: 'case',
      explanation: '[[sich kümmern um]] + Akkusativ: [[ihren Vater]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Er denkt an seine Frau.',
      distractors: ['Er denkt an seiner Frau.', 'Er denkt seine Frau an.'],
      optionsAreGerman: true,
      topic: 'case',
      explanation: '[[denken an]] + Akkusativ: [[seine Frau]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Ich verlasse mich auf ___.]] (du)',
      answer: 'dich',
      topic: 'case',
      explanation: '[[sich verlassen auf]] + Akkusativ: [[du → dich]].',
    ),
    WordOrderExercise(
      sentence: 'Wir freuen uns über den schönen Brief.',
      translation: 'نحن سعداء بالرسالة الجميلة.',
      topic: 'case',
      explanation: '[[über]] + Akkusativ: [[den schönen Brief]].',
    ),
    MultipleChoiceExercise(
      prompt: 'متى نقول [[sich freuen auf]]؟',
      answer: 'لشيء سيأتي في المستقبل',
      distractors: ['لشيء حدث أمس', 'لشيء أمسكه بيدي الآن'],
      topic: 'auf-ueber',
      explanation: '[[Ich freue mich auf den Sommer.]]: لم يأتِ الصيف بعد.',
    ),
    FillBlankExercise(
      sentence: 'Die Kinder freuen sich ___ ihren Geburtstag nächste Woche.',
      translation: 'يتطلّع الأطفال إلى عيد ميلادهم الأسبوع القادم.',
      answer: 'auf',
      distractors: ['über', 'um'],
      topic: 'auf-ueber',
      explanation: '[[nächste Woche]]: لم يحدث بعد، إذن [[auf]].',
    ),
    FillBlankExercise(
      sentence: 'Sie freute sich ___ den Besuch von gestern.',
      translation: 'فرحت بزيارة أمس.',
      answer: 'über',
      distractors: ['auf', 'in'],
      topic: 'auf-ueber',
      explanation: 'الزيارة حدثت: [[über]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Morgen fahren wir ans Meer. Wir freuen uns ___.]]',
      answer: 'auf die Reise',
      distractors: ['über der Reise', 'an die Reise'],
      optionsAreGerman: true,
      topic: 'auf-ueber',
      explanation: 'الرحلة غداً، إذن [[auf]] + Akkusativ.',
    ),
    TypingExercise(
      prompt:
          'أكمل: [[Ich habe die Prüfung bestanden und freue mich ___ die '
          'gute Note.]]',
      answer: 'über',
      topic: 'auf-ueber',
      explanation: 'الدرجة موجودة الآن: [[sich freuen über]].',
    ),
  ],
  words: b1VerbsPrepAccWords,
);
