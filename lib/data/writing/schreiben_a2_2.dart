import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_a2_2_daily.dart';

/// الكتابة A2، الجزء 2 (الشكل في `docs/schreiben_plan.md`).
const schreibenA2Part2 = WritingPart(
  id: 'schreiben-a2-2',
  levelCode: 'A2',
  number: 2,
  kind: WritingKind.message,
  minWords: 30,
  maxWords: 40,
  minutes: 18,
  opening: [
    Phrase('Sehr geehrte Frau Keller,', 'السيدة كلر المحترمة،'),
    Phrase('Sehr geehrter Herr Brandt,', 'السيد براندت المحترم،'),
    Phrase('ich schreibe Ihnen, weil …', 'أكتب إليكم لأن…'),
  ],
  body: [
    Phrase(
      'Ich habe einen Termin am …, aber leider …',
      'لديّ موعد يوم…، لكن للأسف…',
    ),
    Phrase(
      'Könnten Sie mir bitte sagen, wann …?',
      'هل يمكنكم أن تقولوا لي متى… من فضلكم؟',
    ),
    Phrase('Wäre es möglich, dass …?', 'هل من الممكن أن…؟'),
    Phrase('Vielen Dank für die Einladung.', 'شكراً جزيلاً على الدعوة.'),
  ],
  closing: [
    Phrase('Vielen Dank im Voraus.', 'شكراً مقدّماً.'),
    Phrase('Ich freue mich auf Ihre Antwort.', 'أنتظر جوابكم بسرور.'),
    Phrase('Mit freundlichen Grüßen', 'مع أطيب التحيات (رسمية)'),
  ],
  checklist: [
    'كتبت بين 30 و40 كلمة.',
    'بدأت بـ[[Sehr geehrte Frau]] أو [[Sehr geehrter Herr]] واسم العائلة.',
    'كتبت [[Sie]] و[[Ihnen]] و[[Ihr]] بحرف كبير.',
    'ختمت بـ[[Mit freundlichen Grüßen]] واسمي، بلا فاصلة.',
  ],
  orderRule: 'الترتيب: التحية الرسمية، ثم النقاط بترتيب المهمّة، ثم الشكر، ثم تحية الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-a2-2-01',
      titleGerman: 'Einen Prüfungstermin ändern',
      title: 'تغيير موعد الامتحان',
      situation: Phrase(
        'Sie haben am Montag eine Prüfung in der Sprachschule. Sie müssen an diesem Tag aber arbeiten. Schreiben Sie eine E-Mail an Frau Keller von der Sprachschule.',
        'لديك يوم الاثنين امتحان في مدرسة اللغات، لكن عليك أن تعمل في ذلك اليوم. اكتب رسالة إلكترونية إلى السيدة [[Keller]] من المدرسة.',
      ),
      points: [
        Phrase('Erklären Sie Ihr Problem.', 'اشرح مشكلتك.'),
        Phrase('Fragen Sie nach einem neuen Termin.', 'اسأل عن موعد جديد.'),
        Phrase(
          'Schreiben Sie, wann Sie Zeit haben.',
          'اكتب متى يكون لديك وقت.',
        ),
      ],
      model: [
        'Sehr geehrte Frau Keller,',
        'ich habe am Montag eine Prüfung, aber ich muss an diesem Tag arbeiten.',
        'Gibt es einen anderen Termin?',
        'Ich habe am Mittwoch ab 15 Uhr Zeit.',
        'Vielen Dank für Ihre Hilfe.',
        'Mit freundlichen Grüßen\nWalid Jebali',
      ],
      modelTranslation: 'السيدة كلر المحترمة، لديّ امتحان يوم الاثنين، لكن عليّ أن أعمل في ذلك اليوم. هل هناك موعد آخر؟ لديّ وقت يوم الأربعاء ابتداءً من الثالثة بعد الظهر. شكراً جزيلاً على مساعدتك. مع أطيب التحيات، وليد الجبالي',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ تحية صحيحة في رسالة رسمية إلى السيد [[Winkler]]؟',
          answer: 'Sehr geehrter Herr Winkler,',
          distractors: [
            'Sehr geehrte Herr Winkler,',
            'Sehr geehrter Herr Winkler!!',
            'Lieber Winkler,',
          ],
          optionsAreGerman: true,
          explanation: '[[Herr]] مذكّر: [[Sehr geehrter]]، ومع [[Frau]] نكتب [[Sehr geehrte]]. بعد الاسم فاصلة.',
        ),
      ],
      message: 'Sehr geehrter Herr Winkler,\nich habe morgen um neun Uhr ___ Termin bei Ihnen. Leider kann ich nicht kommen, weil ich arbeiten ___. ___ Sie mir bitte einen neuen Termin geben?\nMit freundlichen Grüßen\nDina Hamdi',
      gaps: [
        WritingGap(
          answer: 'einen',
          distractors: ['ein', 'eine'],
          explanation: '[[der Termin]] مذكّر، وبعد [[haben]] نستعمل [[Akkusativ]]: [[einen Termin]].',
        ),
        WritingGap(
          answer: 'muss',
          distractors: ['musst', 'müssen'],
          explanation: 'مع [[ich]]: [[muss]]، وبعد [[weil]] يأتي في الآخر.',
        ),
        WritingGap(
          answer: 'Könnten',
          distractors: ['Konnten', 'Könntet'],
          explanation:
              'الطلب المهذّب بـ[[Könnten Sie …?]]؛ أمّا [[konnten]] فللماضي.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a2-2-02',
      titleGerman: 'Die Heizung ist kaputt',
      title: 'التدفئة معطّلة',
      situation: Phrase(
        'In Ihrer Wohnung funktioniert die Heizung nicht. Schreiben Sie eine E-Mail an Ihren Vermieter, Herrn Brandt.',
        'التدفئة في شقتك لا تعمل. اكتب رسالة إلكترونية إلى صاحب البيت السيد [[Brandt]].',
      ),
      points: [
        Phrase('Erklären Sie das Problem.', 'اشرح ما المشكلة.'),
        Phrase('Bitten Sie um Hilfe.', 'اطلب المساعدة.'),
        Phrase(
          'Schreiben Sie, wann Sie zu Hause sind.',
          'اكتب متى تكون في البيت.',
        ),
      ],
      model: [
        'Sehr geehrter Herr Brandt,',
        'seit gestern funktioniert die Heizung in meiner Wohnung nicht. Es ist kalt.',
        'Könnten Sie bitte schnell einen Techniker schicken?',
        'Ich bin morgen ab 16 Uhr zu Hause.',
        'Vielen Dank im Voraus.',
        'Mit freundlichen Grüßen\nIbrahim Saleh',
      ],
      modelTranslation: 'السيد براندت المحترم، منذ أمس لا تعمل التدفئة في شقتي. الجو بارد. هل يمكنك أن ترسل فنّياً بسرعة من فضلك؟ سأكون في البيت غداً ابتداءً من الرابعة. شكراً مقدّماً. مع أطيب التحيات، إبراهيم صالح',
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة هي طلب مهذّب من صاحب البيت؟',
          answer: 'Könnten Sie bitte jemanden schicken?',
          distractors: [
            'Schick mir jemanden!',
            'Sie müssen jemanden schicken!',
            'Kannst du jemanden schicken?',
          ],
          optionsAreGerman: true,
          explanation: 'في الرسمي: [[Könnten Sie bitte …?]]. الأمر و[[du]] لا يناسبان صاحب البيت.',
        ),
      ],
      message: 'Sehr geehrte Frau Otto,\nin meiner Küche ___ das Licht nicht mehr. Ich habe die Lampe schon gewechselt, ___ es ist immer noch dunkel. Bitte rufen Sie ___ an.\nMit freundlichen Grüßen\nHedi Karoui',
      gaps: [
        WritingGap(
          answer: 'funktioniert',
          distractors: ['funktionieren', 'funktionierst'],
          explanation: '[[das Licht]] مفرد: الفعل ينتهي بـ[[-t]].',
        ),
        WritingGap(
          answer: 'aber',
          distractors: ['weil', 'dass'],
          explanation: '[[aber]] تربط جملتين متعاكستين، والفعل يبقى في المكان الثاني: [[es ist]].',
        ),
        WritingGap(
          answer: 'mich',
          distractors: ['mir', 'sich'],
          explanation: '[[anrufen]] مع [[Akkusativ]]: [[Rufen Sie mich an]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a2-2-03',
      titleGerman: 'Einladung zum Sommerfest',
      title: 'دعوة إلى حفلة الصيف',
      situation: Phrase(
        'Ihre Chefin, Frau Doktor Lindner, hat Sie zum Sommerfest der Firma eingeladen. Schreiben Sie ihr eine E-Mail.',
        'دعتك مديرتك الدكتورة [[Lindner]] إلى حفلة الصيف في الشركة. اكتب إليها رسالة إلكترونية.',
      ),
      points: [
        Phrase(
          'Bedanken Sie sich und sagen Sie, dass Sie kommen.',
          'اشكرها وقل إنك ستأتي.',
        ),
        Phrase(
          'Fragen Sie, ob Sie jemanden mitbringen können.',
          'اسأل هل يمكنك أن تُحضر شخصاً معك.',
        ),
        Phrase('Fragen Sie nach dem Weg.', 'اسأل عن الطريق.'),
      ],
      model: [
        'Sehr geehrte Frau Doktor Lindner,',
        'vielen Dank für die Einladung zum Sommerfest. Ich komme sehr gern.',
        'Darf ich meinen Mann mitbringen?',
        'Und könnten Sie mir bitte sagen, wie ich mit dem Bus zum Park komme?',
        'Mit freundlichen Grüßen\nRania Fakhri',
      ],
      modelTranslation: 'الدكتورة ليندنر المحترمة، شكراً جزيلاً على الدعوة إلى حفلة الصيف. سآتي بكل سرور. هل يجوز أن أُحضر زوجي؟ وهل يمكنك أن تقولي لي كيف أصل بالحافلة إلى الحديقة من فضلك؟ مع أطيب التحيات، رانية فخري',
      choices: [
        MultipleChoiceExercise(
          prompt: 'كيف تشكر مديرتك على الدعوة؟',
          answer: 'Vielen Dank für Ihre Einladung.',
          distractors: [
            'Danke für deine Einladung!',
            'Vielen Dank auf Ihre Einladung.',
            'Vielen Dank für ihre Einladung.',
          ],
          optionsAreGerman: true,
          explanation: '[[danken für]] مع [[Akkusativ]]، و[[Ihre]] بحرف كبير في المخاطبة الرسمية.',
        ),
      ],
      message: 'Sehr geehrter Herr Roth,\nvielen Dank ___ die Einladung. Leider kann ich nicht kommen, ___ ich bin an diesem Tag in Köln. Ich hoffe, ___ das Fest schön wird.\nMit freundlichen Grüßen\nNour Ayari',
      gaps: [
        WritingGap(
          answer: 'für',
          distractors: ['zu', 'auf'],
          explanation: '[[Dank für]] مع [[Akkusativ]]: [[für die Einladung]].',
        ),
        WritingGap(
          answer: 'denn',
          distractors: ['weil', 'dass'],
          explanation:
              'الفعل [[bin]] في المكان الثاني، إذن [[denn]] لا [[weil]].',
        ),
        WritingGap(
          answer: 'dass',
          distractors: ['das', 'ob'],
          explanation:
              'بعد [[Ich hoffe]] تأتي جملة بـ[[dass]]، والفعل في آخرها.',
        ),
      ],
    ),
    ...schreibenA2Part2Daily,
  ],
);
