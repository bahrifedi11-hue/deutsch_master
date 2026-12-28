import '../../models/exercise.dart';
import '../../models/lesson.dart';
import '../../models/writing.dart';
import 'schreiben_a1_1_daily.dart';

/// الكتابة A1، الجزء 1 (الشكل في `docs/schreiben_plan.md`).
const schreibenA1Part1 = WritingPart(
  id: 'schreiben-a1-1',
  levelCode: 'A1',
  number: 1,
  kind: WritingKind.form,
  minWords: 0,
  maxWords: 0,
  minutes: 5,
  opening: [],
  body: [
    Phrase('der Familienname', 'اسم العائلة'),
    Phrase('der Vorname', 'الاسم الشخصي'),
    Phrase('das Geburtsdatum', 'تاريخ الميلاد'),
    Phrase('der Geburtsort', 'مكان الميلاد'),
    Phrase('die Staatsangehörigkeit', 'الجنسية'),
    Phrase('die Postleitzahl (PLZ)', 'الرمز البريدي'),
    Phrase('der Wohnort', 'مكان السكن (المدينة)'),
    Phrase('die Zahlungsweise', 'طريقة الدفع'),
    Phrase('ankreuzen', 'وضع علامة على الاختيار الصحيح'),
    Phrase('die Unterschrift', 'التوقيع'),
  ],
  closing: [],
  checklist: [
    'قرأت النص كله قبل أن أملأ الخانات.',
    'كتبت في كل خانة المعلومة المطلوبة فقط، بلا جملة كاملة.',
    'كتبت التاريخ بهذا الترتيب: اليوم، الشهر، السنة.',
    'كتبت الأسماء والمدن بحرف كبير.',
  ],
  units: [
    WritingUnit(
      id: 'schreiben-a1-1-01',
      titleGerman: 'Anmeldung zum Sprachkurs',
      title: 'التسجيل في دورة لغة',
      situation: Phrase(
        'Ihr Freund Karim Haddad kommt aus Tunesien und wohnt seit drei Monaten in Leipzig, in der Gartenstraße 12. Er ist am 14. Mai 1998 in Sousse geboren und arbeitet als Koch. Er möchte einen Deutschkurs machen. Am Vormittag arbeitet er, deshalb möchte er am Abend lernen. Er bezahlt mit Karte. Helfen Sie ihm und schreiben Sie die fünf fehlenden Informationen in das Formular.',
        'صديقك كريم حداد من تونس، ويسكن منذ ثلاثة أشهر في [[Leipzig]]، في شارع [[Gartenstraße]] رقم 12. وُلد في 14 مايو 1998 في سوسة، ويعمل طبّاخاً. يريد أن يتعلّم الألمانية في دورة. يعمل في الصباح، ولذلك يريد أن يتعلّم في المساء. يدفع بالبطاقة. ساعده واكتب المعلومات الخمس الناقصة في الاستمارة.',
      ),
      fields: [
        WritingField(
          'Familienname, Vorname',
          'اسم العائلة، الاسم الشخصي',
          given: 'Haddad, Karim',
        ),
        WritingField(
          'Geburtsdatum',
          'تاريخ الميلاد (يوم، شهر، سنة)',
          answers: [
            '14.05.1998',
            '14.5.1998',
            '14.05.98',
            '14.5.98',
            '14. Mai 1998',
            '14 Mai 1998',
          ],
          explanation:
              'التاريخ بالألمانية: اليوم ثم الشهر ثم السنة، وبينها نقطة.',
        ),
        WritingField(
          'Geburtsort',
          'مكان الميلاد (المدينة)',
          answers: ['Sousse'],
          explanation: '[[geboren in]] يعني مكان الميلاد، لا مكان السكن الآن.',
        ),
        WritingField(
          'Straße, Hausnummer',
          'الشارع ورقم المنزل',
          given: 'Gartenstraße 12',
        ),
        WritingField(
          'Wohnort',
          'مكان السكن',
          answers: ['Leipzig'],
          explanation:
              '[[Wohnort]] هو المدينة التي يسكن فيها: [[wohnt … in Leipzig]].',
        ),
        WritingField(
          'Beruf',
          'المهنة',
          answers: ['Koch'],
          explanation: 'بعد [[arbeitet als]] تأتي المهنة، بلا أداة.',
        ),
        WritingField(
          'Kurszeit (Vormittag / Abend)',
          'وقت الدورة (الصباح / المساء)',
          answers: ['Abend', 'am Abend', 'abends'],
          explanation: 'في الصباح يعمل، و[[deshalb]] تربط السبب بالنتيجة: يتعلّم في المساء.',
        ),
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[Geburtsort]]؟',
          answer: 'Tunis',
          distractors: ['12.03.2001', 'tunesisch', 'Berliner Straße 4'],
          optionsAreGerman: true,
          explanation:
              '[[der Ort]] هو المكان: تكتب مدينة، لا تاريخاً ولا جنسية.',
        ),
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[Staatsangehörigkeit]]؟',
          answer: 'marokkanisch',
          distractors: ['Marrakesch', 'Arabisch', 'ledig'],
          optionsAreGerman: true,
          explanation:
              'الجنسية صفة من اسم البلد: [[Marokko]] ← [[marokkanisch]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a1-1-02',
      titleGerman: 'Anmeldung im Sportverein',
      title: 'التسجيل في نادٍ رياضي',
      situation: Phrase(
        'Ihre Nachbarin Lena Vogt ist 34 Jahre alt und möchte im Sportverein schwimmen. Ihre Tochter Mia ist sieben und möchte auch mitmachen. Lena arbeitet von Montag bis Freitag bis 18 Uhr, sie hat nur am Samstag Zeit. Sie möchte am 1. März anfangen. Ihre Telefonnummer ist 0341 55 27 80. Lena hat kein Konto bei der Bank in Leipzig und bezahlt immer bar. Helfen Sie ihr und schreiben Sie die fünf fehlenden Informationen in das Formular.',
        'جارتك [[Lena Vogt]] عمرها 34 سنة، وتريد أن تسبح في النادي الرياضي. ابنتها [[Mia]] عمرها سبع سنوات، وتريد أن تشارك أيضاً. تعمل [[Lena]] من الاثنين إلى الجمعة حتى السادسة مساءً، ولا وقت لها إلا يوم السبت. تريد أن تبدأ في الأول من مارس. رقم هاتفها 0341 55 27 80. ليس لها حساب في البنك في [[Leipzig]]، وتدفع دائماً نقداً. ساعدها واكتب المعلومات الخمس الناقصة في الاستمارة.',
      ),
      fields: [
        WritingField('Name', 'الاسم', given: 'Lena Vogt'),
        WritingField(
          'Sportart',
          'نوع الرياضة',
          answers: ['Schwimmen'],
          explanation:
              'الفعل [[schwimmen]] يصير اسماً بحرف كبير: [[das Schwimmen]].',
        ),
        WritingField(
          'Anzahl der Personen',
          'عدد الأشخاص',
          answers: ['2', 'zwei'],
          explanation: '[[auch]] تعني أيضاً: البنت تشارك مع أمها، فالعدد 2.',
        ),
        WritingField('Alter des Kindes', 'عمر الطفل', given: '7'),
        WritingField(
          'Wochentag',
          'يوم الأسبوع',
          answers: ['Samstag', 'am Samstag', 'samstags', 'Sonnabend'],
          explanation: '[[nur am Samstag]]: كلمة [[nur]] تعني فقط، ومع الأيام نستعمل [[am]].',
        ),
        WritingField(
          'Beginn',
          'البداية',
          answers: [
            '01.03.',
            '1.3.',
            '1. März',
            '01.03',
            '1.3',
            '1 März',
            'am 1. März',
          ],
          explanation: '[[anfangen]] و[[beginnen]] لهما المعنى نفسه، و[[der Beginn]] هو تاريخ البداية.',
        ),
        WritingField('Telefon', 'الهاتف', given: '0341 55 27 80'),
        WritingField(
          'Zahlungsweise (bar / Karte)',
          'طريقة الدفع (نقداً / بالبطاقة)',
          answers: ['bar'],
          explanation: '[[bar bezahlen]] يعني الدفع نقداً.',
        ),
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[Anzahl der Personen]]؟',
          answer: '3',
          distractors: ['Frau Vogt', 'am Montag', '0341 55 27'],
          optionsAreGerman: true,
          explanation: '[[die Anzahl]] تعني العدد، فالجواب رقم.',
        ),
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[Familienstand]]؟',
          answer: 'verheiratet',
          distractors: ['Tochter', 'Familie Vogt', '34'],
          optionsAreGerman: true,
          explanation: '[[der Familienstand]] هو الحالة العائلية: [[ledig]] أو [[verheiratet]].',
        ),
      ],
    ),
    WritingUnit(
      id: 'schreiben-a1-1-03',
      titleGerman: 'Zimmer reservieren',
      title: 'حجز غرفة',
      situation: Phrase(
        'Ihre Kollegin Sara Winter fährt mit ihrem Mann nach Bremen. Sie kommen am Freitag, dem 6. Juni, an und bleiben zwei Nächte. Sie möchten ein Doppelzimmer mit Bad. Frau Winter kommt mit dem Auto und braucht einen Parkplatz. Sie möchten im Hotel frühstücken. Am Abend essen sie in der Stadt. Helfen Sie Frau Winter und schreiben Sie die fünf fehlenden Informationen in das Formular.',
        'زميلتك [[Sara Winter]] تسافر مع زوجها إلى [[Bremen]]. يصلان يوم الجمعة 6 يونيو ويبقيان ليلتين. يريدان غرفة مزدوجة بحمّام. تأتي السيدة [[Winter]] بالسيارة وتحتاج إلى موقف. يريدان الفطور في الفندق، وفي المساء يأكلان في المدينة. ساعد السيدة [[Winter]] واكتب المعلومات الخمس الناقصة في الاستمارة.',
      ),
      fields: [
        WritingField('Name', 'الاسم', given: 'Sara Winter'),
        WritingField(
          'Ankunft',
          'الوصول',
          answers: [
            '06.06.',
            '6.6.',
            '6. Juni',
            '06.06',
            '6.6',
            '6 Juni',
            'am 6. Juni',
            'Freitag, 6. Juni',
          ],
          explanation: '[[ankommen]] هو الوصول، ومنه الاسم [[die Ankunft]].',
        ),
        WritingField(
          'Abreise',
          'المغادرة',
          answers: [
            '08.06.',
            '8.6.',
            '8. Juni',
            '08.06',
            '8.6',
            '8 Juni',
            'am 8. Juni',
            'Sonntag, 8. Juni',
          ],
          explanation: 'ليلتان بعد 6 يونيو: المغادرة في 8 يونيو.',
        ),
        WritingField(
          'Anzahl der Personen',
          'عدد الأشخاص',
          answers: ['2', 'zwei'],
          explanation: '[[mit ihrem Mann]]: هي وزوجها، أي شخصان.',
        ),
        WritingField(
          'Zimmer (Einzelzimmer / Doppelzimmer)',
          'الغرفة (مفردة / مزدوجة)',
          answers: ['Doppelzimmer', 'ein Doppelzimmer'],
          explanation: '[[doppelt]] تعني مضاعف: [[das Doppelzimmer]] لشخصين، و[[das Einzelzimmer]] لشخص واحد.',
        ),
        WritingField('Parkplatz', 'موقف السيارة', given: 'ja'),
        WritingField(
          'Frühstück (ja / nein)',
          'الفطور (نعم / لا)',
          answers: ['ja'],
          explanation: '[[Sie möchten im Hotel frühstücken]]: يريدان الفطور، والعشاء فقط خارج الفندق.',
        ),
      ],
      choices: [
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[Abreise]]؟',
          answer: '12.08.',
          distractors: ['Bremen', 'mit dem Zug', 'Doppelzimmer'],
          optionsAreGerman: true,
          explanation: '[[die Abreise]] هي المغادرة، فالجواب تاريخ.',
        ),
        MultipleChoiceExercise(
          prompt: 'ماذا تكتب في خانة [[PLZ, Ort]]؟',
          answer: '28195 Bremen',
          distractors: ['Bremen 0421', 'Hafenstraße 8', 'Bremen, Deutschland'],
          optionsAreGerman: true,
          explanation:
              '[[PLZ]] اختصار [[Postleitzahl]]: خمسة أرقام قبل اسم المدينة.',
        ),
      ],
    ),
    ...schreibenA1Part1Daily,
  ],
);
