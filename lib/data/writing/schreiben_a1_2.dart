import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_a1_2_daily.dart';

/// الكتابة A1، الجزء 2 (الشكل في `docs/schreiben_plan.md`).
const schreibenA1Part2 = WritingPart(
  id: 'schreiben-a1-2',
  levelCode: 'A1',
  number: 2,
  kind: WritingKind.message,
  minWords: 30,
  maxWords: 30,
  minutes: 15,
  opening: [
    Phrase('Liebe Anna, / Lieber Tom,', 'عزيزتي آنا، / عزيزي توم،'),
    Phrase('Sehr geehrte Damen und Herren,', 'السيدات والسادة المحترمون،'),
    Phrase(
      'Ich schreibe Ihnen, denn ich habe eine Frage.',
      'أكتب إليكم لأن لديّ سؤالاً.',
    ),
  ],
  body: [
    Phrase('Ich möchte gern …', 'أودّ أن…'),
    Phrase(
      'Können Sie mir bitte … schicken?',
      'هل يمكنكم أن ترسلوا إليّ… من فضلكم؟',
    ),
    Phrase('Leider kann ich nicht kommen.', 'للأسف لا أستطيع أن آتي.'),
    Phrase('Hast du am Samstag Zeit?', 'هل لديك وقت يوم السبت؟'),
  ],
  closing: [
    Phrase('Vielen Dank für Ihre Hilfe.', 'شكراً جزيلاً على مساعدتكم.'),
    Phrase('Viele Grüße', 'مع تحياتي الكثيرة'),
    Phrase('Mit freundlichen Grüßen', 'مع أطيب التحيات (رسمية)'),
  ],
  checklist: [
    'بدأت بتحية، وختمت بتحية واسمي.',
    'استعملت [[du]] مع الصديق أو [[Sie]] في الرسالة الرسمية، ولم أخلط بينهما.',
    'الفعل في المكان الثاني في كل جملة عادية.',
    'كتبت الأسماء بحرف كبير.',
  ],
  orderRule: 'الترتيب: التحية، ثم سبب الكتابة، ثم بقية النقاط، ثم الشكر أو السؤال الأخير، ثم تحية الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-a1-2-01',
      titleGerman: 'Krank im Deutschkurs',
      title: 'مريض في يوم الدورة',
      situation: Phrase(
        'Sie sind krank und können heute nicht zum Deutschkurs kommen. Schreiben Sie an Ihre Lehrerin, Frau Berger.',
        'أنت مريض ولا تستطيع أن تأتي اليوم إلى دورة الألمانية. اكتب إلى معلّمتك السيدة [[Berger]].',
      ),
      points: [
        Phrase('Warum schreiben Sie?', 'لماذا تكتب؟'),
        Phrase('Wann kommen Sie wieder?', 'متى تعود؟'),
        Phrase('Fragen Sie: Hausaufgaben?', 'اسأل عن الواجب المنزلي.'),
      ],
      model: [
        'Liebe Frau Berger,',
        'ich kann heute leider nicht zum Kurs kommen, denn ich bin krank.',
        'Am Donnerstag komme ich wieder.',
        'Können Sie mir bitte die Hausaufgaben schicken?',
        'Viele Grüße\nAmira Ben Salah',
      ],
      modelTranslation: 'عزيزتي السيدة برغر، للأسف لا أستطيع أن آتي اليوم إلى الدورة لأني مريضة. سأعود يوم الخميس. هل يمكنك أن ترسلي إليّ الواجب من فضلك؟ مع تحياتي، أميرة بن صالح',
      choices: [
        MultipleChoiceExercise(
          prompt: 'تكتب إلى معلّمتك السيدة [[Berger]]. أيّ تحية صحيحة؟',
          answer: 'Liebe Frau Berger,',
          distractors: ['Lieber Frau Berger,', 'Liebe Berger,', 'Hallo du,'],
          optionsAreGerman: true,
          explanation: 'مع امرأة نكتب [[Liebe]]، ومع رجل [[Lieber]]، ثم [[Frau]] أو [[Herr]] واسم العائلة.',
        ),
      ],
      message: 'Lieber Herr Nowak,\nich bin krank und ___ heute nicht arbeiten. Ich gehe um 10 Uhr ___ Arzt. Am Montag komme ich ___.\nViele Grüße\nSami',
      gaps: [
        WritingGap(
          answer: 'kann',
          distractors: ['können', 'kannst'],
          explanation: 'مع [[ich]]: [[ich kann]].',
        ),
        WritingGap(
          answer: 'zum',
          distractors: ['zur', 'nach'],
          explanation: '[[der Arzt]] مذكّر: [[zu + dem = zum]].',
        ),
        WritingGap(
          answer: 'wieder',
          distractors: ['weiter', 'noch'],
          explanation:
              '[[wiederkommen]] تعني العودة، و[[wieder]] في آخر الجملة.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a1-2-02',
      titleGerman: 'Einladung zum Essen',
      title: 'دعوة إلى الأكل',
      situation: Phrase(
        'Sie haben eine neue Arbeit und möchten mit Ihrem Freund Paul feiern. Schreiben Sie ihm eine E-Mail.',
        'وجدت عملاً جديداً وتريد أن تحتفل مع صديقك [[Paul]]. اكتب إليه رسالة إلكترونية.',
      ),
      points: [
        Phrase('Warum feiern Sie?', 'لماذا تحتفل؟'),
        Phrase('Wann und wo?', 'متى وأين؟'),
        Phrase('Was soll Paul mitbringen?', 'ماذا يُحضر معه؟'),
      ],
      model: [
        'Lieber Paul,',
        'ich habe eine neue Arbeit und möchte feiern!',
        'Ich koche am Samstag um 19 Uhr bei mir zu Hause.',
        'Kannst du bitte einen Salat mitbringen?',
        'Hast du Zeit?',
        'Viele Grüße\nNadia',
      ],
      modelTranslation: 'عزيزي باول، عندي عمل جديد وأريد أن أحتفل! سأطبخ يوم السبت في السابعة مساءً في بيتي. هل يمكنك أن تُحضر سلطة من فضلك؟ هل لديك وقت؟ مع تحياتي، نادية',
      choices: [
        MultipleChoiceExercise(
          prompt: 'تكتب إلى صديقك [[Paul]]. أيّ خاتمة مناسبة؟',
          answer: 'Viele Grüße',
          distractors: [
            'Mit freundlichen Grüßen',
            'Sehr geehrter Paul',
            'Auf Wiederhören',
          ],
          optionsAreGerman: true,
          explanation: 'مع الأصدقاء: [[Viele Grüße]] أو [[Liebe Grüße]]. أمّا [[Mit freundlichen Grüßen]] فللرسائل الرسمية، و[[Auf Wiederhören]] للهاتف.',
        ),
      ],
      message: 'Liebe Julia,\nich habe ___ Sonntag Geburtstag und möchte dich einladen. Die Party beginnt ___ 18 Uhr. Kannst du bitte Musik ___?\nLiebe Grüße\nOmar',
      gaps: [
        WritingGap(
          answer: 'am',
          distractors: ['im', 'um'],
          explanation: 'مع الأيام: [[am Sonntag]].',
        ),
        WritingGap(
          answer: 'um',
          distractors: ['am', 'in'],
          explanation: 'مع الساعة: [[um 18 Uhr]].',
        ),
        WritingGap(
          answer: 'mitbringen',
          distractors: ['bringst mit', 'mitgebracht'],
          explanation: 'بعد [[kannst]] يأتي الفعل الثاني كاملاً في آخر الجملة: [[mitbringen]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a1-2-03',
      titleGerman: 'Frage zum Schwimmkurs',
      title: 'سؤال عن دورة سباحة',
      situation: Phrase(
        'Sie möchten schwimmen lernen. Im Internet finden Sie das Sportzentrum „Blauwasser“. Schreiben Sie eine E-Mail.',
        'تريد أن تتعلّم السباحة. وجدت في الإنترنت المركز الرياضي [[Blauwasser]]. اكتب رسالة إلكترونية.',
      ),
      points: [
        Phrase('Warum schreiben Sie?', 'ما سبب رسالتك؟'),
        Phrase('Fragen Sie: Wann ist der Kurs?', 'اسأل عن موعد الدورة.'),
        Phrase('Fragen Sie: Preis?', 'اسأل عن السعر.'),
      ],
      model: [
        'Sehr geehrte Damen und Herren,',
        'ich möchte schwimmen lernen und suche einen Kurs.',
        'Wann beginnt der nächste Kurs?',
        'Und wie viel kostet der Kurs?',
        'Vielen Dank für Ihre Antwort.',
        'Mit freundlichen Grüßen\nYoussef Mansour',
      ],
      modelTranslation: 'السيدات والسادة المحترمون، أريد أن أتعلّم السباحة وأبحث عن دورة. متى تبدأ الدورة القادمة؟ وكم تكلّف الدورة؟ شكراً جزيلاً على جوابكم. مع أطيب التحيات، يوسف منصور',
      choices: [
        MultipleChoiceExercise(
          prompt: 'لا تعرف اسم الشخص الذي يقرأ رسالتك. أيّ تحية صحيحة؟',
          answer: 'Sehr geehrte Damen und Herren,',
          distractors: [
            'Liebe Sportzentrum,',
            'Sehr geehrter Frau,',
            'Hallo ihr Lieben,',
          ],
          optionsAreGerman: true,
          explanation: 'بلا اسم وفي رسالة رسمية: [[Sehr geehrte Damen und Herren]]، ثم فاصلة.',
        ),
      ],
      message: 'Sehr geehrte Frau Lang,\nich suche ein Zimmer ___ September. Wie ___ kostet das Zimmer im Monat? Können Sie ___ bitte Fotos schicken?\nMit freundlichen Grüßen\nLeila Trabelsi',
      gaps: [
        WritingGap(
          answer: 'für',
          distractors: ['von', 'mit'],
          explanation: '[[für September]]: لأي وقت أحتاج الغرفة.',
        ),
        WritingGap(
          answer: 'viel',
          distractors: ['viele', 'lange'],
          explanation: 'نسأل عن السعر بـ[[Wie viel kostet …?]].',
        ),
        WritingGap(
          answer: 'mir',
          distractors: ['mich', 'ich'],
          explanation: '[[schicken]] مع الشخص في [[Dativ]]: [[mir]].',
        ),
      ],
    ),
    ...schreibenA1Part2Daily,
  ],
);
