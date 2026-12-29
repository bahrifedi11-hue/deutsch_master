import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe A1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheA1Exam01 = PracticeExam(
  id: 'goethe-a1-01',
  format: ExamFormat.goethe,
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
                ListeningLine(
                  'Entschuldigung, wann fährt der nächste Bus zum Bahnhof?',
                ),
                ListeningLine(
                  'Der Bus um zehn nach neun ist gerade weg. Der nächste kommt um halb zehn.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Wann fährt der nächste Bus?',
                options: ['um 10:30 Uhr', 'um 9:30 Uhr', 'um 9:10 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was möchtest du trinken? Kaffee oder Tee?'),
                ListeningLine(
                  'Heute lieber keinen Kaffee. Ich nehme ein Glas Wasser, bitte.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Was möchte die Person trinken?',
                options: ['Wasser', 'Kaffee', 'Tee'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viel kosten die Äpfel?'),
                ListeningLine(
                  'Ein Kilo kostet zwei Euro fünfzig. Heute gibt es zwei Kilo für vier Euro.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Wie viel kostet ein Kilo Äpfel?',
                options: ['2,00 €', '4,00 €', '2,50 €'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Guten Tag, wo finde ich Frau Lorenz?'),
                ListeningLine(
                  'Frau Lorenz? Nicht hier im ersten Stock. Gehen Sie in den dritten Stock, Zimmer zwölf.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                question: 'Wo ist Frau Lorenz?',
                options: [
                  'im dritten Stock',
                  'im zweiten Stock',
                  'im ersten Stock',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gehen wir morgen schwimmen?'),
                ListeningLine(
                  'Morgen muss ich arbeiten. Aber am Sonntag habe ich Zeit.',
                  voice: 1,
                ),
                ListeningLine('Gut, dann am Sonntag!'),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                question: 'Wann gehen die beiden schwimmen?',
                options: ['heute', 'am Sonntag', 'morgen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kommst du mit dem Auto zur Arbeit?'),
                ListeningLine(
                  'Nein, das ist zu teuer. Im Winter fahre ich mit der Bahn, aber jetzt im Sommer nehme ich das Fahrrad.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                question: 'Wie kommt der Mann jetzt zur Arbeit?',
                options: ['mit der Bahn', 'mit dem Auto', 'mit dem Fahrrad'],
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
                  'Liebe Kundinnen und Kunden, unser Supermarkt schließt heute schon um achtzehn Uhr. Morgen sind wir wie immer von acht bis zwanzig Uhr für Sie da.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                statement: 'Der Supermarkt ist heute bis 20 Uhr geöffnet.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung am Gleis drei: Der Zug nach Hamburg hat heute etwa fünfzehn Minuten Verspätung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                statement: 'Der Zug nach Hamburg kommt später.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo zusammen! Der Deutschkurs am Donnerstag ist nicht im Raum zwölf, sondern im Raum zwanzig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h9',
                statement: 'Der Kurs ist am Donnerstag im Raum 20.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Gäste, das Schwimmbad im Hotel ist heute leider geschlossen. Die Sauna ist bis zweiundzwanzig Uhr offen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h10',
                statement: 'Die Gäste können heute im Hotel schwimmen.',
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
                  'Hallo Mira, hier ist Jonas. Wir treffen uns morgen nicht um drei, sondern um vier Uhr vor dem Kino. Bis morgen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Wann treffen sich Mira und Jonas?',
                options: ['um 4 Uhr', 'um 2 Uhr', 'um 3 Uhr'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, hier ist die Praxis Doktor Becker. Ihr Termin am Montag fällt leider aus. Bitte rufen Sie uns zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                question: 'Was soll die Person tun?',
                options: [
                  'eine E-Mail schreiben',
                  'die Praxis anrufen',
                  'am Montag kommen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hi Leon, hier ist Mama. Ich bin noch im Büro. Kannst du bitte Brot und Käse kaufen? Milch haben wir noch.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                question: 'Was soll Leon kaufen?',
                options: ['Brot und Milch', 'Milch und Käse', 'Brot und Käse'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Frau Sander, hier ist Autohaus Kranz. Ihr Auto ist fertig. Sie können es heute bis neunzehn Uhr oder morgen ab acht Uhr abholen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h14',
                question: 'Was ist fertig?',
                options: ['der Computer', 'das Auto', 'das Fahrrad'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Emma, hier ist Tarek. Ich bin schon in Bonn, aber ich finde dein Haus nicht. Wie ist deine Hausnummer? Bitte schreib mir schnell!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h15',
                question: 'Was braucht Tarek?',
                options: [
                  'die Hausnummer',
                  'die Telefonnummer',
                  'die Schlüssel',
                ],
                answer: 0,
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
              heading: 'E-Mail',
              body: 'Liebe Sara,\n\nwie geht es dir? Ich wohne jetzt in Köln. Meine Wohnung ist klein, aber sehr hell. Ich arbeite in einem Café am Bahnhof, von Montag bis Freitag. Am Samstag habe ich frei.\n\nKommst du mich im Mai besuchen? Dann zeige ich dir die Stadt.\n\nViele Grüße\nLukas',
            ),
            ReadingText(
              heading: 'Einladung',
              body: 'Hallo Paul,\n\nam Freitag machen wir im Garten ein Grillfest. Es beginnt um 18 Uhr. Wir kaufen Fleisch und Getränke. Kannst du einen Salat mitbringen? Bei Regen feiern wir in der Küche.\n\nBis Freitag!\nNele',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l1',
              statement: 'Lukas wohnt in Köln.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l2',
              statement: 'Die Wohnung von Lukas ist groß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l3',
              statement: 'Lukas arbeitet am Samstag.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l4',
              statement: 'Paul soll einen Salat mitbringen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l5',
              statement: 'Bei Regen gibt es kein Fest.',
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
              question:
                  'Sie sind in Hannover und möchten am Abend in Berlin sein.',
              options: [
                'Zug nach Berlin: Abfahrt Hannover 22:40, Ankunft 0:50',
                'Zug nach Berlin: Abfahrt Hannover 16:20, Ankunft 18:05',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Sie suchen ein Zimmer für drei Monate.',
              options: [
                'Zimmer frei, April bis Juni, 280 € im Monat, 10 Minuten zur Universität',
                'Hotel am Park: Zimmer für eine Nacht ab 65 €, Frühstück inklusive',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Sie möchten Deutsch lernen, aber nur am Abend.',
              options: [
                'Sprachschule Atlas: Intensivkurs, jeden Tag 9–13 Uhr',
                'Sprachschule Lingo: Kurse Montag und Mittwoch, 19–21 Uhr',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question:
                  'Sie möchten heute noch wissen: Regnet es morgen in Wien?',
              options: [
                'Das Wetter für heute und morgen in ganz Österreich',
                'Ferien in Wien: Hotels, Museen und Restaurants',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l10',
              question:
                  'Ihr Kind ist sechs Jahre alt und möchte Fußball spielen.',
              options: [
                'SV Rot: Fußball für Frauen und Männer, Dienstag 20 Uhr',
                'SV Blau: Fußball für Kinder von 5 bis 8, Samstag 10 Uhr',
              ],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'An der Tür einer Arztpraxis',
              body: 'Vom 3. bis 14. August ist die Praxis geschlossen. In dringenden Fällen gehen Sie bitte zu Dr. Wagner, Gartenstraße 8.',
            ),
            ReadingText(
              heading: 'Am Eingang der Stadtbibliothek',
              body: 'Montag bis Freitag 9–18 Uhr\nSamstag 10–14 Uhr\nSonntag geschlossen',
            ),
            ReadingText(
              heading: 'Im Sprachkurs',
              body: 'Der Kurs am Freitag fällt aus. Die Lehrerin ist krank. Nächste Stunde: Montag, 18 Uhr.',
            ),
            ReadingText(
              heading: 'Im Restaurant',
              body: 'Heute für Kinder: kleine Pizza und ein Saft, zusammen 5 Euro.',
            ),
            ReadingText(
              heading: 'Am Bahnhof',
              body: 'Der Aufzug ist kaputt. Bitte benutzen Sie die Treppe.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l11',
              statement: 'Am 10. August kann man zu Dr. Wagner nicht gehen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l12',
              statement: 'Am Samstag ist die Bibliothek um 11 Uhr offen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l13',
              statement: 'Am Freitag kommt eine andere Lehrerin.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l14',
              statement: 'Das Angebot im Restaurant ist für Kinder.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l15',
              statement: 'Man kann mit dem Aufzug fahren.',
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
          prompt: 'Ihre Freundin Amina Haddad möchte im Sportzentrum schwimmen lernen. Sie ist 27 Jahre alt und kommt aus Tunesien. Sie wohnt in der Blumenstraße 14 in 50667 Köln. Amina arbeitet als Krankenschwester. Sie hat nur am Samstag Zeit und möchte den Beitrag bar bezahlen. Helfen Sie Amina mit dem Formular.',
          points: [],
          targetWords: 5,
          fields: [
            TextQuestion(
              id: 'f1',
              question: 'Familienname',
              accepted: ['Haddad'],
            ),
            TextQuestion(
              id: 'f2',
              question: 'Alter',
              accepted: ['27', '27 Jahre'],
            ),
            TextQuestion(
              id: 'f3',
              question: 'Postleitzahl',
              accepted: ['50667'],
            ),
            TextQuestion(
              id: 'f4',
              question: 'Beruf',
              accepted: ['Krankenschwester'],
            ),
            TextQuestion(
              id: 'f5',
              question: 'Kurstag',
              accepted: ['Samstag', 'am Samstag'],
            ),
          ],
        ),
        WritingTask(
          id: 'w1',
          title: 'Teil 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie haben am Samstag Geburtstag und machen eine Party. Schreiben Sie eine E-Mail an Ihre Freundin Nina.',
          points: [
            'Wann und wo ist die Party?',
            'Was soll Nina mitbringen?',
            'Bitten Sie um eine Antwort.',
          ],
          targetWords: 30,
          model: 'Liebe Nina,\n\nam Samstag habe ich Geburtstag und mache eine Party. Sie beginnt um 19 Uhr bei mir zu Hause. Kannst du bitte Musik und einen Kuchen mitbringen? Kommst du? Bitte antworte mir bis Donnerstag.\n\nViele Grüße\nSamir',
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
            'Ich heiße … und bin … Jahre alt.',
            'Ich komme aus … und wohne in …',
            'Ich spreche … und ein bisschen …',
          ],
          model: [
            ListeningLine(
              'Guten Tag! Ich heiße Samir Trabelsi. Mein Familienname ist T-R-A-B-E-L-S-I. Ich bin 24 Jahre alt und komme aus Tunesien. Jetzt wohne ich in Sousse. Ich spreche Arabisch, Französisch und ein bisschen Deutsch. Ich bin Student. In meiner Freizeit spiele ich gern Fußball und höre Musik.',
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
          prompt: 'Thema: Essen und Trinken',
          points: ['Frühstück', 'Obst', 'Restaurant', 'Kaffee'],
          phrases: [
            'Was isst du …?',
            'Trinkst du gern …?',
            'Ja, ich …  / Nein, ich … lieber …',
          ],
          model: [
            ListeningLine('Was isst du zum Frühstück?'),
            ListeningLine('Zum Frühstück esse ich Brot mit Käse.', voice: 1),
            ListeningLine('Welches Obst magst du?'),
            ListeningLine('Ich mag Bananen und Orangen.', voice: 1),
            ListeningLine('Gehst du oft ins Restaurant?'),
            ListeningLine(
              'Nein, nur einmal im Monat. Das ist teuer.',
              voice: 1,
            ),
            ListeningLine('Trinkst du gern Kaffee?'),
            ListeningLine('Ja, jeden Morgen, mit Milch.', voice: 1),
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
          points: ['der Stift', 'das Fenster', 'ein Glas Wasser', 'das Salz'],
          phrases: [
            'Können Sie mir bitte … geben?',
            'Machen Sie bitte … zu!',
            'Ja, gern. / Tut mir leid, …',
          ],
          model: [
            ListeningLine('Können Sie mir bitte Ihren Stift geben?'),
            ListeningLine('Ja, gern. Hier, bitte.', voice: 1),
            ListeningLine('Machen Sie bitte das Fenster zu! Es ist kalt.'),
            ListeningLine('Natürlich, sofort.', voice: 1),
            ListeningLine('Ich möchte bitte ein Glas Wasser.'),
            ListeningLine('Gern. Mit Eis oder ohne?', voice: 1),
            ListeningLine('Geben Sie mir bitte das Salz?'),
            ListeningLine('Tut mir leid, hier ist kein Salz.', voice: 1),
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
