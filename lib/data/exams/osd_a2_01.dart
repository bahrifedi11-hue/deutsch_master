import '../../models/exam.dart';

/// «امتحان تدريبي على شكل ÖSD A2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const osdA2Exam01 = PracticeExam(
  id: 'osd-a2-01',
  format: ExamFormat.osd,
  levelCode: 'A2',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ReadingPart(
          title: 'Aufgabe 1',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر 0.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Tierarztpraxis Dr. Steiner: heute auch für Vögel und Hasen, ohne Termin von 8 bis 11 Uhr.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Leihrad Graz: Stadträder und E-Bikes, pro Stunde, pro Tag oder pro Woche.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Umschulung zur Pflegekraft: Kursbeginn im Oktober, das Amt bezahlt die Kosten.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Gasthaus zur Linde: großer Saal für Hochzeiten und Geburtstage, bis 120 Personen.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Lesekreis: Wir lesen jeden Monat ein Buch und sprechen darüber. Neue Leute willkommen!',
            ),
            ReadingText(
              heading: 'f',
              body: 'Schneiderei Fatima: Hosen kürzer, Kleider enger, fertig in zwei Tagen.',
            ),
            ReadingText(
              heading: 'g',
              body: 'Österreichische Küche für Anfänger: Schnitzel, Knödel, Strudel. Kurs am Samstag.',
            ),
            ReadingText(
              heading: 'h',
              body: 'Berghütte Edelweiß: Schlafplätze für Wanderer, warmes Essen bis 20 Uhr.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question:
                  'Frau Novak hat ein Kleid gekauft, aber es ist ihr zu weit.',
              letters: 'abcdefgh0',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Herr Lang feiert seinen 60. Geburtstag mit 80 Gästen.',
              letters: 'abcdefgh0',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Azra möchte im Gesundheitsbereich arbeiten und einen neuen Beruf lernen.',
              letters: 'abcdefgh0',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Die Freunde machen eine Zwei-Tages-Tour in den Bergen und brauchen Betten.',
              letters: 'abcdefgh0',
              answer: 'h',
            ),
            LetterQuestion(
              id: 'l5',
              question: 'Luis möchte sein altes Fahrrad verkaufen.',
              letters: 'abcdefgh0',
              answer: '0',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Ein Jahr als Au-pair',
              body: 'Als Salome mit 19 Jahren nach Innsbruck kam, konnte sie nur wenige Sätze Deutsch. Sie wohnte bei Familie Egger und passte auf die Zwillinge Max und Mia auf. „In der ersten Woche habe ich jeden Abend mit meiner Mutter telefoniert und geweint“, erzählt sie.\n\nAber die Zwillinge waren gute Lehrer. Sie korrigierten jeden Fehler und lachten viel. Am Vormittag, wenn die Kinder in der Schule waren, besuchte Salome einen Sprachkurs. Dort lernte sie ihre beste Freundin kennen.\n\nGeld hat sie nicht viel verdient, aber sie durfte mit der Familie Ski fahren lernen. Heute studiert Salome Tourismus in Wien. Zu Weihnachten fährt sie immer nach Innsbruck. „Die Eggers sind meine zweite Familie“, sagt sie.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Wie ging es Salome am Anfang?',
              options: [
                'Sie war krank.',
                'Sie fand alles leicht.',
                'Sie hatte Heimweh.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Wer hat ihr beim Deutschlernen geholfen?',
              options: ['die Kinder', 'ein Privatlehrer', 'die Mutter'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Wann war Salome im Sprachkurs?',
              options: ['am Wochenende', 'vormittags', 'abends'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Was hat sie bei der Familie gelernt?',
              options: ['Auto fahren', 'kochen', 'Ski fahren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Was macht Salome heute?',
              options: [
                'Sie studiert.',
                'Sie arbeitet in einer Schule.',
                'Sie ist wieder in ihrer Heimat.',
              ],
              answer: 0,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ListeningPart(
          title: 'Aufgabe 1',
          instruction: 'استمع. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Servus Vroni, wie war dein Urlaub in Kroatien?'),
                ListeningLine(
                  'Wunderschön! Wir waren zehn Tage auf einer kleinen Insel.',
                  voice: 1,
                ),
                ListeningLine('Seid ihr geflogen?'),
                ListeningLine(
                  'Nein, wir sind mit dem Nachtzug gefahren und dann mit dem Schiff.',
                  voice: 1,
                ),
                ListeningLine('Und das Hotel?'),
                ListeningLine(
                  'Kein Hotel, wir haben bei einer Familie gewohnt. Die Frau hat jeden Tag für uns gekocht.',
                  voice: 1,
                ),
                ListeningLine('Toll! Habt ihr viel gesehen?'),
                ListeningLine(
                  'Ehrlich gesagt, nein. Wir waren fast nur am Strand. Nur einmal haben wir eine alte Kirche besucht.',
                  voice: 1,
                ),
                ListeningLine('Und das Wetter?'),
                ListeningLine(
                  'Heiß! Nur am letzten Tag hat es geregnet.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h1',
                statement: 'Vroni war auf einer Insel.',
                answer: true,
              ),
              more: [
                TrueFalseQuestion(
                  id: 'h2',
                  statement: 'Sie ist mit dem Flugzeug gereist.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h3',
                  statement: 'Sie hat in einem Hotel gewohnt.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h4',
                  statement: 'Sie war meistens am Strand.',
                  answer: true,
                ),
                TrueFalseQuestion(
                  id: 'h5',
                  statement: 'Es hat jeden Tag geregnet.',
                  answer: false,
                ),
                TrueFalseQuestion(
                  id: 'h6',
                  statement: 'Sie hat eine Kirche besucht.',
                  answer: true,
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 2',
          instruction: 'استمع واكتب المعلومة الناقصة: كلمة أو رقماً.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, Sie hören die Information vom Sommerkino. Heute zeigen wir den Film „Der letzte Zug“. Er beginnt um einundzwanzig Uhr dreißig. Eine Karte kostet sieben Euro, Studierende zahlen nur fünf. Das Kino ist im Schlosspark. Bei Regen spielen wir in der Turnhalle der Schule. Karten reservieren Sie unter der Nummer sechs null vier vier. Bringen Sie bitte eine Decke mit, die Nächte sind kühl.',
                ),
              ],
              question: TextQuestion(
                id: 'h7',
                question: 'Beginn: ___ Uhr',
                accepted: ['21:30', '21.30', 'halb zehn', '21 Uhr 30'],
              ),
              more: [
                TextQuestion(
                  id: 'h8',
                  question: 'Preis für Studierende: ___ Euro',
                  accepted: ['5', 'fünf', '5 Euro'],
                ),
                TextQuestion(
                  id: 'h9',
                  question: 'Ort bei Regen: ___',
                  accepted: [
                    'Turnhalle',
                    'in der Turnhalle',
                    'die Turnhalle',
                    'Turnhalle der Schule',
                  ],
                ),
                TextQuestion(
                  id: 'h10',
                  question: 'Telefon: ___',
                  accepted: ['6044', '60 44', '6 0 4 4'],
                ),
                TextQuestion(
                  id: 'h11',
                  question: 'Was mitbringen? ___',
                  accepted: ['eine Decke', 'Decke'],
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Aufgabe 3',
          instruction: 'استمع، ثم اختر الحرف المناسب لكل سؤال. كل حرف يُستعمل مرّة واحدة على الأكثر.',
          maxPlays: 1,
          texts: [
            ReadingText(heading: 'a', body: 'mit dem Fahrrad, 10 Minuten'),
            ReadingText(heading: 'b', body: 'mit der U-Bahn, 40 Minuten'),
            ReadingText(heading: 'c', body: 'zu Fuß, 5 Minuten'),
            ReadingText(heading: 'd', body: 'mit dem Auto, 1 Stunde'),
            ReadingText(heading: 'e', body: 'arbeitet zu Hause'),
            ReadingText(heading: 'f', body: 'mit dem Zug, 1 Stunde'),
            ReadingText(heading: 'g', body: 'mit dem Bus, 20 Minuten'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir machen eine Umfrage: Wie kommen Sie zur Arbeit?',
                ),
                ListeningLine(
                  'Ich wohne direkt neben dem Büro. In fünf Minuten bin ich da, zu Fuß natürlich.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h12',
                question: 'Frau Gruber',
                letters: 'abcdefg',
                answer: 'c',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und Sie?'),
                ListeningLine(
                  'Ich wohne auf dem Land. Mit dem Zug brauche ich eine Stunde, aber da kann ich lesen.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h13',
                question: 'Herr Pichler',
                letters: 'abcdefg',
                answer: 'f',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie ist es bei Ihnen?'),
                ListeningLine(
                  'Ich muss nicht mehr fahren! Seit einem Jahr arbeite ich an meinem Küchentisch.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h14',
                question: 'Frau Bauer',
                letters: 'abcdefg',
                answer: 'e',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fahren Sie mit dem Auto?'),
                ListeningLine(
                  'Früher ja, aber ich habe nie einen Parkplatz gefunden. Jetzt nehme ich die U-Bahn, vierzig Minuten.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h15',
                question: 'Herr Wimmer',
                letters: 'abcdefg',
                answer: 'b',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und wie kommen Sie zur Arbeit?'),
                ListeningLine(
                  'Mit dem Rad! Es sind nur zehn Minuten, und ich bin schon wach, wenn ich ankomme.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h16',
                question: 'Frau Hofer',
                letters: 'abcdefg',
                answer: 'a',
              ),
            ),
          ],
        ),
      ],
    ),
    WritingSection(
      timeLimit: Duration(minutes: 30),
      tasks: [
        WritingTask(
          id: 'w1',
          title: 'Aufgabe',
          instruction:
              'اكتب رسالة، وتحدّث عن النقاط الأربع. لا تنسَ التحيّة والخاتمة.',
          prompt: 'Ihr Freund Clemens schreibt Ihnen: „Ich habe gehört, du hast eine neue Arbeit! Erzähl mal: Was machst du dort? Wie sind die Kollegen? Hast du trotzdem noch Zeit für unser Fußballtraining? Und wann sehen wir uns?“ Antworten Sie Clemens.',
          points: [
            'Was machen Sie in der neuen Arbeit?',
            'Wie sind die Kollegen?',
            'Haben Sie Zeit für das Training?',
            'Wann können Sie sich treffen?',
          ],
          targetWords: 50,
          model: 'Lieber Clemens,\n\ndanke für deine E-Mail! Ja, seit Anfang Mai arbeite ich in einer Bäckerei. Ich verkaufe Brot und helfe manchmal beim Backen. Meine Kollegen sind sehr nett, aber wir müssen schon um sechs Uhr anfangen.\n\nAm Mittwoch kann ich weiter zum Training kommen, am Freitag leider nicht, weil ich dann zu müde bin. Wollen wir uns am Sonntag treffen? Ich bringe Kuchen mit!\n\nLiebe Grüße\nMehdi',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 20),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Aufgabe 1: Sich vorstellen',
          instruction: 'قدّم نفسك. الكلمات في البطاقة تساعدك.',
          prompt: 'Wählen Sie fünf Themen und erzählen Sie etwas über sich.',
          points: [
            'Familie',
            'Wohnort',
            'Arbeit oder Schule',
            'Freizeit',
            'Essen und Trinken',
            'Pläne',
          ],
          phrases: [
            'Ich möchte über … sprechen.',
            'Besonders gern …',
            'In der Zukunft will ich …',
          ],
          model: [
            ListeningLine(
              'Mein Name ist Mehdi Ayari, und ich wohne in Graz. Zuerst zu meiner Familie: Ich habe eine Schwester, sie lebt in Paris. Ich arbeite in einer Bäckerei. Die Arbeit beginnt früh, aber ich mag sie. In meiner Freizeit spiele ich Fußball, und besonders gern koche ich für Freunde. Am liebsten esse ich Fisch. In der Zukunft will ich eine Ausbildung zum Bäcker machen.',
            ),
          ],
          checklist: [
            'ذكرتُ كل كلمات البطاقة.',
            'تكلّمتُ بجمل كاملة: الفعل في المكان الثاني.',
            'هجّيتُ اسمي أو قلتُ رقماً بوضوح.',
          ],
          answerTime: Duration(seconds: 120),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Aufgabe 2: Gemeinsam eine Aufgabe lösen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Sie organisieren mit Ihrem Partner ein Abschiedsfest für Ihre Kursleiterin.',
          points: [
            'Wo und wann?',
            'Essen und Getränke?',
            'Geschenk?',
            'Wer macht was?',
          ],
          phrases: [
            'Ich schlage vor, dass …',
            'Das finde ich gut, aber …',
            'Kannst du …? Dann mache ich …',
          ],
          model: [
            ListeningLine(
              'Ich schlage vor, dass wir am letzten Kurstag feiern, gleich nach dem Unterricht.',
            ),
            ListeningLine(
              'Das finde ich gut. Machen wir es im Kursraum?',
              voice: 1,
            ),
            ListeningLine('Ja, das kostet nichts. Was essen wir?'),
            ListeningLine(
              'Jeder kann etwas aus seinem Land mitbringen.',
              voice: 1,
            ),
            ListeningLine(
              'Super! Kannst du die Getränke kaufen? Dann schreibe ich die Einladung.',
            ),
            ListeningLine('Gern. Und das Geschenk?', voice: 1),
            ListeningLine('Vielleicht ein Buch mit Fotos von uns allen?'),
            ListeningLine(
              'Ja, das ist persönlich. Ich mache morgen die Fotos.',
              voice: 1,
            ),
            ListeningLine('Perfekt, dann ist alles klar.'),
          ],
          checklist: [
            'قدّمتُ اقتراحين على الأقلّ.',
            'رددتُ على اقتراح شريكي وذكرتُ السبب.',
            'تحدّثنا عن كل النقاط.',
            'اتّفقنا في النهاية على قرار واضح.',
          ],
          answerTime: Duration(seconds: 150),
        ),
      ],
    ),
  ],
);
