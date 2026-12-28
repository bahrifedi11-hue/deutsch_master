import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_c1_2_daily.dart';

/// الكتابة C1، الجزء 2 (الشكل في `docs/schreiben_plan.md`).
const schreibenC1Part2 = WritingPart(
  id: 'schreiben-c1-2',
  levelCode: 'C1',
  number: 2,
  kind: WritingKind.message,
  minWords: 120,
  maxWords: 120,
  minutes: 25,
  opening: [
    Phrase(
      'mit diesem Schreiben möchte ich auf … hinweisen.',
      'أودّ بهذه الرسالة أن أنبّه إلى…',
    ),
    Phrase('ich habe volles Verständnis dafür, dass …', 'أتفهّم تماماً أن…'),
    Phrase(
      'ich nehme Bezug auf Ihre Mitteilung vom …',
      'أشير إلى رسالتكم بتاريخ…',
    ),
  ],
  body: [
    Phrase('Umso mehr hat es mich überrascht, dass …', 'وقد فاجأني كثيراً أن…'),
    Phrase('Ich sehe mich gezwungen, … zu …', 'أجد نفسي مضطرّاً إلى…'),
    Phrase(
      'Als Kompromiss könnte ich mir Folgendes vorstellen:',
      'يمكنني أن أقترح هذا الحلّ الوسط:',
    ),
    Phrase(
      'Ich möchte Sie daher bitten, … zu prüfen.',
      'لذلك أرجو منكم أن تدرسوا…',
    ),
  ],
  closing: [
    Phrase(
      'Ich bin zuversichtlich, dass wir uns einigen werden.',
      'أنا واثق من أننا سنتّفق.',
    ),
    Phrase(
      'Ihrer Rückmeldung sehe ich mit Interesse entgegen.',
      'أنتظر ردّكم باهتمام.',
    ),
    Phrase(
      'Für Ihr Entgegenkommen danke ich Ihnen im Voraus.',
      'أشكركم مقدّماً على تعاونكم.',
    ),
  ],
  checklist: [
    'كتبت حوالي 120 كلمة وعالجت النقاط الأربع.',
    'النقد موضوعي ومهذّب، ومعه اقتراح.',
    'الأسلوب رسمي من البداية إلى النهاية.',
    'استعملت عبارات لبقة مثل [[ich wäre Ihnen dankbar, wenn …]].',
  ],
  orderRule: 'الترتيب: التحية، ثم مدخل مهذّب، ثم المشكلة ونتائجها، ثم المطلوب، ثم الاقتراح، ثم الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-c1-2-01',
      titleGerman: 'Beschwerde über ein Seminar',
      title: 'شكوى من ندوة تدريبية',
      situation: Phrase(
        'Sie haben für viel Geld an einem Wochenendseminar teilgenommen, das nicht der Beschreibung entsprach. Schreiben Sie eine Beschwerde an den Leiter des Instituts, Herrn Wegener.',
        'شاركت بمبلغ كبير في ندوة في نهاية الأسبوع لم تطابق وصفها. اكتب شكوى إلى مدير المعهد السيد [[Wegener]].',
      ),
      points: [
        Phrase(
          'Beginnen Sie höflich, indem Sie etwas Positives nennen.',
          'ابدأ بأدب واذكر شيئاً إيجابياً.',
        ),
        Phrase(
          'Beschreiben Sie, was nicht der Ankündigung entsprach.',
          'صف ما لم يطابق الإعلان.',
        ),
        Phrase(
          'Erklären Sie, welche Folgen das für Sie hatte.',
          'اشرح نتائج ذلك عليك.',
        ),
        Phrase('Schlagen Sie eine Lösung vor.', 'اقترح حلّاً.'),
      ],
      model: [
        'Sehr geehrter Herr Wegener,',
        'am vergangenen Wochenende habe ich an Ihrem Seminar „Sicher verhandeln“ teilgenommen. Die freundliche Betreuung durch Ihr Team möchte ich ausdrücklich loben.',
        'Umso mehr hat mich der Inhalt enttäuscht. Angekündigt waren praktische Übungen in Kleingruppen, tatsächlich hörten dreißig Personen zwei Tage lang Vorträge. Auch die versprochenen Unterlagen wurden nicht verteilt.',
        'Da ich in Kürze wichtige Gespräche mit Lieferanten führen muss, hatte ich das Seminar gezielt gebucht. Diese Vorbereitung fehlt mir nun, obwohl ich einen erheblichen Betrag dafür bezahlt habe.',
        'Ich halte es daher für angemessen, dass Sie mir die Hälfte der Gebühr erstatten. Alternativ wäre ich bereit, kostenlos an einem Seminar mit praktischen Übungen teilzunehmen.',
        'Ihrer Rückmeldung sehe ich mit Interesse entgegen.',
        'Mit freundlichen Grüßen\nSkander Triki',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تنتقد بموضوعية؟',
          answer: 'Der Ablauf entsprach leider nicht der Beschreibung.',
          distractors: [
            'Das Ganze war eine Frechheit!',
            'Sie haben mich absichtlich betrogen.',
            'So einen Quatsch habe ich noch nie gesehen.',
          ],
          optionsAreGerman: true,
          explanation: 'النقد الموضوعي يصف الوقائع بلا اتّهام: [[entsprechen]] مع [[Dativ]].',
        ),
      ],
      message: 'Sehr geehrte Frau Hartwig,\ndie gelieferten Möbel weisen mehrere Schäden ___. Ich bitte Sie, diese innerhalb ___ zwei Wochen auszutauschen. ___ dies nicht möglich sein, trete ich vom Kauf zurück.\nMit freundlichen Grüßen\nOns Rezgui',
      gaps: [
        WritingGap(
          answer: 'auf',
          distractors: ['an', 'vor'],
          explanation: '[[aufweisen]] فعل منفصل يعني يظهر عليه شيء: [[weisen Schäden auf]].',
        ),
        WritingGap(
          answer: 'von',
          distractors: ['seit', 'bis'],
          explanation: '[[innerhalb von]] مع المدّة عندما يكون العدد بلا أداة.',
        ),
        WritingGap(
          answer: 'Sollte',
          distractors: ['Würde', 'Falls'],
          explanation: 'شرط بلا [[wenn]]: [[Sollte dies nicht möglich sein]] = إذا لم يمكن ذلك.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-c1-2-02',
      titleGerman: 'Vorschlag an die Hausverwaltung',
      title: 'اقتراح إلى إدارة العمارة',
      situation: Phrase(
        'In Ihrem Wohnhaus stehen im Treppenhaus immer mehr Fahrräder und Kinderwagen. Schreiben Sie an die Leiterin der Hausverwaltung, Frau Mertens.',
        'تكثر في درج عمارتك الدرّاجات وعربات الأطفال. اكتب إلى مديرة إدارة العمارة السيدة [[Mertens]].',
      ),
      points: [
        Phrase(
          'Nennen Sie höflich den Anlass Ihres Schreibens.',
          'اذكر بأدب سبب رسالتك.',
        ),
        Phrase(
          'Beschreiben Sie, welche Gefahren entstehen.',
          'صف الأخطار الناتجة.',
        ),
        Phrase(
          'Zeigen Sie Verständnis für die Nachbarn.',
          'أظهر تفهّماً للجيران.',
        ),
        Phrase(
          'Machen Sie einen konkreten Vorschlag.',
          'قدّم اقتراحاً محدّداً.',
        ),
      ],
      model: [
        'Sehr geehrte Frau Mertens,',
        'mit diesem Schreiben möchte ich auf ein Problem hinweisen, das viele Bewohner unseres Hauses beschäftigt: Im Treppenhaus werden immer mehr Fahrräder und Kinderwagen abgestellt.',
        'Der Durchgang ist dadurch so schmal geworden, dass ältere Nachbarn sich kaum noch am Geländer festhalten können. Vor allem aber wäre im Fall eines Brandes der einzige Fluchtweg blockiert.',
        'Den betroffenen Familien mache ich keinen Vorwurf, denn der Keller ist nur über eine steile Treppe erreichbar, und im Hof fehlt ein Dach.',
        'Ich möchte Sie daher bitten, den Bau eines überdachten Stellplatzes im Hof zu prüfen. Mehrere Bewohner haben bereits zugesagt, beim Aufbau mitzuhelfen, sodass sich die Kosten in Grenzen halten dürften.',
        'Für Ihr Entgegenkommen danke ich Ihnen im Voraus.',
        'Mit freundlichen Grüßen\nLamia Souissi',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تقدّم اقتراحاً بلباقة؟',
          answer: 'Es wäre zu überlegen, ob man den Hof nutzen könnte.',
          distractors: [
            'Nutzen Sie gefälligst den Hof!',
            'Der Hof wird ab morgen genutzt, basta.',
            'Warum hat keiner an den Hof gedacht?',
          ],
          optionsAreGerman: true,
          explanation: '[[Es wäre zu überlegen, ob …]] = يمكن التفكير في…: [[Konjunktiv II]] مع [[zu + Infinitiv]].',
        ),
      ],
      message: 'Sehr geehrter Herr Lorenz,\ndie Bewohner haben sich darauf ___, den Garten gemeinsam zu pflegen. Voraussetzung ist, dass die Verwaltung die Geräte zur Verfügung ___. Wir würden es ___, wenn Sie an unserem nächsten Treffen teilnähmen.\nMit freundlichen Grüßen\nMehdi Ferchichi',
      gaps: [
        WritingGap(
          answer: 'geeinigt',
          distractors: ['einig', 'vereinbart'],
          explanation: '[[sich einigen auf]]: [[haben sich darauf geeinigt]]. أمّا [[vereinbaren]] فبلا [[sich]].',
        ),
        WritingGap(
          answer: 'stellt',
          distractors: ['bringt', 'gibt'],
          explanation: 'التركيب [[zur Verfügung stellen]] = يوفّر، والفعل فيه [[stellen]].',
        ),
        WritingGap(
          answer: 'begrüßen',
          distractors: ['begrüßt', 'grüßen'],
          explanation:
              '[[es begrüßen, wenn]] = يسرّنا أن، وبعد [[würden]] يأتي المصدر.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-c1-2-03',
      titleGerman: 'Ein Projekt verzögert sich',
      title: 'تأخّر مشروع',
      situation: Phrase(
        'Sie leiten ein Projekt für einen wichtigen Kunden. Der vereinbarte Termin kann nicht eingehalten werden. Schreiben Sie an die Ansprechpartnerin des Kunden, Frau Doktor Brehm.',
        'تدير مشروعاً لزبون مهم، ولا يمكن احترام الموعد المتّفق عليه. اكتب إلى المسؤولة عند الزبون الدكتورة [[Brehm]].',
      ),
      points: [
        Phrase(
          'Informieren Sie sie über die Verzögerung und entschuldigen Sie sich.',
          'أعلمها بالتأخّر واعتذر.',
        ),
        Phrase('Erklären Sie die Ursachen.', 'اشرح الأسباب.'),
        Phrase(
          'Beschreiben Sie, was Sie bereits unternommen haben.',
          'صف ما قمت به حتى الآن.',
        ),
        Phrase(
          'Schlagen Sie einen neuen Zeitplan vor.',
          'اقترح جدولاً زمنياً جديداً.',
        ),
      ],
      model: [
        'Sehr geehrte Frau Doktor Brehm,',
        'leider muss ich Ihnen mitteilen, dass wir die neue Lagersoftware nicht wie vereinbart zum 1. April übergeben können. Für die damit verbundenen Unannehmlichkeiten bitte ich Sie aufrichtig um Entschuldigung.',
        'Die Ursache liegt in den Sicherheitstests: Dabei traten Fehler auf, die wir bei der Planung nicht vorhersehen konnten. Zudem ist unser wichtigster Entwickler seit drei Wochen erkrankt.',
        'Um den Rückstand aufzuholen, haben wir bereits zwei erfahrene Kollegen aus einem anderen Team hinzugezogen. Sie arbeiten sich zurzeit intensiv ein.',
        'Ich schlage vor, dass Sie am 15. April eine erste Version erhalten, mit der Ihre Mitarbeiter schon üben können. Die endgültige Fassung würde dann spätestens zum 10. Mai folgen.',
        'Gern erläutere ich Ihnen die Einzelheiten in einem Telefonat.',
        'Mit freundlichen Grüßen\nWafa Hannachi',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعتذر بأسلوب رسمي رفيع؟',
          answer: 'Für die Verzögerung bitten wir um Entschuldigung.',
          distractors: [
            'Sorry für die Verspätung!',
            'Die Verzögerung ist nicht unser Problem.',
            'Entschuldigen wir uns Sie bitte.',
          ],
          optionsAreGerman: true,
          explanation: '[[um Entschuldigung bitten für]]: [[um]] مع [[Akkusativ]]، و[[für]] مع سبب الاعتذار.',
        ),
      ],
      message: 'Sehr geehrter Herr Doktor Paulsen,\nder Vertrag bedarf noch ___ rechtlichen Prüfung. Sobald diese ___ ist, senden wir Ihnen die Unterlagen zu. Bis dahin bitten wir Sie um ein wenig ___.\nMit freundlichen Grüßen\nImen Guesmi',
      gaps: [
        WritingGap(
          answer: 'einer',
          distractors: ['eine', 'einen'],
          explanation:
              '[[bedürfen]] مع [[Genitiv]]: [[einer rechtlichen Prüfung]].',
        ),
        WritingGap(
          answer: 'abgeschlossen',
          distractors: ['abzuschließen', 'abschließend'],
          explanation:
              'حالة منتهية: [[sein]] مع [[Partizip II]] من [[abschließen]].',
        ),
        WritingGap(
          answer: 'Geduld',
          distractors: ['geduldig', 'Geduldig'],
          explanation:
              'بعد [[ein wenig]] يأتي هنا اسم بحرف كبير: [[die Geduld]].',
        ),
      ],
    ),
    ...schreibenC1Part2Daily,
  ],
);
