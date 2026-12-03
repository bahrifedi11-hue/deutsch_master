import '../../models/exam.dart';

/// «تدريب بصيغة Goethe A1 – امتحان 1».
///
/// محتوى أصلي مكتوب للتطبيق: يتبع ترتيب الأقسام وأنواع المهام في صيغة
/// Goethe A1، من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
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
          instruction:
              'ستسمع ثلاث محادثات قصيرة. اختر الإجابة الصحيحة: a أو b أو c.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Entschuldigung, wann fährt der nächste Bus zum Bahnhof?',
                ),
                ListeningLine(
                  'Der Bus um zehn nach neun ist gerade weg. '
                  'Der nächste kommt um halb zehn.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Wann fährt der nächste Bus?',
                options: ['um 9:10 Uhr', 'um 9:30 Uhr', 'um 10:30 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was möchtest du trinken? Kaffee oder Tee?'),
                ListeningLine(
                  'Heute lieber keinen Kaffee. '
                  'Ich nehme ein Glas Wasser, bitte.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Was möchte die Person trinken?',
                options: ['Kaffee', 'Tee', 'Wasser'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viel kosten die Äpfel?'),
                ListeningLine(
                  'Ein Kilo kostet zwei Euro fünfzig. '
                  'Heute gibt es zwei Kilo für vier Euro.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Wie viel kostet ein Kilo Äpfel?',
                options: ['2,50 €', '4,00 €', '2,00 €'],
                answer: 0,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'ستسمع ثلاثة إعلانات. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Kundinnen und Kunden, unser Supermarkt schließt heute '
                  'schon um achtzehn Uhr. Morgen sind wir wie immer von acht '
                  'bis zwanzig Uhr für Sie da.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h4',
                statement: 'Der Supermarkt ist heute bis 20 Uhr geöffnet.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung am Gleis drei: Der Zug nach Hamburg hat heute etwa '
                  'fünfzehn Minuten Verspätung.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                statement: 'Der Zug nach Hamburg kommt später.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo zusammen! Der Deutschkurs am Donnerstag ist nicht im '
                  'Raum zwölf, sondern im Raum zwanzig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                statement: 'Der Kurs ist am Donnerstag im Raum 20.',
                answer: true,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction:
              'ستسمع رسالتين على الهاتف. اختر الإجابة الصحيحة: a أو b أو c.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Mira, hier ist Jonas. Wir treffen uns morgen nicht um '
                  'drei, sondern um vier Uhr vor dem Kino. Bis morgen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                question: 'Wann treffen sich Mira und Jonas?',
                options: ['um 3 Uhr', 'um 4 Uhr', 'um 2 Uhr'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, hier ist die Praxis Doktor Becker. Ihr Termin am '
                  'Montag fällt leider aus. Bitte rufen Sie uns zurück.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                question: 'Was soll die Person tun?',
                options: [
                  'am Montag kommen',
                  'die Praxis anrufen',
                  'eine E-Mail schreiben',
                ],
                answer: 1,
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
          instruction:
              'اقرأ الرسالة. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body:
                  'Liebe Sara,\n\n'
                  'wie geht es dir? Ich wohne jetzt in Köln. Meine Wohnung ist '
                  'klein, aber sehr hell. Ich arbeite in einem Café am '
                  'Bahnhof, von Montag bis Freitag. Am Samstag habe ich frei.\n\n'
                  'Kommst du mich im Mai besuchen? Dann zeige ich dir die '
                  'Stadt.\n\n'
                  'Viele Grüße\n'
                  'Lukas',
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
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction:
              'اقرأ النصوص القصيرة. اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Am Eingang der Stadtbibliothek',
              body:
                  'Öffnungszeiten:\n'
                  'Montag bis Freitag 9–18 Uhr\n'
                  'Samstag 10–14 Uhr\n'
                  'Sonntag geschlossen',
            ),
            ReadingText(
              heading: 'Anzeige',
              body:
                  'Fahrrad zu verkaufen! Fast neu, blau, 120 Euro.\n'
                  'Bitte nur nach 17 Uhr anrufen.',
            ),
            ReadingText(
              heading: 'Im Sprachkurs',
              body:
                  'Der Kurs am Freitag fällt aus. Die Lehrerin ist krank.\n'
                  'Nächste Stunde: Montag, 18 Uhr.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l4',
              question: 'Wann ist die Bibliothek am Samstag geöffnet?',
              options: ['von 9 bis 18 Uhr', 'von 10 bis 14 Uhr', 'gar nicht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Wann kann man wegen des Fahrrads anrufen?',
              options: ['am Vormittag', 'nach 17 Uhr', 'nur am Sonntag'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l6',
              question: 'Warum gibt es am Freitag keinen Kurs?',
              options: [
                'Die Lehrerin ist krank.',
                'Es ist ein Feiertag.',
                'Der Raum ist zu klein.',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ الإعلان. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'An der Tür einer Arztpraxis',
              body:
                  'Liebe Patientinnen und Patienten,\n'
                  'vom 3. bis 14. August ist die Praxis geschlossen. '
                  'In dringenden Fällen gehen Sie bitte zu Dr. Wagner, '
                  'Gartenstraße 8.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l7',
              statement: 'Die Praxis ist im August zwei Wochen geschlossen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l8',
              statement: 'Man kann im August jeden Tag in die Praxis kommen.',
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
          id: 'w1',
          title: 'Aufgabe 1',
          instruction:
              'عيد ميلادك يوم السبت وستقيم حفلة. اكتب رسالة إلكترونية إلى '
              'صديقتك نينا، وتحدّث عن النقاط الثلاث.',
          prompt:
              'Sie haben am Samstag Geburtstag und machen eine Party. '
              'Schreiben Sie eine E-Mail an Ihre Freundin Nina.',
          points: [
            'Wann und wo ist die Party?',
            'Was soll Nina mitbringen?',
            'Bitten Sie um eine Antwort.',
          ],
          targetWords: 30,
        ),
        WritingTask(
          id: 'w2',
          title: 'Aufgabe 2',
          instruction:
              'لا تستطيع حضور درس اللغة غداً. اكتب رسالة قصيرة إلى معلّمتك '
              'السيدة كلاين، وتحدّث عن النقاط الثلاث.',
          prompt:
              'Sie können morgen nicht zum Deutschkurs kommen. Schreiben Sie '
              'Ihrer Lehrerin, Frau Klein, eine kurze Nachricht.',
          points: [
            'Entschuldigen Sie sich.',
            'Warum können Sie nicht kommen?',
            'Fragen Sie nach den Hausaufgaben.',
          ],
          targetWords: 30,
        ),
      ],
    ),
    SpeakingSection(),
  ],
);
