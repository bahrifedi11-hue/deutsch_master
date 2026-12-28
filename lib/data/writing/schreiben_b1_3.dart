import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_b1_3_daily.dart';

/// الكتابة B1، الجزء 3 (الشكل في `docs/schreiben_plan.md`).
const schreibenB1Part3 = WritingPart(
  id: 'schreiben-b1-3',
  levelCode: 'B1',
  number: 3,
  kind: WritingKind.message,
  minWords: 40,
  maxWords: 40,
  minutes: 15,
  opening: [
    Phrase('Sehr geehrte Frau Hoffmann,', 'السيدة هوفمان المحترمة،'),
    Phrase(
      'vielen Dank für Ihre Einladung zum …',
      'شكراً جزيلاً على دعوتكم إلى…',
    ),
    Phrase(
      'leider muss ich Ihnen mitteilen, dass …',
      'للأسف عليّ أن أخبركم بأن…',
    ),
  ],
  body: [
    Phrase('Es tut mir sehr leid, aber …', 'أنا آسف جداً، لكن…'),
    Phrase('Der Grund dafür ist, dass …', 'السبب هو أن…'),
    Phrase(
      'Wäre es möglich, den Termin zu verschieben?',
      'هل من الممكن تأجيل الموعد؟',
    ),
    Phrase('Ich wollte Sie fragen, ob …', 'أردت أن أسألكم هل…'),
  ],
  closing: [
    Phrase('Ich danke Ihnen für Ihr Verständnis.', 'أشكركم على تفهّمكم.'),
    Phrase(
      'Über eine kurze Antwort würde ich mich freuen.',
      'يسرّني أن أتلقّى جواباً قصيراً.',
    ),
    Phrase('Mit freundlichen Grüßen', 'مع أطيب التحيات (رسمية)'),
  ],
  checklist: [
    'كتبت حوالي 40 كلمة.',
    'في الرسالة تحية رسمية وتحية ختام.',
    'كتبت بأسلوب مهذّب مع [[Sie]].',
    'شرحت السبب بجملة واضحة.',
  ],
  orderRule: 'الترتيب: التحية الرسمية، ثم سبب الكتابة، ثم التفسير، ثم الطلب أو الاقتراح، ثم الشكر، ثم تحية الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-b1-3-01',
      titleGerman: 'Einen Gesprächstermin verschieben',
      title: 'تأجيل موعد لقاء',
      situation: Phrase(
        'Die Lehrerin Ihrer Tochter, Frau Hoffmann, hat Sie am Dienstag zu einem Gespräch eingeladen. Sie können nicht kommen. Schreiben Sie Frau Hoffmann eine E-Mail.',
        'دعتك معلّمة ابنتك السيدة [[Hoffmann]] إلى لقاء يوم الثلاثاء. لا تستطيع أن تأتي. اكتب إليها رسالة إلكترونية.',
      ),
      points: [
        Phrase('Entschuldigen Sie sich höflich.', 'اعتذر بأدب.'),
        Phrase(
          'Erklären Sie, warum Sie nicht kommen können.',
          'اشرح لماذا لا تستطيع أن تأتي.',
        ),
        Phrase('Bitten Sie um einen anderen Termin.', 'اطلب موعداً آخر.'),
      ],
      model: [
        'Sehr geehrte Frau Hoffmann,',
        'vielen Dank für Ihre Einladung. Leider kann ich am Dienstag nicht zum Gespräch kommen.',
        'Ich muss an diesem Tag für meine Firma nach Hamburg fahren.',
        'Wäre es möglich, den Termin auf Donnerstag zu verschieben?',
        'Ich danke Ihnen für Ihr Verständnis.',
        'Mit freundlichen Grüßen\nSonia Gharbi',
      ],
      modelTranslation: 'السيدة هوفمان المحترمة، شكراً جزيلاً على دعوتك. للأسف لا أستطيع أن آتي إلى اللقاء يوم الثلاثاء. عليّ أن أسافر في ذلك اليوم إلى هامبورغ من أجل شركتي. هل من الممكن تأجيل الموعد إلى يوم الخميس؟ أشكرك على تفهّمك. مع أطيب التحيات، سنية الغربي',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ اعتذار يناسب رسالة رسمية؟',
          answer: 'Ich bitte Sie, mein Fehlen zu entschuldigen.',
          distractors: [
            'Sorry, klappt nicht!',
            'Entschuldige, ich komme nicht.',
            'Sei mir bitte nicht böse.',
          ],
          optionsAreGerman: true,
          explanation: 'في الرسمي نستعمل [[Sie]] وجملة كاملة. [[Entschuldige]] و[[Sei]] من صيغة [[du]].',
        ),
      ],
      message: 'Sehr geehrter Herr Doktor Weiß,\nleider muss ich meinen Termin am Montag ___. Mein Sohn hat Fieber, und ich kann ihn nicht allein ___. Könnten Sie mir bitte sagen, ___ in dieser Woche noch ein Termin frei ist?\nMit freundlichen Grüßen\nAnis Dridi',
      gaps: [
        WritingGap(
          answer: 'absagen',
          distractors: ['zusagen', 'ansagen'],
          explanation:
              '[[absagen]] إلغاء، و[[zusagen]] موافقة: البادئة تغيّر المعنى.',
        ),
        WritingGap(
          answer: 'lassen',
          distractors: ['gelassen', 'zu lassen'],
          explanation: 'بعد [[kann]] يأتي المصدر بلا [[zu]].',
        ),
        WritingGap(
          answer: 'ob',
          distractors: ['wenn', 'dass'],
          explanation: 'سؤال غير مباشر جوابه نعم أو لا: [[ob]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-3-02',
      titleGerman: 'Eine Bitte an die Vermieterin',
      title: 'طلب من صاحبة البيت',
      situation: Phrase(
        'Ihre Schwester möchte Sie für drei Wochen besuchen. Dafür brauchen Sie die Erlaubnis Ihrer Vermieterin, Frau Krüger. Schreiben Sie ihr eine E-Mail.',
        'تريد أختك أن تزورك ثلاثة أسابيع. تحتاج لذلك إلى إذن صاحبة البيت السيدة [[Krüger]]. اكتب إليها رسالة إلكترونية.',
      ),
      points: [
        Phrase('Erklären Sie die Situation.', 'اشرح الوضع.'),
        Phrase('Bitten Sie höflich um Erlaubnis.', 'اطلب الإذن بأدب.'),
        Phrase('Bitten Sie um eine schnelle Antwort.', 'اطلب جواباً سريعاً.'),
      ],
      model: [
        'Sehr geehrte Frau Krüger,',
        'meine Schwester lebt in Tunis und möchte mich im Juli für drei Wochen besuchen.',
        'Ich wollte Sie fragen, ob sie in dieser Zeit bei mir wohnen darf.',
        'Über eine schnelle Antwort würde ich mich freuen, weil sie den Flug buchen muss.',
        'Mit freundlichen Grüßen\nMounir Zaidi',
      ],
      modelTranslation: 'السيدة كروغر المحترمة، تعيش أختي في تونس وتريد أن تزورني في يوليو ثلاثة أسابيع. أردت أن أسألك هل يُسمح لها بأن تسكن عندي في هذه المدّة. يسرّني أن أتلقّى جواباً سريعاً، لأن عليها أن تحجز الطائرة. مع أطيب التحيات، منير الزايدي',
      choices: [
        MultipleChoiceExercise(
          prompt: 'كيف تطلب الإذن بأدب؟',
          answer: 'Ich wollte Sie fragen, ob ich einen Hund haben darf.',
          distractors: [
            'Ich will einen Hund, verstanden?',
            'Sie müssen mir den Hund erlauben.',
            'Darfst du mir den Hund erlauben?',
          ],
          optionsAreGerman: true,
          explanation: '[[Ich wollte Sie fragen, ob …]] سؤال غير مباشر مهذّب، والفعل [[darf]] في الآخر.',
        ),
      ],
      message: 'Sehr geehrte Frau Peters,\nich möchte die Wände in meinem Zimmer ___. Dafür brauche ich ___ Erlaubnis. Wenn Sie einverstanden ___, fange ich nächste Woche an.\nMit freundlichen Grüßen\nWassim Ben Amor',
      gaps: [
        WritingGap(
          answer: 'streichen',
          distractors: ['gestrichen', 'zu streichen'],
          explanation: 'بعد [[möchte]] يأتي المصدر بلا [[zu]] في آخر الجملة.',
        ),
        WritingGap(
          answer: 'Ihre',
          distractors: ['ihre', 'Ihr'],
          explanation:
              'مخاطبة رسمية بحرف كبير، و[[die Erlaubnis]] مؤنّث: [[Ihre]].',
        ),
        WritingGap(
          answer: 'sind',
          distractors: ['seid', 'ist'],
          explanation: 'مع [[Sie]] نستعمل صيغة الجمع: [[Sie sind]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b1-3-03',
      titleGerman: 'Ein Brief an den Trainer',
      title: 'رسالة إلى المدرّب',
      situation: Phrase(
        'Ihr Trainer im Sportverein, Herr Schulte, sucht Helfer für ein Turnier am Samstag. Sie möchten helfen, haben aber nur am Vormittag Zeit. Schreiben Sie ihm eine E-Mail.',
        'يبحث مدرّبك في النادي الرياضي السيد [[Schulte]] عن مساعدين لدورة مباريات يوم السبت. تريد أن تساعد، لكن وقتك في الصباح فقط. اكتب إليه رسالة إلكترونية.',
      ),
      points: [
        Phrase('Schreiben Sie, dass Sie gern helfen.', 'اكتب أنك تساعد بسرور.'),
        Phrase(
          'Erklären Sie, warum Sie nur am Vormittag können.',
          'اشرح لماذا تستطيع في الصباح فقط.',
        ),
        Phrase('Fragen Sie nach Ihrer Aufgabe.', 'اسأل عن مهمّتك.'),
      ],
      model: [
        'Sehr geehrter Herr Schulte,',
        'ich habe gelesen, dass Sie für das Turnier noch Helfer suchen. Ich helfe gern mit.',
        'Leider habe ich nur bis 13 Uhr Zeit, weil ich am Nachmittag arbeiten muss.',
        'Könnten Sie mir bitte schreiben, was ich vorbereiten soll?',
        'Mit freundlichen Grüßen\nHichem Louati',
      ],
      modelTranslation: 'السيد شولته المحترم، قرأت أنك ما زلت تبحث عن مساعدين لدورة المباريات. أساعد بسرور. للأسف لا وقت لديّ إلا حتى الواحدة، لأن عليّ أن أعمل بعد الظهر. هل يمكنك أن تكتب إليّ ماذا عليّ أن أحضّر من فضلك؟ مع أطيب التحيات، هشام اللواتي',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تختم بها رسالة رسمية قبل التحية؟',
          answer: 'Ich freue mich auf Ihre Antwort.',
          distractors: [
            'Ich freue mich über deine Antwort.',
            'Antworten Sie mir sofort!',
            'Tschüs und bis dann!',
          ],
          optionsAreGerman: true,
          explanation:
              '[[sich freuen auf]] لشيء قادم، و[[Ihre]] للمخاطبة الرسمية.',
        ),
      ],
      message: 'Sehr geehrte Frau Arndt,\nam Freitag muss ich den Kurs eine Stunde früher ___. Der Grund ist, ___ ich einen Termin bei der Bank habe. ___ Sie mir bitte sagen, welche Übungen ich zu Hause machen soll?\nMit freundlichen Grüßen\nFarah Mejri',
      gaps: [
        WritingGap(
          answer: 'verlassen',
          distractors: ['lassen', 'weggehen'],
          explanation: '[[verlassen]] مع مفعول: [[den Kurs verlassen]]. أمّا [[weggehen]] فبلا مفعول.',
        ),
        WritingGap(
          answer: 'dass',
          distractors: ['weil', 'denn'],
          explanation: '[[Der Grund ist, dass …]]: كلمة السبب موجودة، فلا نكرّر [[weil]].',
        ),
        WritingGap(
          answer: 'Könnten',
          distractors: ['Konnten', 'Könntest'],
          explanation: 'الطلب المهذّب بـ[[Konjunktiv II]] مع [[Sie]]: [[Könnten Sie …?]]',
        ),
      ],
    ),
    ...schreibenB1Part3Daily,
  ],
);
