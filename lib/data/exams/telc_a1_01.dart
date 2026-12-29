import '../../models/exam.dart';

/// «امتحان تدريبي على شكل telc A1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const telcA1Exam01 = PracticeExam(
  id: 'telc-a1-01',
  format: ExamFormat.telc,
  levelCode: 'A1',
  number: 1,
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
                ListeningLine('Fahren Sie nach Leipzig?'),
                ListeningLine(
                  'Nein, ich steige schon in Erfurt aus. Meine Frau fährt weiter nach Leipzig.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Wohin fährt der Mann?',
                options: ['nach Leipzig', 'nach Weimar', 'nach Erfurt'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was kostet das Brötchen?'),
                ListeningLine(
                  'Fünfzig Cent. Und mit Käse einen Euro achtzig.',
                  voice: 1,
                ),
                ListeningLine('Dann bitte eins mit Käse.'),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Wie viel bezahlt die Kundin?',
                options: ['1,80 €', '1,50 €', '0,50 €'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann hast du Geburtstag? Im Juni?'),
                ListeningLine(
                  'Nein, meine Schwester hat im Juni Geburtstag. Ich habe im Juli Geburtstag, am dritten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Wann hat der Junge Geburtstag?',
                options: ['am 3. Juni', 'am 3. Juli', 'am 13. Juli'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist Herr Demir da?'),
                ListeningLine(
                  'Nein, er ist heute zu Hause. Sie können ihn morgen im Büro treffen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                question: 'Wo ist Herr Demir heute?',
                options: ['zu Hause', 'im Urlaub', 'im Büro'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was fehlt Ihnen?'),
                ListeningLine(
                  'Mein Kopf ist gut, aber mein Rücken tut weh. Ich kann nicht sitzen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                question: 'Was tut der Frau weh?',
                options: ['der Bauch', 'der Kopf', 'der Rücken'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Spielen wir heute Tennis?'),
                ListeningLine(
                  'Bei diesem Regen? Komm, wir kochen lieber etwas.',
                  voice: 1,
                ),
                ListeningLine('Einverstanden.'),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                question: 'Was machen die beiden heute?',
                options: [
                  'Sie spielen Tennis.',
                  'Sie kochen.',
                  'Sie sehen fern.',
                ],
                answer: 1,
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
                  'Sehr geehrte Fahrgäste, der Zug nach Stuttgart fährt heute von Gleis neun, nicht von Gleis sechs.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Der Zug nach Stuttgart fährt von Gleis 6.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Besucher, der Zoo schließt in dreißig Minuten. Bitte gehen Sie jetzt zum Ausgang.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                statement: 'Die Besucher sollen den Zoo jetzt verlassen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Angebot heute: ein Kilo Tomaten für nur neunundneunzig Cent!',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Tomaten sind heute billig.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen! Heute ist es in Süddeutschland sonnig, im Norden regnet es den ganzen Tag.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                statement: 'Im Norden scheint heute die Sonne.',
                answer: false,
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
                  'Hallo Frau Berger, hier Schreinerei Holzmann. Ihr Tisch ist fertig. Wir bringen ihn am Mittwoch zwischen acht und zehn Uhr.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Was bekommt Frau Berger am Mittwoch?',
                options: ['einen Schrank', 'ein Bett', 'einen Tisch'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hi Nico, hier ist Eva. Ich habe zwei Karten für das Konzert am Freitag. Willst du mitkommen? Ruf mich bis morgen an!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                question: 'Was möchte Eva?',
                options: [
                  'Karten verkaufen',
                  'mit Nico ins Konzert gehen',
                  'mit Nico Musik machen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, hier ist die Sprachschule. Ihr Kurs beginnt nicht am ersten, sondern am achten September.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                question: 'Wann beginnt der Kurs?',
                options: [
                  'am 8. September',
                  'am 18. September',
                  'am 1. September',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Mama, ich komme heute später. Ich esse bei Felix. Du musst nicht kochen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h14',
                question: 'Wo isst das Kind?',
                options: ['zu Hause', 'bei Felix', 'in der Schule'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist die Bibliothek. Herr Yilmaz, Sie haben noch drei Bücher von uns. Bitte bringen Sie sie bis Freitag zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h15',
                question: 'Was soll Herr Yilmaz tun?',
                options: [
                  'Bücher kaufen',
                  'drei Euro bezahlen',
                  'Bücher zurückbringen',
                ],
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
              heading: 'Postkarte',
              body: 'Liebe Oma,\n\nviele Grüße vom Meer! Wir sind seit einer Woche hier. Das Wasser ist noch kalt, aber wir gehen jeden Tag an den Strand. Papa liest viel, und Mama lernt surfen. Das Essen ist sehr gut. Ich esse jeden Tag Fisch!\n\nDein Oskar',
            ),
            ReadingText(
              heading: 'E-Mail',
              body: 'Hallo Julia,\n\nich ziehe am 1. Oktober um. Die neue Wohnung ist im Zentrum und hat drei Zimmer. Ich brauche noch Hilfe: Hast du ein großes Auto? Ich habe schon einen Herd, aber keinen Kühlschrank. Kennst du ein gutes Geschäft?\n\nDanke und bis bald\nAndi',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement: 'Das Wasser im Meer ist warm.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement: 'Oskars Mutter lernt etwas Neues.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement: 'Oskar isst viel Fisch.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Andi wohnt ab Oktober im Zentrum.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Andi sucht einen Herd.',
              answer: false,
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
              question: 'Sie möchten heute Abend zu Hause Pizza essen, aber nicht kochen.',
              options: [
                'Pizza Rapido: Wir bringen Ihre Pizza, täglich 17–23 Uhr',
                'Kochstudio: Pizza backen lernen, Samstag 11 Uhr',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Sie brauchen einen Computer nur für eine Woche.',
              options: [
                'Technik-Markt: Computer kaufen, ab 399 €',
                'Technik leihen: Computer ab 10 € pro Tag',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Sie möchten Gitarre lernen.',
              options: [
                'Musikschule Klang: Unterricht für Gitarre und Klavier',
                'Musikhaus Ton: Gitarren und Noten im Angebot',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Sie wollen am Montag zum Friseur gehen.',
              options: [
                'Salon Schön: Dienstag bis Samstag, nur mit Termin',
                'Salon Haargenau: Montag bis Samstag, ohne Termin',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Sie suchen Arbeit am Vormittag.',
              options: [
                'Bäckerei sucht Verkäufer, 6–11 Uhr',
                'Restaurant sucht Kellner, 17–23 Uhr',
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
              heading: 'An der Haustür',
              body: 'Paket für Familie Kurz? Es ist bei Nachbarin Weiß, 2. Stock.',
            ),
            ReadingText(
              heading: 'Im Schwimmbad',
              body: 'Heute Kurs für Senioren. Ab 14 Uhr für alle geöffnet.',
            ),
            ReadingText(
              heading: 'Im Hotel',
              body: 'Bitte geben Sie Ihr Zimmer am letzten Tag bis 11 Uhr zurück.',
            ),
            ReadingText(
              heading: 'Vor der Schule',
              body: 'Hier spielen Kinder! Bitte langsam fahren.',
            ),
            ReadingText(
              heading: 'Im Zug',
              body: 'In diesem Wagen bitte nicht telefonieren.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l11',
              statement: 'Das Paket ist im Haus.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l12',
              statement: 'Um 10 Uhr können alle schwimmen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l13',
              statement:
                  'Am letzten Tag kann man bis zum Abend im Zimmer bleiben.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l14',
              statement: 'Autos sollen hier nicht schnell fahren.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l15',
              statement: 'In diesem Wagen darf man telefonieren.',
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
          prompt: 'Ihre Kollegin Rosa Jimenez möchte eine Karte für die Stadtbibliothek. Sie kommt aus Spanien und ist am 9. Mai 1995 geboren. Rosa ist verheiratet und wohnt in 04103 Leipzig, Seestraße 21. Ihre E-Mail-Adresse ist rosa@post.example. Sie liest gern Romane. Helfen Sie Rosa mit dem Formular.',
          points: [],
          targetWords: 5,
          fields: [
            TextQuestion(id: 'f1', question: 'Nachname', accepted: ['Jimenez']),
            TextQuestion(
              id: 'f2',
              question: 'Geburtsdatum',
              accepted: [
                '9. Mai 1995',
                '9.5.1995',
                '09.05.1995',
                '9.5.95',
                '09.05.95',
              ],
            ),
            TextQuestion(
              id: 'f3',
              question: 'Staatsangehörigkeit',
              accepted: ['spanisch', 'Spanien', 'Spanierin'],
            ),
            TextQuestion(
              id: 'f4',
              question: 'Familienstand',
              accepted: ['verheiratet'],
            ),
            TextQuestion(
              id: 'f5',
              question: 'Straße und Hausnummer',
              accepted: ['Seestraße 21', 'Seestr. 21'],
            ),
          ],
        ),
        WritingTask(
          id: 'w1',
          title: 'Teil 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie möchten im August in Dresden Urlaub machen. Schreiben Sie an die Touristeninformation.',
          points: [
            'Warum schreiben Sie?',
            'Fragen Sie nach Hotels.',
            'Fragen Sie nach Museen.',
          ],
          targetWords: 30,
          model: 'Sehr geehrte Damen und Herren,\n\nich komme im August nach Dresden und bleibe vier Tage. Können Sie mir bitte Adressen von Hotels schicken? Das Zimmer soll nicht so teuer sein. Welche Museen sind interessant? Vielen Dank!\n\nMit freundlichen Grüßen\nOmar Saidi',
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
            'Ich bin … von Beruf.',
            'Ich lerne Deutsch, denn …',
            'Meine Hobbys sind …',
          ],
          model: [
            ListeningLine(
              'Guten Morgen, ich heiße Omar Saidi. Saidi schreibt man S-A-I-D-I. Ich bin 38 Jahre alt und komme aus Algerien. Ich wohne in Oran. Ich spreche Arabisch und Französisch, und ich lerne Deutsch, denn ich möchte in Deutschland arbeiten. Ich bin Elektriker von Beruf. Meine Hobbys sind Kochen und Lesen.',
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
          prompt: 'Thema: Freizeit',
          points: ['Wochenende', 'Sport', 'Freunde', 'Fernsehen'],
          phrases: ['Was machst du am …?', 'Welchen Sport …?', 'Wie oft …?'],
          model: [
            ListeningLine('Was machst du am Wochenende?'),
            ListeningLine(
              'Am Samstag kaufe ich ein, und am Sonntag schlafe ich lange.',
              voice: 1,
            ),
            ListeningLine('Welchen Sport machst du?'),
            ListeningLine('Ich spiele Basketball.', voice: 1),
            ListeningLine('Wann triffst du deine Freunde?'),
            ListeningLine('Meistens am Freitagabend, in einem Café.', voice: 1),
            ListeningLine('Wie oft siehst du fern?'),
            ListeningLine('Nicht oft. Ich höre lieber Radio.', voice: 1),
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
          points: ['das Handy', 'die Tür', 'der Kuchen', 'das Wörterbuch'],
          phrases: [
            'Darf ich bitte …?',
            'Geben Sie mir bitte …!',
            'Das geht leider nicht, denn …',
          ],
          model: [
            ListeningLine('Darf ich bitte kurz mit Ihrem Handy telefonieren?'),
            ListeningLine(
              'Das geht leider nicht, denn mein Handy ist kaputt.',
              voice: 1,
            ),
            ListeningLine('Machen Sie bitte die Tür auf!'),
            ListeningLine('Ja, natürlich.', voice: 1),
            ListeningLine('Ich möchte bitte noch ein Stück Kuchen.'),
            ListeningLine('Gern, er schmeckt gut, oder?', voice: 1),
            ListeningLine('Geben Sie mir bitte das Wörterbuch!'),
            ListeningLine('Bitte schön.', voice: 1),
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
