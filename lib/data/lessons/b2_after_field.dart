import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../words/b2_after_field.dart';

const b2AfterField = Lesson(
  id: 'b2-38-after-field',
  levelCode: 'B2',
  title: 'ما بعد نهاية الجملة',
  titleGerman: 'Das Nachfeld',
  sections: [
    ExplanationSection(
      title: 'نهاية الجملة',
      body:
          'في الجملة الألمانية جزءان من الفعل. الجزء الثاني هو نهاية '
          'الجملة عادةً. لكن بعض الأجزاء تأتي بعده:',
      phrases: [
        Phrase('Ich habe gestern lange trainiert.', 'تدرّبت أمس طويلاً.'),
      ],
    ),
    ExplanationSection(
      title: 'المقارنة مع als و wie',
      body: 'تأتي بعد الفعل الأخير:',
      phrases: [
        Phrase('Er hat mehr trainiert als ich.', 'تدرّب أكثر منّي.'),
        Phrase(
          'Sie ist so schnell gelaufen wie noch nie.',
          'ركضت بسرعة لم تبلغها من قبل.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'الجمل الفرعية',
      body:
          'الجملة الفرعية والمصدر مع [[zu]] يأتيان بعد الفعل الأخير، فتصير '
          'الجملة أسهل:',
      phrases: [
        Phrase(
          'Er hat gesagt, dass er aufhören will.',
          'قال إنّه يريد التوقّف.',
        ),
        Phrase(
          'Wir haben versucht, das Spiel zu gewinnen.',
          'حاولنا الفوز بالمباراة.',
        ),
      ],
    ),
    ExplanationSection(
      title: 'القوائم وفي الكلام اليومي',
      body:
          'القائمة الطويلة تأتي في الآخر بعد نقطتين أو مع [[und zwar]]. '
          'وفي الكلام اليومي نسمع أيضاً حرف جر بعد الفعل، لكنّنا لا نكتبه '
          'في نص رسمي:',
      phrases: [
        Phrase(
          'Folgendes wird gebraucht: Schuhe, Wasser und ein Handtuch.',
          'المطلوب ما يلي: حذاء وماء ومنشفة.',
        ),
        Phrase(
          'Ich bin gestern angekommen mit dem Zug. (Umgangssprache)',
          'وصلت أمس بالقطار. (عامّي)',
        ),
      ],
    ),
  ],
  examples: [
    Phrase(
      'Unsere Mannschaft hat besser gespielt als der Gegner.',
      'لعب فريقنا أفضل من الخصم.',
    ),
    Phrase(
      'Er ist genauso schnell geschwommen wie sein Bruder.',
      'سبح بنفس سرعة أخيه.',
    ),
    Phrase(
      'Sie hat sich entschieden, an dem Wettbewerb teilzunehmen.',
      'قرّرت أن تشارك في المسابقة.',
    ),
    Phrase(
      'Ich habe den Mann getroffen, der das Rennen gewonnen hat.',
      'قابلت الرجل الذي فاز بالسباق.',
    ),
    Phrase(
      'Wir haben früher aufgehört als geplant.',
      'توقّفنا أبكر من المخطّط.',
    ),
  ],
  exercises: [
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Sie hat schneller gearbeitet als er.',
      distractors: [
        'Sie hat schneller als er gearbeitet hat.',
        'Sie hat als er schneller gearbeitet.',
      ],
      optionsAreGerman: true,
      explanation: 'المقارنة [[als er]] بعد الفعل الأخير.',
    ),
    FillBlankExercise(
      sentence: 'Er hat mehr Tore geschossen ___.',
      translation: 'سجّل أهدافاً أكثر من أخيه.',
      answer: 'als sein Bruder',
      distractors: ['als seinen Bruder', 'wie sein Bruder'],
      explanation:
          'بعد Komparativ نستعمل [[als]]، و[[sein Bruder]] فاعل مثل [[er]].',
    ),
    FillBlankExercise(
      sentence: 'Wir haben beschlossen, morgen ___.',
      translation: 'قرّرنا أن نتدرّب غداً.',
      answer: 'zu trainieren',
      distractors: ['trainieren', 'trainiert'],
      explanation: 'المصدر مع [[zu]] يأتي بعد الفعل الأخير [[beschlossen]].',
    ),
    WordOrderExercise(
      sentence: 'Er hat besser gespielt als sein Gegner.',
      translation: 'لعب أفضل من خصمه.',
      explanation: '[[gespielt]] أولاً، ثم المقارنة [[als sein Gegner]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Sie ist genauso weit gesprungen ___ ihre '
          'Freundin.]]',
      answer: 'wie',
      explanation: 'مع [[genauso]] نستعمل [[wie]].',
    ),
  ],
  quiz: [
    FillBlankExercise(
      sentence: 'Ich habe weniger geschlafen ___ sonst.',
      translation: 'نمت أقلّ من العادة.',
      answer: 'als',
      distractors: ['wie', 'denn als'],
      topic: 'compare',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat versucht, das Tor zu treffen.',
      distractors: [
        'Er hat versucht, das Tor treffen.',
        'Er hat versucht das Tor, zu treffen.',
      ],
      optionsAreGerman: true,
      topic: 'clause',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة عامّية ولا نكتبها في رسالة رسمية؟',
      answer: 'Ich bin gefahren nach Hause.',
      distractors: [
        'Ich bin nach Hause gefahren.',
        'Ich fahre jetzt nach Hause.',
      ],
      optionsAreGerman: true,
      topic: 'register',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Wir haben alles eingepackt: Schuhe, Bälle und Wasser.',
      distractors: [
        'Wir haben alles: Schuhe, Bälle und Wasser eingepackt.',
        'Wir haben eingepackt alles: Schuhe, Bälle und Wasser.',
      ],
      optionsAreGerman: true,
      topic: 'list',
    ),
    FillBlankExercise(
      sentence: 'Sie hat uns erzählt, ___.',
      translation: 'حكت لنا أنّها فازت.',
      answer: 'dass sie gewonnen hat',
      distractors: ['dass sie hat gewonnen', 'dass hat sie gewonnen'],
      topic: 'clause',
    ),
  ],
  support: [
    MultipleChoiceExercise(
      prompt: 'أين تأتي المقارنة مع [[als]] غالباً؟',
      answer: 'nach dem letzten Verb',
      distractors: ['vor dem Subjekt', 'vor dem ersten Verb'],
      optionsAreGerman: true,
      topic: 'compare',
      explanation: 'مثال: [[Er hat mehr gegessen als ich.]]',
    ),
    FillBlankExercise(
      sentence: 'Die Fans haben so laut gesungen ___ noch nie.',
      translation: 'غنّى المشجّعون بصوت أعلى من أي وقت مضى.',
      answer: 'wie',
      distractors: ['als', 'dass'],
      topic: 'compare',
      explanation: 'مع [[so]] نستعمل [[wie]].',
    ),
    WordOrderExercise(
      sentence: 'Du hast mehr geübt als ich.',
      translation: 'تمرّنت أكثر منّي.',
      topic: 'compare',
      explanation: '[[geübt]] ثم المقارنة [[als ich]].',
    ),
    TypingExercise(
      prompt:
          'أكمل بكلمة واحدة: [[Das Spiel hat länger gedauert ___ gedacht.]]',
      answer: 'als',
      topic: 'compare',
      explanation: 'بعد Komparativ: [[länger … als]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich habe gehofft, dass du kommst.',
      distractors: [
        'Ich habe, dass du kommst, gehofft.',
        'Ich habe dass du kommst gehofft.',
      ],
      optionsAreGerman: true,
      topic: 'clause',
      explanation: 'الجملة الفرعية بعد الفعل الأخير أسهل وأوضح.',
    ),
    FillBlankExercise(
      sentence: 'Er hat vergessen, das Licht ___.',
      translation: 'نسي أن يطفئ النور.',
      answer: 'auszumachen',
      distractors: ['ausmachen', 'zu ausmachen'],
      topic: 'clause',
      explanation: 'المصدر مع [[zu]] بعد [[vergessen]]، والفعل منفصل.',
    ),
    WordOrderExercise(
      sentence: 'Sie hat gefragt, ob wir mitspielen.',
      translation: 'سألت هل نلعب معهم.',
      topic: 'clause',
      explanation: 'الجملة الفرعية بعد [[gefragt]].',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Ich habe das Buch gelesen, das du mir gegeben hast.',
      distractors: [
        'Ich habe das Buch, das gelesen du mir gegeben hast.',
        'Ich habe das Buch gelesen, das du hast mir gegeben.',
      ],
      optionsAreGerman: true,
      topic: 'clause',
      explanation: 'الجملة الموصولة بعد [[gelesen]]، وفعلها في الآخر.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة مناسبة لنص رسمي؟',
      answer: 'Wir haben gestern mit dem Trainer gesprochen.',
      distractors: [
        'Wir haben gesprochen gestern mit dem Trainer.',
        'Wir haben gestern gesprochen mit dem Trainer.',
      ],
      optionsAreGerman: true,
      topic: 'register',
      explanation: 'في النص الرسمي يبقى حرف الجر قبل الفعل الأخير.',
    ),
    MultipleChoiceExercise(
      prompt: 'ما أسلوب هذه الجملة؟',
      german: 'Ich habe ihn gesehen im Stadion.',
      answer: 'محكيّ',
      distractors: ['رسمي', 'أدبي'],
      topic: 'register',
      explanation: '[[im Stadion]] بعد الفعل الأخير من الكلام اليومي.',
    ),
    MultipleChoiceExercise(
      prompt: 'حوّل إلى أسلوب رسمي:',
      german: 'Er hat trainiert mit seinem Vater.',
      answer: 'Er hat mit seinem Vater trainiert.',
      distractors: [
        'Er mit seinem Vater hat trainiert.',
        'Er hat mit trainiert seinem Vater.',
      ],
      optionsAreGerman: true,
      topic: 'register',
      explanation: 'حرف الجر مع الاسم يرجع إلى ما قبل الفعل الأخير.',
    ),
    FillBlankExercise(
      sentence: 'Wir brauchen noch drei ___: Bälle, Wasser und eine Pfeife.',
      translation: 'نحتاج إلى ثلاثة أشياء أخرى: كرات وماء وصفّارة.',
      answer: 'Dinge',
      distractors: ['Ding', 'Dingen'],
      topic: 'list',
      explanation: 'القائمة في الآخر بعد نقطتين.',
    ),
    MultipleChoiceExercise(
      prompt: 'أين نضع قائمة طويلة؟',
      answer: 'am Ende des Satzes',
      distractors: ['vor dem Verb', 'am Anfang jedes Satzes'],
      optionsAreGerman: true,
      topic: 'list',
      explanation: 'القائمة في الآخر تسهّل الفهم.',
    ),
    WordOrderExercise(
      sentence: 'Ich mag drei Sportarten: Tennis, Judo und Schwimmen.',
      translation: 'أحبّ ثلاث رياضات: التنس والجودو والسباحة.',
      topic: 'list',
      explanation: 'الجملة أولاً، ثم نقطتان والقائمة.',
    ),
    MultipleChoiceExercise(
      prompt: 'أي جملة صحيحة؟',
      answer: 'Er hat Folgendes gekauft: Milch, Eier und Brot.',
      distractors: [
        'Er hat Folgendes: Milch, Eier und Brot gekauft.',
        'Er hat gekauft: Folgendes Milch, Eier und Brot.',
      ],
      optionsAreGerman: true,
      topic: 'list',
      explanation: 'الجملة تنتهي بالفعل، ثم تأتي القائمة.',
    ),
  ],
  words: b2AfterFieldWords,
);
