import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/a2_house_rules.dart';

const a2HouseRules = Lesson(
  id: 'a2-31-house-rules',
  levelCode: 'A2',
  title: 'نظام البيت والإصلاحات: lassen',
  titleGerman: 'Hausordnung und Reparaturen: lassen',
  sections: [
    ExplanationSection(
      title: 'lassen + المصدر',
      body:
          'مع [[lassen]] شخص آخر يقوم بالعمل لنا، والمصدر في الآخر:\n'
          '[[Ich repariere die Heizung.]] (أصلحها بنفسي)\n'
          '[[Ich lasse die Heizung reparieren.]] (أجعل شخصاً يصلحها)',
    ),
    ExplanationSection(
      title: 'التصريف',
      body: '[[lassen]] يغيّر [[a]] إلى [[ä]] مع [[du]] و[[er]]:',
      phrases: [
        Phrase('ich lasse · du lässt · er/sie lässt', 'المفرد'),
        Phrase('wir lassen · ihr lasst · sie/Sie lassen', 'الجمع'),
        Phrase(
          'Ich habe das Schloss reparieren lassen.',
          'في Perfekt: [[haben]] + مصدران في الآخر',
        ),
      ],
    ),
    ExplanationSection(
      title: 'lassen بمعنى يترك / يسمح',
      body:
          '[[Lass mich bitte schlafen!]] (دعني أنام من فضلك!)\n'
          '[[Ich lasse das Fahrrad im Hof.]] (أترك الدرّاجة في الفناء)\n'
          '[[Lässt du mich mal sehen?]] (هل تدعني أرى؟)',
    ),
  ],
  examples: [
    Phrase('Wir lassen den Klempner kommen.', 'سنستدعي السبّاك.'),
    Phrase(
      'Der Vermieter lässt die Fenster erneuern.',
      'المؤجّر يجعلهم يجدّدون النوافذ.',
    ),
    Phrase(
      'Ich habe meine Haare schneiden lassen.',
      'قصصت شعري (عند الحلّاق).',
    ),
    Phrase(
      'Lässt du dein Auto in der Werkstatt reparieren?',
      'هل تصلح سيّارتك في الورشة؟',
    ),
    Phrase('Lass die Kinder im Hof spielen!', 'دع الأطفال يلعبون في الفناء!'),
  ],
  exercises: [
    FillBlankExercise(
      sentence: 'Ich ___ die Waschmaschine reparieren.',
      translation: 'سأجعل أحداً يصلح الغسّالة.',
      answer: 'lasse',
      distractors: ['lässt', 'lassen'],
      explanation: 'مع [[ich]]: [[lasse]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Er ___ das Schloss austauschen.]]',
      answer: 'lässt',
      distractors: ['lasst', 'lasse'],
      optionsAreGerman: true,
      explanation: 'مع [[er]]: [[lässt]] بـ[[ä]].',
    ),
    FillBlankExercise(
      sentence: 'Wir lassen die Heizung ___.',
      translation: 'نجعلهم يصلحون التدفئة.',
      answer: 'reparieren',
      distractors: ['repariert', 'zu reparieren'],
      explanation: 'بعد [[lassen]] المصدر بلا [[zu]].',
    ),
    WordOrderExercise(
      sentence: 'Ich habe die Klingel reparieren lassen.',
      translation: 'جعلتهم يصلحون الجرس.',
      explanation: 'في Perfekt: [[reparieren lassen]] في الآخر.',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ mich bitte in Ruhe!]] (أمر لـ du)',
      answer: 'Lass',
      explanation: 'الأمر من [[lassen]] لـ[[du]]: [[Lass!]]',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Du ___ dein Fahrrad immer im Hof stehen.',
      translation: 'أنت تترك درّاجتك دائماً في الفناء.',
      answer: 'lässt',
      distractors: ['lasst', 'lasse'],
      topic: 'forms',
    ),
    FillBlankExercise(
      sentence: 'Ihr ___ den Elektriker kommen, oder?',
      translation: 'ستستدعون الكهربائي، أليس كذلك؟',
      answer: 'lasst',
      distractors: ['lässt', 'lassen'],
      topic: 'forms',
    ),
    MultipleChoiceExercise(
      prompt: 'أيّ جملة صحيحة؟',
      answer: 'Ich lasse die Wohnung streichen.',
      distractors: [
        'Ich lasse die Wohnung zu streichen.',
        'Ich lasse die Wohnung gestrichen.',
      ],
      optionsAreGerman: true,
      topic: 'meaning',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Ich lasse meine Haare schneiden.]]؟',
      answer: 'شخص آخر يقصّ شعري',
      distractors: ['أقصّ شعري بنفسي', 'لا أقصّ شعري'],
      topic: 'meaning',
    ),
    WordOrderExercise(
      sentence: 'Wir haben den Wasserhahn reparieren lassen.',
      translation: 'جعلناهم يصلحون الحنفية.',
      topic: 'meaning',
    ),
  ],
  support: [
    // ── التصريف ──
    FillBlankExercise(
      sentence: 'Sie ___ ihr Auto waschen.',
      translation: 'هي تجعلهم يغسلون سيّارتها.',
      answer: 'lässt',
      distractors: ['lasst', 'lassen'],
      topic: 'forms',
      explanation: 'مع [[sie]] (هي): [[lässt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'مع أيّ ضمائر يصير [[lassen]] بـ[[ä]]؟',
      answer: 'مع [[du]] و[[er/sie/es]]',
      distractors: ['مع [[wir]] و[[ihr]]', 'مع كلّ الضمائر'],
      topic: 'forms',
      explanation:
          '[[lassen]] شاذّ في المضارع: [[a → ä]] مع [[du]] و[[er/sie/es]] '
          'فقط: [[du lässt]]، [[er lässt]].',
    ),
    FillBlankExercise(
      sentence: 'Wir ___ die Kinder heute länger spielen.',
      translation: 'ندع الأطفال يلعبون اليوم مدّة أطول.',
      answer: 'lassen',
      distractors: ['lasst', 'lässt'],
      topic: 'forms',
      explanation: 'مع [[wir]]: [[lassen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[___ du die Tür offen?]] (lassen)',
      answer: 'Lässt',
      topic: 'forms',
      explanation: 'مع [[du]]: [[lässt]].',
    ),
    WordOrderExercise(
      sentence: 'Der Hausmeister lässt die Mülltonnen leeren.',
      translation: 'حارس العمارة يجعلهم يفرغون الحاويات.',
      topic: 'forms',
      explanation: '[[er lässt]] + المصدر في الآخر.',
    ),
    FillBlankExercise(
      sentence: 'Ich ___ meinen Schlüssel beim Nachbarn.',
      translation: 'أترك مفتاحي عند الجار.',
      answer: 'lasse',
      distractors: ['lässt', 'lasst'],
      topic: 'forms',
      explanation: 'مع [[ich]]: [[lasse]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أكمل: [[Herr Berg, ___ Sie bitte die Fenster prüfen?]]',
      answer: 'lassen',
      distractors: ['lässt', 'lasst'],
      optionsAreGerman: true,
      topic: 'forms',
      explanation: 'مع [[Sie]]: [[lassen]].',
    ),
    // ── المعنى والمصدر ──
    FillBlankExercise(
      sentence: 'Der Vermieter lässt das Bad ___.',
      translation: 'المؤجّر يجعلهم يجدّدون الحمّام.',
      answer: 'renovieren',
      distractors: ['renoviert', 'zu renovieren'],
      topic: 'meaning',
      explanation: 'بعد [[lassen]] المصدر بلا [[zu]].',
    ),
    MultipleChoiceExercise(
      prompt: 'ما الفرق بين [[Ich putze.]] و[[Ich lasse putzen.]]؟',
      answer: 'في الثانية يقوم شخص آخر بالتنظيف',
      distractors: ['لا فرق', 'الثانية في الماضي'],
      topic: 'meaning',
      explanation: '[[lassen]] + المصدر: العمل يقوم به غيري.',
    ),
    FillBlankExercise(
      sentence: 'Ich habe das Schloss austauschen ___.',
      translation: 'جعلتهم يغيّرون القفل.',
      answer: 'lassen',
      distractors: ['gelassen', 'lässt'],
      topic: 'meaning',
      explanation: 'في Perfekt مع مصدر آخر: [[lassen]] وليس [[gelassen]].',
    ),
    TypingExercise(
      prompt: 'أكمل: [[Wir lassen den Klempner ___.]] (kommen)',
      answer: 'kommen',
      topic: 'meaning',
      explanation: 'المصدر في الآخر: [[kommen]].',
    ),
    WordOrderExercise(
      sentence: 'Lass mich bitte in Ruhe arbeiten!',
      translation: 'دعني أعمل في هدوء من فضلك!',
      topic: 'meaning',
      explanation: '[[lassen]] بمعنى «يدع».',
    ),
    FillBlankExercise(
      sentence: 'Hast du die Heizung schon prüfen ___?',
      translation: 'هل جعلتهم يفحصون التدفئة؟',
      answer: 'lassen',
      distractors: ['gelassen', 'lässt'],
      topic: 'meaning',
      explanation: '[[prüfen lassen]] في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما معنى [[Lass das Licht an!]]؟',
      answer: 'اترك الضوء مُشعَلاً!',
      distractors: ['أطفئ الضوء!', 'أصلح الضوء!'],
      topic: 'meaning',
      explanation: '[[lassen]] بمعنى «يترك».',
    ),
    FillBlankExercise(
      sentence: 'Wir lassen das Dach ___.',
      translation: 'نجعلهم يصلحون السقف.',
      answer: 'reparieren',
      distractors: ['repariert', 'reparierten'],
      topic: 'meaning',
      explanation: 'بعد [[lassen]] المصدر.',
    ),
  ],
  words: a2HouseRulesWords,
);
