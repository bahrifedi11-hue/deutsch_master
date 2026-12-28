import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_b2_1_daily.dart';

/// الكتابة B2، الجزء 1 (الشكل في `docs/schreiben_plan.md`).
const schreibenB2Part1 = WritingPart(
  id: 'schreiben-b2-1',
  levelCode: 'B2',
  number: 1,
  kind: WritingKind.post,
  minWords: 150,
  maxWords: 150,
  minutes: 50,
  opening: [
    Phrase(
      'In letzter Zeit wird viel darüber diskutiert, ob …',
      'يكثر النقاش في الفترة الأخيرة حول…',
    ),
    Phrase(
      'Dieses Thema betrifft fast jeden von uns.',
      'هذا الموضوع يخصّ كل واحد منّا تقريباً.',
    ),
    Phrase(
      'Im Folgenden möchte ich meinen Standpunkt erläutern.',
      'أودّ فيما يلي أن أوضّح موقفي.',
    ),
  ],
  body: [
    Phrase('Ich bin davon überzeugt, dass …', 'أنا مقتنع بأن…'),
    Phrase(
      'Ein wichtiger Grund dafür ist, dass …',
      'من الأسباب المهمّة لذلك أن…',
    ),
    Phrase('Hinzu kommt, dass …', 'يُضاف إلى ذلك أن…'),
    Phrase('Im Vergleich dazu …', 'بالمقارنة مع ذلك…'),
  ],
  closing: [
    Phrase(
      'Alles in allem überwiegen für mich die Vorteile.',
      'بوجه عام المزايا عندي أكثر من العيوب.',
    ),
    Phrase(
      'Aus diesen Gründen spreche ich mich für … aus.',
      'لهذه الأسباب أؤيّد…',
    ),
    Phrase(
      'Mich würde interessieren, welche Erfahrungen ihr gemacht habt.',
      'يهمّني أن أعرف تجاربكم.',
    ),
  ],
  checklist: [
    'كتبت حوالي 150 كلمة وعالجت النقاط الأربع كلها.',
    'كل نقطة في فقرة، ولكل فقرة فكرة واضحة.',
    'ربطت الفقرات بروابط متنوّعة مثل [[hinzu kommt]] و[[dagegen]] و[[aus diesem Grund]].',
    'لم أكرّر الكلمة نفسها كثيراً، وبحثت عن مرادفات.',
    'راجعت مكان الفعل وأواخر الصفات.',
  ],
  orderRule: 'الترتيب: المقدّمة، ثم النقاط بترتيب المهمّة، كل نقطة في فقرة، ثم الخلاصة.',
  units: [
    WritingUnit(
      id: 'schreiben-b2-1-01',
      titleGerman: 'Die Vier-Tage-Woche',
      title: 'أسبوع العمل من أربعة أيام',
      situation: Phrase(
        'Sie schreiben einen Forumsbeitrag zur Vier-Tage-Woche.',
        'تكتب مشاركة في منتدى عن أسبوع العمل من أربعة أيام.',
      ),
      points: [
        Phrase(
          'Äußern Sie Ihre Meinung zur Vier-Tage-Woche.',
          'قل رأيك في أسبوع العمل من أربعة أيام.',
        ),
        Phrase(
          'Nennen Sie Gründe, warum viele Beschäftigte sie sich wünschen.',
          'اذكر أسباباً تجعل كثيراً من الموظّفين يتمنّونه.',
        ),
        Phrase(
          'Nennen Sie Berufe, in denen sie schwierig ist.',
          'اذكر مهناً يصعب فيها ذلك.',
        ),
        Phrase('Schlagen Sie eine andere Lösung vor.', 'اقترح حلّاً آخر.'),
      ],
      model: [
        'In letzter Zeit wird viel darüber diskutiert, ob vier Arbeitstage pro Woche genug sind.',
        'Ich halte die Idee grundsätzlich für sinnvoll. Wer ausgeruht ist, arbeitet meiner Erfahrung nach konzentrierter und macht weniger Fehler.',
        'Viele Beschäftigte wünschen sich die kürzere Woche vor allem, um mehr Zeit für ihre Familie zu haben. Hinzu kommt, dass sie an ihrem freien Tag Arzttermine oder den Einkauf erledigen können und das Wochenende wirklich zur Erholung nutzen.',
        'Allerdings lässt sich das Modell nicht überall leicht einführen. In Krankenhäusern, in der Pflege oder im Restaurant müssen jeden Tag Menschen arbeiten. Dort fehlt schon heute Personal, sodass die Kollegen noch mehr leisten müssten.',
        'Eine Alternative wären deshalb flexible Arbeitszeiten: Jeder Betrieb vereinbart mit seinen Angestellten, wann sie anfangen und wie sie ihre Stunden verteilen. Davon könnten auch Pflegekräfte profitieren, wenn sie ihre Schichten rechtzeitig mitplanen dürfen.',
        'Alles in allem überwiegen für mich die Vorteile, solange niemand dazu gezwungen wird. Welche Erfahrungen habt ihr gemacht?',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تصلح مقدّمة لمشاركة في منتدى؟',
          answer: 'Über dieses Thema wird zurzeit viel gesprochen.',
          distractors: [
            'Aus all diesen Gründen lehne ich das ab.',
            'Hinzu kommt, dass es teuer ist.',
            'Zusammenfassend lässt sich sagen, dass …',
          ],
          optionsAreGerman: true,
          explanation: 'المقدّمة تعرض الموضوع. [[Hinzu kommt]] تضيف حجّة، و[[Zusammenfassend]] و[[Aus all diesen Gründen]] للخلاصة.',
        ),
      ],
      message: 'Viele Eltern arbeiten in Teilzeit, ___ mehr Zeit für ihre Kinder zu haben. Das Gehalt ist dann ___ niedriger. ___ des geringeren Einkommens sind viele mit dieser Lösung zufrieden.',
      gaps: [
        WritingGap(
          answer: 'um',
          distractors: ['damit', 'ohne'],
          explanation: '[[um … zu]] للهدف عندما يكون الفاعل نفسه في الجملتين.',
        ),
        WritingGap(
          answer: 'allerdings',
          distractors: ['sondern', 'weder'],
          explanation: '[[allerdings]] تقيّد الفكرة السابقة وتأتي داخل الجملة. [[sondern]] تحتاج إلى نفي قبلها.',
        ),
        WritingGap(
          answer: 'Trotz',
          distractors: ['Obwohl', 'Wegen'],
          explanation: 'قبل اسم في [[Genitiv]] نستعمل [[trotz]] للتعارض؛ [[obwohl]] تحتاج إلى جملة.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b2-1-02',
      titleGerman: 'Einkaufen im Internet',
      title: 'التسوّق عبر الإنترنت',
      situation: Phrase(
        'Sie schreiben einen Forumsbeitrag zum Einkaufen im Internet.',
        'تكتب مشاركة في منتدى عن التسوّق عبر الإنترنت.',
      ),
      points: [
        Phrase(
          'Äußern Sie Ihre Meinung zum Einkaufen im Internet.',
          'قل رأيك في التسوّق عبر الإنترنت.',
        ),
        Phrase(
          'Nennen Sie Gründe, warum so viele Menschen online einkaufen.',
          'اذكر أسباباً تجعل كثيراً من الناس يتسوّقون عبر الإنترنت.',
        ),
        Phrase(
          'Nennen Sie Folgen für die Geschäfte in der Stadt.',
          'اذكر النتائج على متاجر المدينة.',
        ),
        Phrase(
          'Schlagen Sie vor, wie man die Geschäfte unterstützen kann.',
          'اقترح كيف يمكن دعم المتاجر.',
        ),
      ],
      model: [
        'Ob Kleidung, Bücher oder Möbel: Heute kann man fast alles im Internet bestellen.',
        'Ich selbst nutze diese Möglichkeit nur selten, weil ich Dinge gern anfasse, bevor ich sie kaufe.',
        'Trotzdem verstehe ich, warum so viele Menschen online einkaufen. Man vergleicht in wenigen Minuten die Preise, muss nirgends Schlange stehen und kann auch nachts bestellen. Für Menschen, die auf dem Land wohnen oder krank sind, ist das eine große Hilfe.',
        'Für die Geschäfte in der Stadt hat dieser Trend jedoch ernste Folgen. Immer mehr kleine Läden müssen schließen, wodurch Arbeitsplätze verloren gehen. Gleichzeitig wirken manche Straßen leer und unattraktiv.',
        'Dagegen lässt sich etwas tun: Die Städte könnten die Mieten für kleine Läden senken und regelmäßig Märkte organisieren. Außerdem sollten die Händler das anbieten, was im Netz fehlt, nämlich eine persönliche Beratung.',
        'Letztlich entscheiden wir Kunden mit jedem Einkauf selbst, wie unsere Innenstadt in zehn Jahren aussieht. Wie seht ihr das?',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تذكر نتيجة؟',
          answer:
              'Viele Läden schließen, wodurch Arbeitsplätze verloren gehen.',
          distractors: [
            'Viele Läden schließen, weil die Mieten hoch sind.',
            'Viele Läden schließen, obwohl sie Kunden haben.',
            'Viele Läden schließen, bevor es dunkel wird.',
          ],
          optionsAreGerman: true,
          explanation: '[[wodurch]] تربط الجملة بنتيجتها. [[weil]] للسبب، و[[obwohl]] للتعارض، و[[bevor]] للوقت.',
        ),
      ],
      message: 'Bestellte Waren kann man meist kostenlos zurückschicken, ___ viele Kunden mehrere Größen bestellen. Das belastet die Umwelt, ___ sich nur wenige bewusst sind. Je mehr Pakete unterwegs sind, ___ stärker wird der Verkehr.',
      gaps: [
        WritingGap(
          answer: 'sodass',
          distractors: ['damit', 'ohne dass'],
          explanation: '[[sodass]] نتيجة تحدث فعلاً؛ [[damit]] هدف مقصود.',
        ),
        WritingGap(
          answer: 'dessen',
          distractors: ['dem', 'was'],
          explanation: '[[sich bewusst sein]] مع [[Genitiv]]: [[dessen sich … bewusst sind]].',
        ),
        WritingGap(
          answer: 'desto',
          distractors: ['als', 'wie'],
          explanation: '[[je … desto]]: مقارنتان تتغيّران معاً.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b2-1-03',
      titleGerman: 'Freiwillige Arbeit',
      title: 'العمل التطوّعي',
      situation: Phrase(
        'Sie schreiben einen Forumsbeitrag zum Thema „Freiwillige Arbeit nach der Schule“.',
        'تكتب مشاركة في منتدى عن العمل التطوّعي بعد المدرسة.',
      ),
      points: [
        Phrase(
          'Äußern Sie Ihre Meinung zu einem freiwilligen Jahr nach der Schule.',
          'قل رأيك في سنة تطوّع بعد المدرسة.',
        ),
        Phrase(
          'Nennen Sie Gründe, warum sich junge Menschen dafür entscheiden.',
          'اذكر أسباباً تجعل الشباب يختارون ذلك.',
        ),
        Phrase('Nennen Sie mögliche Schwierigkeiten.', 'اذكر صعوبات ممكنة.'),
        Phrase(
          'Schlagen Sie vor, wie man mehr junge Menschen gewinnen kann.',
          'اقترح كيف يمكن جذب شباب أكثر.',
        ),
      ],
      model: [
        'Nach der Schule wissen viele Jugendliche nicht, welchen Beruf sie lernen sollen.',
        'Ein freiwilliges Jahr, zum Beispiel in einem Kindergarten oder Altenheim, halte ich in dieser Situation für eine ausgezeichnete Möglichkeit.',
        'Die Gründe für diese Entscheidung sind verschieden. Manche möchten etwas Sinnvolles tun und anderen helfen. Andere wollen einen Beruf aus der Nähe kennenlernen, bevor sie eine Ausbildung beginnen. Mein Bruder hat dabei sogar gemerkt, dass er Krankenpfleger werden will.',
        'Natürlich gibt es auch Schwierigkeiten: Man bekommt nur ein kleines Taschengeld, das für eine eigene Wohnung nicht reicht. Zudem ist der Umgang mit kranken Menschen für Achtzehnjährige oft belastend.',
        'Um mehr junge Leute zu gewinnen, sollte der Staat das Taschengeld erhöhen und die Fahrkarten bezahlen. Sinnvoll wäre es auch, wenn Universitäten das Jahr bei der Bewerbung berücksichtigen würden.',
        'Aus diesen Gründen spreche ich mich klar für ein solches Jahr aus, aber es muss freiwillig bleiben.',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تذكر صعوبة ممكنة؟',
          answer: 'Problematisch ist dabei die geringe Bezahlung.',
          distractors: [
            'Besonders positiv ist die gute Betreuung.',
            'Dafür spricht vor allem die Erfahrung.',
            'Vorteilhaft ist auch der Kontakt zu anderen.',
          ],
          optionsAreGerman: true,
          explanation: '[[problematisch]] تقدّم صعوبة، أمّا [[positiv]] و[[dafür spricht]] و[[vorteilhaft]] فتقدّم مزايا.',
        ),
      ],
      message: 'Ich engagiere mich seit Jahren in einem Tierheim, ___ mir viel Freude macht. Die Tiere müssen auch am Wochenende gefüttert ___. Anstatt nur zu klagen, ___ mehr Menschen selbst mithelfen.',
      gaps: [
        WritingGap(
          answer: 'was',
          distractors: ['das', 'welches'],
          explanation: 'عندما يعود الضمير على الجملة كلها نستعمل [[was]].',
        ),
        WritingGap(
          answer: 'werden',
          distractors: ['worden', 'sein'],
          explanation:
              'المبني للمجهول مع فعل مساعد: [[müssen … gefüttert werden]].',
        ),
        WritingGap(
          answer: 'sollten',
          distractors: ['sollen hätten', 'gesollt'],
          explanation: 'النصيحة بـ[[Konjunktiv II]]: [[sollten]]، والفعل بعد جملة [[anstatt … zu]] مباشرة.',
        ),
      ],
    ),
    ...schreibenB2Part1Daily,
  ],
);
