import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_b2_2_daily.dart';

/// الكتابة B2، الجزء 2 (الشكل في `docs/schreiben_plan.md`).
const schreibenB2Part2 = WritingPart(
  id: 'schreiben-b2-2',
  levelCode: 'B2',
  number: 2,
  kind: WritingKind.message,
  minWords: 100,
  maxWords: 100,
  minutes: 25,
  opening: [
    Phrase(
      'ich wende mich heute mit einem Anliegen an Sie.',
      'أتوجّه إليكم اليوم بطلب.',
    ),
    Phrase(
      'bezugnehmend auf unser Gespräch vom Montag …',
      'إشارةً إلى حديثنا يوم الاثنين…',
    ),
    Phrase(
      'ich möchte Sie darüber informieren, dass …',
      'أودّ أن أُعلمكم بأن…',
    ),
  ],
  body: [
    Phrase(
      'Ich bitte Sie um Verständnis für meine Situation.',
      'أرجو منكم تفهّم وضعي.',
    ),
    Phrase('Mir ist bewusst, dass …', 'أدرك أن…'),
    Phrase('Ich könnte mir vorstellen, … zu …', 'يمكنني أن أتصوّر أن…'),
    Phrase('Selbstverständlich bin ich bereit, …', 'أنا مستعدّ طبعاً لـ…'),
  ],
  closing: [
    Phrase(
      'Für Rückfragen stehe ich Ihnen gern zur Verfügung.',
      'أنا في خدمتكم لأيّ سؤال.',
    ),
    Phrase(
      'Ich hoffe, dass wir eine gute Lösung finden.',
      'آمل أن نجد حلّاً جيداً.',
    ),
    Phrase('Mit besten Grüßen', 'مع أفضل التحيات (رسمية)'),
  ],
  checklist: [
    'كتبت حوالي 100 كلمة وعالجت النقاط الأربع.',
    'رتّبت النقاط ترتيباً منطقياً يناسب الرسالة.',
    'الأسلوب مهذّب: [[Konjunktiv II]] في الطلبات، ولا لوم.',
    'في الرسالة تحية وتحية ختام.',
  ],
  orderRule: 'الترتيب: التحية، ثم سبب الكتابة، ثم شرح الوضع، ثم التفهّم، ثم الاقتراح أو الطلب، ثم الختام والاسم.',
  units: [
    WritingUnit(
      id: 'schreiben-b2-2-01',
      titleGerman: 'Eine Fortbildung verschieben',
      title: 'تأجيل دورة تدريبية',
      situation: Phrase(
        'Sie arbeiten in einem Reisebüro. Ihre Vorgesetzte, Frau Albrecht, hat Sie für nächste Woche zu einer Fortbildung angemeldet. Sie können aber nicht teilnehmen. Schreiben Sie ihr eine Nachricht.',
        'تعمل في وكالة أسفار. سجّلتك مديرتك السيدة [[Albrecht]] في دورة تدريبية الأسبوع القادم، لكنك لا تستطيع أن تشارك. اكتب إليها رسالة.',
      ),
      points: [
        Phrase(
          'Bitten Sie um Verständnis für Ihre Absage.',
          'اطلب تفهّم اعتذارك.',
        ),
        Phrase(
          'Beschreiben Sie, warum Sie nicht teilnehmen können.',
          'صف لماذا لا تستطيع أن تشارك.',
        ),
        Phrase(
          'Zeigen Sie, dass Ihnen die Fortbildung wichtig ist.',
          'بيّن أن الدورة مهمّة عندك.',
        ),
        Phrase(
          'Machen Sie einen Vorschlag für einen späteren Zeitpunkt.',
          'اقترح وقتاً لاحقاً.',
        ),
      ],
      model: [
        'Sehr geehrte Frau Albrecht,',
        'vielen Dank, dass Sie mich für die Fortbildung in der nächsten Woche angemeldet haben. Leider muss ich absagen und bitte Sie dafür um Verständnis.',
        'Mein Vater wird am Dienstag operiert, und außer mir kann sich niemand um ihn kümmern. Ich habe davon erst gestern erfahren.',
        'Das bedaure ich sehr, denn gerade das neue Buchungssystem ist für meine Arbeit wichtig. Mir ist auch bewusst, dass die Anmeldung Geld gekostet hat.',
        'Wie ich gesehen habe, findet derselbe Kurs im Oktober noch einmal statt. Vielleicht könnte Herr Simon jetzt meinen Platz übernehmen, und ich nehme dann im Herbst teil.',
        'Ich hoffe, dass diese Lösung für Sie in Ordnung ist.',
        'Mit besten Grüßen\nHatem Sassi',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تعبّر عن الأسف بأسلوب رسمي؟',
          answer: 'Ich bedaure sehr, dass ich nicht teilnehmen kann.',
          distractors: [
            'Zu blöd, dass ich nicht kann.',
            'Pech gehabt, ich komme nicht.',
            'Mir ist egal, ob ich komme.',
          ],
          optionsAreGerman: true,
          explanation: '[[bedauern]] فعل رسمي مع جملة [[dass]]. الجمل الأخرى عامّية أو غير مهذّبة.',
        ),
      ],
      message: 'Sehr geehrter Herr Franke,\naufgrund ___ Erkrankung kann ich am Seminar nicht teilnehmen. Ich wäre Ihnen dankbar, wenn Sie mir die Unterlagen zuschicken ___. Für die Umstände möchte ich mich ___.\nMit besten Grüßen\nAsma Belhadj',
      gaps: [
        WritingGap(
          answer: 'einer',
          distractors: ['eine', 'einem'],
          explanation: '[[aufgrund]] مع [[Genitiv]]: [[die Erkrankung]] ← [[einer Erkrankung]].',
        ),
        WritingGap(
          answer: 'könnten',
          distractors: ['konnten', 'gekonnt'],
          explanation: 'بعد [[Ich wäre dankbar, wenn]] يأتي [[Konjunktiv II]].',
        ),
        WritingGap(
          answer: 'entschuldigen',
          distractors: ['zu entschuldigen', 'entschuldigt'],
          explanation: 'بعد [[möchte]] يأتي المصدر بلا [[zu]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b2-2-02',
      titleGerman: 'Zu viele Spätschichten',
      title: 'نوبات مسائية كثيرة',
      situation: Phrase(
        'Sie arbeiten in einem Supermarkt und haben im letzten Monat fast nur spät gearbeitet. Schreiben Sie eine Nachricht an Ihren Filialleiter, Herrn Dietrich.',
        'تعمل في متجر كبير، وكان عملك في الشهر الماضي مسائياً كلّه تقريباً. اكتب رسالة إلى مدير الفرع السيد [[Dietrich]].',
      ),
      points: [
        Phrase('Erklären Sie den Grund Ihrer Nachricht.', 'اشرح سبب رسالتك.'),
        Phrase(
          'Beschreiben Sie die Folgen für Ihren Alltag.',
          'صف النتائج على حياتك اليومية.',
        ),
        Phrase(
          'Zeigen Sie Verständnis für die Situation im Markt.',
          'أظهر تفهّمك لوضع المتجر.',
        ),
        Phrase(
          'Machen Sie einen Vorschlag für den nächsten Plan.',
          'قدّم اقتراحاً للجدول القادم.',
        ),
      ],
      model: [
        'Sehr geehrter Herr Dietrich,',
        'ich wende mich mit einer Bitte an Sie: Im letzten Monat hatte ich vierzehn Spätschichten und nur zwei Frühschichten.',
        'Für mich ist das auf Dauer sehr schwierig. Ich komme erst gegen elf Uhr nach Hause und sehe meine Kinder unter der Woche kaum noch. Außerdem musste ich meinen Deutschkurs abbrechen.',
        'Ich weiß natürlich, dass zurzeit zwei Kolleginnen krank sind und dass Sie den Plan unter schwierigen Bedingungen machen.',
        'Dennoch würde ich mir eine gerechtere Verteilung wünschen. Mein Vorschlag wäre, dass wir wöchentlich zwischen Früh- und Spätschicht wechseln. An Samstagen könnte ich dafür öfter einspringen.',
        'Gern bespreche ich das auch persönlich mit Ihnen.',
        'Mit besten Grüßen\nNesrine Khelifi',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تظهر تفهّماً لوضع المدير؟',
          answer: 'Mir ist bewusst, dass Sie wenig Personal haben.',
          distractors: [
            'Es ist Ihre Schuld, dass Personal fehlt.',
            'Sie hätten mehr Personal suchen müssen.',
            'Das Personal interessiert mich nicht.',
          ],
          optionsAreGerman: true,
          explanation: '[[Mir ist bewusst, dass …]] تعني أدرك أن…، وتخفّف الشكوى قبل الطلب.',
        ),
      ],
      message: 'Sehr geehrte Frau Busch,\nseit das neue Programm benutzt ___, dauert unsere Arbeit deutlich länger. Ich verstehe, dass sich das Team erst daran ___ muss. Könnten wir ___ eine kurze Schulung organisieren?\nMit besten Grüßen\nZied Chaabane',
      gaps: [
        WritingGap(
          answer: 'wird',
          distractors: ['werden', 'worden ist'],
          explanation:
              'المبني للمجهول في الحاضر: [[das Programm wird benutzt]]، مفرد.',
        ),
        WritingGap(
          answer: 'gewöhnen',
          distractors: ['gewohnt', 'zu gewöhnen'],
          explanation: '[[sich gewöhnen an]] مع [[muss]]: المصدر بلا [[zu]].',
        ),
        WritingGap(
          answer: 'eventuell',
          distractors: ['eigentlich nicht', 'kaum'],
          explanation: '[[eventuell]] تعني ربما، وتجعل الاقتراح أكثر أدباً. [[kaum]] تنفي المعنى تقريباً.',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-b2-2-03',
      titleGerman: 'Eine Präsentation im Praktikum',
      title: 'عرض في التدريب المهني',
      situation: Phrase(
        'Sie sind Praktikantin oder Praktikant in einem Architekturbüro und sollen am Freitag eine Präsentation halten. Sie sind noch nicht fertig. Schreiben Sie eine Nachricht an Ihre Betreuerin, Frau Doktor Seidel.',
        'أنت متدرّب في مكتب هندسة معمارية، وعليك أن تقدّم عرضاً يوم الجمعة، ولم تنتهِ بعد. اكتب رسالة إلى المشرفة عليك الدكتورة [[Seidel]].',
      ),
      points: [
        Phrase('Informieren Sie sie über das Problem.', 'أخبرها بالمشكلة.'),
        Phrase(
          'Beschreiben Sie, was Sie schon gemacht haben.',
          'صف ما أنجزته حتى الآن.',
        ),
        Phrase('Bitten Sie um konkrete Hilfe.', 'اطلب مساعدة محدّدة.'),
        Phrase('Schlagen Sie einen neuen Termin vor.', 'اقترح موعداً جديداً.'),
      ],
      model: [
        'Sehr geehrte Frau Doktor Seidel,',
        'ich möchte Sie darüber informieren, dass meine Präsentation bis Freitag leider nicht vollständig fertig wird. Es tut mir leid, dass ich mich erst jetzt melde.',
        'Den ersten Teil über die Geschichte des Gebäudes habe ich bereits abgeschlossen, und auch die Fotos sind bearbeitet.',
        'Schwierigkeiten habe ich jedoch mit den Kosten, weil mir einige Zahlen aus dem letzten Jahr fehlen. Könnten Sie mir vielleicht sagen, wer mir diese Unterlagen geben kann?',
        'Wenn es für Sie möglich ist, würde ich die Präsentation gern auf den folgenden Dienstag verschieben. Bis dahin schaffe ich es ganz sicher.',
        'Vielen Dank für Ihre Unterstützung!',
        'Mit besten Grüßen\nEya Mabrouk',
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'أيّ جملة تطلب مساعدة محدّدة بأدب؟',
          answer: 'Könnten Sie mir den Plan noch einmal schicken?',
          distractors: [
            'Helfen Sie mir endlich!',
            'Ich brauche irgendwie Hilfe.',
            'Hast du den Plan für mich?',
          ],
          optionsAreGerman: true,
          explanation: 'الطلب الواضح يذكر الشيء نفسه: [[den Plan schicken]]، والأدب بـ[[Könnten Sie]].',
        ),
      ],
      message: 'Sehr geehrter Herr Kaiser,\nbis gestern habe ich ___ dem Bericht gearbeitet. Er ist fast fertig, es ___ nur noch die Tabellen. Hätten Sie morgen kurz Zeit, um ihn mit mir ___?\nMit besten Grüßen\nAziz Mhiri',
      gaps: [
        WritingGap(
          answer: 'an',
          distractors: ['auf', 'bei'],
          explanation: '[[arbeiten an]] مع [[Dativ]]: [[an dem Bericht]].',
        ),
        WritingGap(
          answer: 'fehlen',
          distractors: ['fehlt', 'mangelt'],
          explanation: 'الفاعل [[die Tabellen]] جمع، والفعل يتبعه: [[fehlen]].',
        ),
        WritingGap(
          answer: 'durchzugehen',
          distractors: ['durchgehen', 'zu durchgehen'],
          explanation: 'مع فعل منفصل تأتي [[zu]] في الوسط: [[durchzugehen]].',
        ),
      ],
    ),
    ...schreibenB2Part2Daily,
  ],
);
