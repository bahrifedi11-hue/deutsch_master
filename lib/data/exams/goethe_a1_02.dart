import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe A1 – رقم 2».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheA1Exam02 = PracticeExam(
  id: 'goethe-a1-02',
  format: ExamFormat.goethe,
  levelCode: 'A1',
  number: 2,
  sections: [
    ListeningSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Was macht deine Schwester? Ist sie Lehrerin?'),
                ListeningLine(
                  'Nein, unsere Mutter ist Lehrerin. Meine Schwester ist Ärztin in einem Krankenhaus.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Was ist die Schwester von Beruf?',
                options: ['Ärztin', 'Lehrerin', 'Verkäuferin'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Die Jacke ist schön. Gibt es sie auch in Blau?'),
                ListeningLine(
                  'Leider nein, nur in Schwarz und in Grün.',
                  voice: 1,
                ),
                ListeningLine('Dann nehme ich die grüne.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Welche Farbe hat die Jacke?',
                options: ['schwarz', 'grün', 'blau'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Zwei Karten für den Film um acht, bitte.'),
                ListeningLine(
                  'Acht Uhr ist schon voll. Es gibt noch Karten für zehn Uhr.',
                  voice: 1,
                ),
                ListeningLine('Gut, dann zehn Uhr.'),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Wann sehen die Leute den Film?',
                options: ['um 18 Uhr', 'um 20 Uhr', 'um 22 Uhr'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie ist deine neue Telefonnummer?'),
                ListeningLine(
                  'Null eins sieben zwei, vier vier, neun acht.',
                  voice: 1,
                ),
                ListeningLine('Neun acht am Ende?'),
                ListeningLine('Ja, genau.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                question: 'Wie ist das Ende der Nummer?',
                options: ['89', '98', '78'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, wo ist hier eine Apotheke?'),
                ListeningLine(
                  'Gehen Sie geradeaus bis zur Post. Die Apotheke ist neben der Post.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                question: 'Wo ist die Apotheke?',
                options: ['neben der Post', 'im Bahnhof', 'hinter der Schule'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schenken wir Oma? Blumen?'),
                ListeningLine(
                  'Blumen hat sie viele. Sie liest gern. Kaufen wir ihr ein Buch!',
                  voice: 1,
                ),
                ListeningLine('Gute Idee.'),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                question: 'Was bekommt die Oma?',
                options: ['Blumen', 'Schokolade', 'ein Buch'],
                answer: 2,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Damen und Herren, wir landen in zwanzig Minuten in München. Dort scheint die Sonne, es sind achtzehn Grad.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'In München ist das Wetter schön.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, der kleine Max sucht seine Eltern. Er wartet an der Kasse eins. Bitte kommen Sie schnell!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                statement: 'Max wartet am Eingang.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Gäste, das Frühstück gibt es heute im Garten, von sieben bis zehn Uhr. Das Restaurant öffnet erst am Abend.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Man kann jetzt im Restaurant frühstücken.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Fahrgäste, dieser Bus fährt nur bis zum Rathaus. Zum Zoo nehmen Sie dort bitte die Linie fünf.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                statement: 'Zum Zoo muss man am Rathaus umsteigen.',
                answer: true,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Ben, hier ist Lisa. Ich komme heute nicht zum Training, ich habe Fieber. Sag das bitte auch dem Trainer. Danke!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Warum kommt Lisa nicht?',
                options: [
                  'Sie muss arbeiten.',
                  'Sie ist krank.',
                  'Sie hat Besuch.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, Herr Nowak. Hier ist die Firma Hansen. Wir möchten Sie gern kennenlernen. Können Sie am Dienstag um neun Uhr zu uns kommen?',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                question: 'Wann soll Herr Nowak kommen?',
                options: ['am Montag', 'am Donnerstag', 'am Dienstag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Papa, ich bin\'s, Marie. Ich bin am Bahnhof, aber meine Tasche ist noch im Zug! Kannst du mich bitte abholen?',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                question: 'Was ist das Problem?',
                options: [
                  'Die Tasche ist weg.',
                  'Das Handy ist kaputt.',
                  'Der Zug ist weg.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist Pizza Napoli. Ihre Pizza kommt leider später, erst um zwanzig Uhr dreißig. Dafür bekommen Sie eine Cola gratis.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h14',
                question: 'Wann kommt die Pizza?',
                options: ['um 20:00 Uhr', 'um 20:30 Uhr', 'um 21:30 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Jana, hier ist Tim. Am Samstag machen wir einen Ausflug. Wir treffen uns nicht bei mir, sondern an der Schule. Bring bitte Wasser mit!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h15',
                question: 'Wo treffen sich Jana und Tim?',
                options: ['bei Tim', 'am See', 'an der Schule'],
                answer: 2,
              ),
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 25),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'Nachricht',
              body: 'Hallo Karim,\n\nich bin seit Montag in Dresden. Das Hotel ist gut, aber das Zimmer ist sehr laut, denn die Straße ist direkt vor dem Fenster. Heute habe ich ein Museum besucht. Morgen fahre ich mit dem Schiff. Am Sonntag bin ich wieder zu Hause.\n\nLiebe Grüße\nInes',
            ),
            ReadingText(
              heading: 'E-Mail',
              body: 'Liebe Frau Roth,\n\nich kann nächste Woche leider nicht arbeiten. Mein Sohn ist krank und muss im Bett bleiben. Meine Kollegin Frau Lang arbeitet für mich. Am 15. März komme ich wieder.\n\nMit freundlichen Grüßen\nPeter Vogt',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement: 'Ines findet ihr Zimmer ruhig.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement: 'Ines macht morgen eine Fahrt mit dem Schiff.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement: 'Ines kommt am Sonntag nach Hause.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Peter Vogt ist krank.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Frau Lang arbeitet nächste Woche für Peter Vogt.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الموقف. أيّ إعلان يناسبه: a أو b؟',
          texts: [],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Sie möchten am Sonntag mit Freunden frühstücken.',
              options: [
                'Café Morgenrot: Frühstück jeden Tag ab 8 Uhr, auch am Wochenende',
                'Café Luna: Kuchen und Eis, Montag bis Freitag 14–19 Uhr',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Sie suchen ein altes Fahrrad für wenig Geld.',
              options: [
                'Radhaus Speed: die neuen Modelle, ab 900 €',
                'Flohmarkt am Fluss: Räder, Möbel, Bücher, alles gebraucht und billig',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Sie möchten Ihre Bluse waschen lassen.',
              options: [
                'Reinigung Blitz: Ihre Kleidung sauber in 24 Stunden',
                'Modehaus Klara: Blusen und Hosen, 20 % billiger',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Sie haben am Wochenende Zahnschmerzen.',
              options: [
                'Zahnarzt Dr. Berg: Termine nur Montag bis Donnerstag',
                'Zahnarzt Dr. Feld: Notdienst Samstag und Sonntag, 10–16 Uhr',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l10',
              question:
                  'Sie möchten mit zwei kleinen Kindern in Urlaub fahren.',
              options: [
                'Hof Sonnenschein: Zimmer für Familien, viele Tiere, Spielplatz',
                'Hotel Royal: Ruhe und Wellness, nur für Erwachsene',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'Im Bus',
              body: 'Bitte nicht mit dem Fahrer sprechen. Karten gibt es am Automaten.',
            ),
            ReadingText(
              heading: 'Im Haus',
              body: 'Liebe Nachbarn, heute von 9 bis 12 Uhr gibt es kein Wasser. Die Hausverwaltung',
            ),
            ReadingText(
              heading: 'Im Kaufhaus',
              body: 'Kinderkleidung jetzt im 2. Stock! Im 1. Stock finden Sie Schuhe und Taschen.',
            ),
            ReadingText(
              heading: 'An der Kasse im Museum',
              body: 'Studenten zahlen 4 Euro, Erwachsene 8 Euro. Kinder unter 6 Jahren zahlen nichts.',
            ),
            ReadingText(
              heading: 'Im Park',
              body: 'Hunde dürfen hier nicht frei laufen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l11',
              statement: 'Man kauft die Karten beim Fahrer.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l12',
              statement: 'Um 14 Uhr gibt es wieder Wasser.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l13',
              statement: 'Schuhe findet man im 2. Stock.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l14',
              statement: 'Ein Kind mit fünf Jahren kommt gratis ins Museum.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l15',
              statement: 'Im Park sind Hunde ganz verboten.',
              answer: false,
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        WritingTask(
          id: 'form',
          title: 'Teil 1',
          instruction:
              'اقرأ عن الشخص، ثم أكمل المعلومات الخمس الناقصة في الاستمارة.',
          prompt: 'Ihr Freund Marek Kowalski macht eine Reise. Er möchte mit seiner Frau und seiner Tochter (4 Jahre) nach Salzburg fahren. Marek wohnt in Graz, Bahnhofstraße 3. Seine Telefonnummer ist 0664 218. Sie wollen am 12. Juli fahren und fünf Nächte bleiben. Helfen Sie Marek mit dem Formular.',
          points: [],
          targetWords: 5,
          fields: [
            TextQuestion(id: 'f1', question: 'Vorname', accepted: ['Marek']),
            TextQuestion(id: 'f2', question: 'Wohnort', accepted: ['Graz']),
            TextQuestion(
              id: 'f3',
              question: 'Zahl der Personen',
              accepted: ['3', 'drei', '3 Personen'],
            ),
            TextQuestion(
              id: 'f4',
              question: 'Reiseziel',
              accepted: ['Salzburg'],
            ),
            TextQuestion(
              id: 'f5',
              question: 'Wie viele Nächte?',
              accepted: ['5', 'fünf', '5 Nächte', 'fünf Nächte'],
            ),
          ],
        ),
        WritingTask(
          id: 'w1',
          title: 'Teil 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie können morgen nicht zum Deutschkurs kommen. Schreiben Sie Ihrer Lehrerin, Frau Klein.',
          points: [
            'Entschuldigen Sie sich.',
            'Warum können Sie nicht kommen?',
            'Fragen Sie nach den Hausaufgaben.',
          ],
          targetWords: 30,
          model: 'Liebe Frau Klein,\n\nes tut mir leid, ich kann morgen nicht zum Deutschkurs kommen. Ich habe einen Termin beim Arzt. Was sind die Hausaufgaben? Können Sie mir bitte eine E-Mail schreiben? Am Donnerstag bin ich wieder da.\n\nMit freundlichen Grüßen\nLeila Mansour',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Sich vorstellen',
          instruction: 'قدّم نفسك. الكلمات في البطاقة تساعدك.',
          prompt: 'Stellen Sie sich vor.',
          points: [
            'Name?',
            'Alter?',
            'Land?',
            'Wohnort?',
            'Sprachen?',
            'Beruf?',
            'Hobby?',
          ],
          phrases: [
            'Mein Name ist …',
            'Von Beruf bin ich …',
            'Meine Telefonnummer ist …',
          ],
          model: [
            ListeningLine(
              'Hallo, mein Name ist Leila Mansour. Ich buchstabiere: M-A-N-S-O-U-R. Ich bin 31 Jahre alt. Ich komme aus Marokko, aber ich wohne in Lyon. Meine Sprachen sind Arabisch, Französisch und Englisch. Jetzt lerne ich Deutsch. Von Beruf bin ich Köchin. Am Wochenende gehe ich gern schwimmen. Meine Telefonnummer ist 06 12 45.',
            ),
          ],
          checklist: [
            'ذكرتُ كل كلمات البطاقة.',
            'تكلّمتُ بجمل كاملة: الفعل في المكان الثاني.',
            'هجّيتُ اسمي أو قلتُ رقماً بوضوح.',
          ],
          answerTime: Duration(seconds: 60),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Fragen und antworten',
          instruction: 'لكل كلمة في البطاقات، اطرح سؤالاً ثم أجب عنه، كأنّك تتحدّث مع شريك.',
          prompt: 'Thema: Wohnen',
          points: ['Zimmer', 'Miete', 'Balkon', 'Nachbarn'],
          phrases: [
            'Wie viele … hat deine Wohnung?',
            'Hast du …?',
            'Wie sind deine …?',
          ],
          model: [
            ListeningLine('Wie viele Zimmer hat deine Wohnung?'),
            ListeningLine(
              'Sie hat zwei Zimmer und eine kleine Küche.',
              voice: 1,
            ),
            ListeningLine('Wie viel Miete bezahlst du?'),
            ListeningLine('Ich bezahle 450 Euro im Monat.', voice: 1),
            ListeningLine('Hast du einen Balkon?'),
            ListeningLine('Nein, aber ich habe einen Garten.', voice: 1),
            ListeningLine('Wie sind deine Nachbarn?'),
            ListeningLine('Sie sind sehr nett, aber manchmal laut.', voice: 1),
          ],
          checklist: [
            'طرحتُ سؤالاً لكل بطاقة.',
            'الفعل في مكانه: أوّلاً في سؤال نعم/لا، وبعد أداة السؤال في غيره.',
            'أجبتُ عن كل سؤال بجملة كاملة.',
          ],
          answerTime: Duration(seconds: 90),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Bitten und reagieren',
          instruction: 'لكل بطاقة، اطلب شيئاً بلطف، ثم أجب عن الطلب.',
          prompt: 'Bitten Sie um diese Dinge.',
          points: [
            'die Rechnung',
            'das Radio',
            'eine Fahrkarte',
            'der Schlüssel',
          ],
          phrases: [
            'Ich möchte bitte …',
            'Können Sie bitte … leiser machen?',
            'Einen Moment, bitte.',
          ],
          model: [
            ListeningLine('Ich möchte bitte die Rechnung.'),
            ListeningLine(
              'Einen Moment, bitte. Zusammen oder getrennt?',
              voice: 1,
            ),
            ListeningLine('Können Sie bitte das Radio leiser machen?'),
            ListeningLine('Oh, Entschuldigung! Ja, sofort.', voice: 1),
            ListeningLine('Eine Fahrkarte nach Bremen, bitte.'),
            ListeningLine('Gern. Das macht 28 Euro.', voice: 1),
            ListeningLine('Können Sie mir bitte den Schlüssel geben?'),
            ListeningLine('Ja, hier ist er. Zimmer 15.', voice: 1),
          ],
          checklist: [
            'طلبتُ بلطف، بكلمة [[bitte]] أو بصيغة [[Können Sie …?]]',
            'الأداة بعد الفعل صحيحة: [[einen]] / [[eine]] / [[ein]].',
            'أجبتُ عن كل طلب.',
          ],
          answerTime: Duration(seconds: 90),
        ),
      ],
    ),
  ],
);
