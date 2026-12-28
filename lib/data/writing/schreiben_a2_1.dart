import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_a2_1_daily.dart';

/// الكتابة A2، الجزء 1 (الشكل في `docs/schreiben_plan.md`).
const schreibenA2Part1 = WritingPart(
  id: 'schreiben-a2-1',
  levelCode: 'A2',
  number: 1,
  kind: WritingKind.message,
  minWords: 20,
  maxWords: 30,
  minutes: 12,
  opening: [
    Phrase('Hallo Leo,', 'مرحباً ليو،'),
    Phrase('Hi Mara, wie geht\'s?', 'أهلاً مارا، كيف الحال؟'),
    Phrase('Du, ich habe eine Bitte:', 'اسمع، عندي طلب:'),
  ],
  body: [
    Phrase('Ich komme leider etwas später, weil …', 'للأسف سأتأخر قليلاً لأن…'),
    Phrase('Kannst du mir bitte … leihen?', 'هل يمكنك أن تعيرني… من فضلك؟'),
    Phrase('Wollen wir uns um … treffen?', 'هل نلتقي في الساعة…؟'),
    Phrase('Ich freue mich schon auf …', 'أتطلّع إلى…'),
  ],
  closing: [
    Phrase('Bis später!', 'إلى اللقاء لاحقاً!'),
    Phrase('Sag mir bitte kurz Bescheid.', 'أخبرني باختصار من فضلك.'),
    Phrase('Liebe Grüße', 'مع أحرّ التحيات'),
  ],
  checklist: [
    'كتبت بين 20 و30 كلمة.',
    'استعملت [[du]] و[[dir]] و[[dich]]، لا [[Sie]].',
    'بعد [[weil]] وضعت الفعل في آخر الجملة.',
    'رسالتي قصيرة وواضحة، وفيها تحية واسمي.',
  ],
  orderRule: 'الترتيب: التحية، ثم النقاط بترتيب المهمّة، ثم الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-a2-1-01',
      titleGerman: 'Zu spät zum Treffen',
      title: 'متأخر عن الموعد',
      situation: Phrase(
        'Sie treffen sich heute mit Ihrer Freundin Mara im Café, aber Ihr Bus kommt nicht. Schreiben Sie Mara eine SMS.',
        'ستلتقي اليوم بصديقتك [[Mara]] في المقهى، لكن حافلتك لم تأتِ. اكتب إليها رسالة قصيرة.',
      ),
      points: [
        Phrase(
          'Entschuldigen Sie sich und sagen Sie, warum Sie später kommen.',
          'اعتذر وقل لماذا ستتأخر.',
        ),
        Phrase('Schreiben Sie, wann Sie da sind.', 'اكتب متى تصل.'),
        Phrase(
          'Machen Sie einen Vorschlag für die Wartezeit.',
          'اقترح شيئاً لوقت الانتظار.',
        ),
      ],
      model: [
        'Hallo Mara,',
        'tut mir leid, ich komme später, weil mein Bus nicht fährt.',
        'Ich bin um halb fünf da.',
        'Bestell dir doch schon einen Kaffee, ich bezahle!',
        'Bis gleich\nTarek',
      ],
      modelTranslation: 'مرحباً مارا، آسف، سأتأخر لأن حافلتي لا تسير. سأكون هناك في الرابعة والنصف. اطلبي لنفسك قهوة، وأنا أدفع! إلى اللقاء بعد قليل، طارق',
      choices: [
        MultipleChoiceExercise(
          prompt: 'تكتب رسالة قصيرة إلى صديقتك. أيّ اعتذار مناسب؟',
          answer: 'Tut mir leid, ich komme zu spät!',
          distractors: [
            'Ich bitte Sie um Entschuldigung.',
            'Sehr geehrte Mara, Verzeihung.',
            'Es tut Ihnen leid.',
          ],
          optionsAreGerman: true,
          explanation: 'مع الأصدقاء نستعمل [[du]] وجملاً قصيرة: [[Tut mir leid]]. أمّا [[Sie]] فللرسمي.',
        ),
      ],
      message: 'Hallo Jan,\nich kann heute nicht kommen, ___ meine Tochter krank ist. Können wir ___ morgen treffen? Ich rufe ___ heute Abend an.\nLiebe Grüße\nHana',
      gaps: [
        WritingGap(
          answer: 'weil',
          distractors: ['denn', 'deshalb'],
          explanation: 'الفعل [[ist]] في آخر الجملة، إذن [[weil]]. بعد [[denn]] يبقى الفعل في المكان الثاني.',
        ),
        WritingGap(
          answer: 'uns',
          distractors: ['sich', 'wir'],
          explanation: '[[sich treffen]] مع [[wir]]: [[wir treffen uns]].',
        ),
        WritingGap(
          answer: 'dich',
          distractors: ['dir', 'du'],
          explanation: '[[anrufen]] مع [[Akkusativ]]: [[Ich rufe dich an]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a2-1-02',
      titleGerman: 'Ein Fahrrad leihen',
      title: 'استعارة درّاجة',
      situation: Phrase(
        'Ihr Fahrrad ist kaputt, aber Sie möchten am Wochenende einen Ausflug machen. Schreiben Sie Ihrem Freund Emil eine SMS.',
        'درّاجتك معطّلة، لكنك تريد أن تقوم بنزهة في نهاية الأسبوع. اكتب إلى صديقك [[Emil]] رسالة قصيرة.',
      ),
      points: [
        Phrase(
          'Erzählen Sie, was Sie am Wochenende machen.',
          'احكِ ماذا ستفعل في نهاية الأسبوع.',
        ),
        Phrase('Bitten Sie Emil um sein Fahrrad.', 'اطلب منه درّاجته.'),
        Phrase('Schreiben Sie, wann Sie es zurückbringen.', 'اكتب متى تعيدها.'),
      ],
      model: [
        'Hallo Emil,',
        'am Samstag mache ich einen Ausflug, aber mein Fahrrad ist kaputt.',
        'Kannst du mir bitte dein Fahrrad leihen?',
        'Ich bringe es am Sonntagabend zurück.',
        'Liebe Grüße\nSalma',
      ],
      modelTranslation: 'مرحباً إميل، يوم السبت سأذهب في نزهة، لكن درّاجتي معطّلة. هل يمكنك أن تعيرني درّاجتك من فضلك؟ سأعيدها مساء الأحد. مع تحياتي، سلمى',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة هي طلب لطيف من صديق؟',
          answer: 'Kannst du mir bitte helfen?',
          distractors: [
            'Du hilfst mir jetzt!',
            'Können Sie mir bitte helfen?',
            'Hilfst du mich bitte?',
          ],
          optionsAreGerman: true,
          explanation: '[[Kannst du … bitte]] طلب لطيف مع [[du]]، و[[helfen]] مع [[Dativ]]: [[mir]].',
        ),
      ],
      message: 'Hi Lisa,\nam Freitag ziehe ich um und brauche Hilfe. ___ du Zeit? Wir fangen um neun Uhr ___. Danach lade ich dich ___ Essen ein.\nBis bald\nAdam',
      gaps: [
        WritingGap(
          answer: 'Hast',
          distractors: ['Bist', 'Habt'],
          explanation: '[[Zeit haben]] مع [[du]]: [[Hast du Zeit?]]',
        ),
        WritingGap(
          answer: 'an',
          distractors: ['auf', 'ein'],
          explanation: '[[anfangen]] فعل منفصل: [[wir fangen … an]].',
        ),
        WritingGap(
          answer: 'zum',
          distractors: ['zu', 'im'],
          explanation: '[[zum Essen einladen]]: [[zu + dem = zum]] لأن [[das Essen]] محايد.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a2-1-03',
      titleGerman: 'Karten für ein Konzert',
      title: 'تذاكر لحفلة موسيقية',
      situation: Phrase(
        'Sie haben zwei Karten für ein Konzert gewonnen. Schreiben Sie Ihrer Freundin Greta eine SMS.',
        'ربحت تذكرتين لحفلة موسيقية. اكتب إلى صديقتك [[Greta]] رسالة قصيرة.',
      ),
      points: [
        Phrase('Erzählen Sie von den Karten.', 'احكِ عن التذكرتين.'),
        Phrase('Laden Sie Greta ein.', 'ادعُها إلى الحفلة.'),
        Phrase(
          'Schlagen Sie vor, wo und wann Sie sich treffen.',
          'اقترح مكان اللقاء ووقته.',
        ),
      ],
      model: [
        'Hallo Greta,',
        'ich habe zwei Karten für ein Jazzkonzert am Freitag gewonnen!',
        'Möchtest du mitkommen?',
        'Wir können uns um 19 Uhr am Bahnhof treffen.',
        'Sag mir Bescheid!',
        'Liebe Grüße\nBilal',
      ],
      modelTranslation: 'مرحباً غريتا، ربحت تذكرتين لحفلة جاز يوم الجمعة! هل تريدين أن تأتي معي؟ يمكننا أن نلتقي في السابعة مساءً في المحطة. أخبريني! مع تحياتي، بلال',
      choices: [
        MultipleChoiceExercise(
          prompt: 'كيف تدعو صديقتك؟',
          answer: 'Hast du Lust, mitzukommen?',
          distractors: [
            'Haben Sie Interesse an einem Besuch?',
            'Du kommst mit, oder nicht.',
            'Ich lade dir ein.',
          ],
          optionsAreGerman: true,
          explanation: 'دعوة لطيفة لصديق: [[Hast du Lust, …?]]. ونقول [[Ich lade dich ein]] لأن [[einladen]] مع [[Akkusativ]].',
        ),
      ],
      message: 'Hallo Felix,\nvielen Dank für die Einladung! Ich komme gern ___. Soll ich etwas zu essen ___? Ich freue mich ___ Samstag.\nLiebe Grüße\nMeriem',
      gaps: [
        WritingGap(
          answer: 'mit',
          distractors: ['zu', 'ein'],
          explanation: '[[mitkommen]] فعل منفصل: [[Ich komme gern mit]].',
        ),
        WritingGap(
          answer: 'mitbringen',
          distractors: ['bringe mit', 'mitgebracht'],
          explanation: 'بعد [[soll]] يأتي الفعل الثاني كاملاً في الآخر.',
        ),
        WritingGap(
          answer: 'auf',
          distractors: ['über', 'für'],
          explanation: '[[sich freuen auf]] لشيء لم يأتِ بعد، و[[sich freuen über]] لشيء حدث.',
        ),
      ],
    ),
    ...schreibenA2Part1Daily,
  ],
);
