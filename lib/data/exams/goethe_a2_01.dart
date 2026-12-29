import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe A2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheA2Exam01 = PracticeExam(
  id: 'goethe-a2-01',
  format: ExamFormat.goethe,
  levelCode: 'A2',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Die Frau mit den tausend Fahrrädern',
              body: 'Jutta Behrens ist 58 Jahre alt und repariert Fahrräder. Vor zwölf Jahren hat sie noch in einer Bank gearbeitet. „Ich habe gut verdient, aber ich war jeden Abend müde“, sagt sie. Dann ging ihr eigenes Rad kaputt, und die Reparatur war sehr teuer. Jutta hat es selbst versucht, mit Videos aus dem Internet. Das hat ihr so viel Spaß gemacht, dass sie ihre Stelle gekündigt hat.\n\nHeute hat sie eine kleine Werkstatt in einem alten Kino. Sie nimmt Räder, die niemand mehr will, und macht sie wieder schön. Viele davon verkauft sie billig an Studenten. Einmal im Monat gibt sie einen Kurs für Kinder. „Sie sollen lernen, dass man nicht alles neu kaufen muss.“ Ihr Mann war am Anfang nicht glücklich über den neuen Beruf, aber jetzt hilft er jeden Samstag mit.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'Warum hat Jutta ihr Rad selbst repariert?',
              options: [
                'Sie hatte viel Zeit.',
                'Ein Freund hat es ihr gezeigt.',
                'Die Werkstatt war zu teuer.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Wo ist ihre Werkstatt?',
              options: [
                'in einer Bank',
                'in einem früheren Kino',
                'in ihrer Garage',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Wer kauft oft Räder bei ihr?',
              options: [
                'junge Leute mit wenig Geld',
                'reiche Sammler',
                'andere Werkstätten',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Was lernen die Kinder im Kurs?',
              options: [
                'Räder zu verkaufen',
                'alte Dinge zu reparieren',
                'Rennen zu fahren',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Was sagt der Text über Juttas Mann?',
              options: [
                'Er arbeitet noch in der Bank.',
                'Er war sofort begeistert.',
                'Er arbeitet heute manchmal mit.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Kaufhaus Sternberg',
              body: '4. Stock: Restaurant „Aussicht“, Kundentoiletten, Friseur\n3. Stock: Möbel, Lampen, Bettwäsche, Geschirr\n2. Stock: Damen- und Herrenkleidung, Schuhe, Koffer und Taschen\n1. Stock: Kinderkleidung, Spielzeug, Schreibwaren, Bücher\nErdgeschoss: Parfüm, Schmuck, Uhren, Blumen, Information\nUntergeschoss: Lebensmittel, Bäckerei, Schlüsseldienst, Geldautomat',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Sie brauchen ein Geschenk für ein Baby.',
              options: ['1. Stock', '2. Stock', 'anderer Stock'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Sie möchten Teller und Tassen kaufen.',
              options: ['4. Stock', '3. Stock', 'anderer Stock'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Sie haben kein Geld mehr dabei.',
              options: ['Untergeschoss', 'Erdgeschoss', 'anderer Stock'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Sie möchten sich die Haare schneiden lassen.',
              options: ['Erdgeschoss', 'anderer Stock', '4. Stock'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Ihre Reisetasche ist kaputt, Sie brauchen eine neue.',
              options: ['2. Stock', '3. Stock', 'anderer Stock'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body: 'Liebe Franzi,\n\nendlich habe ich Zeit zu schreiben. Seit drei Wochen arbeite ich in einem Hotel in den Bergen. Am Anfang war es schwer: Ich musste um fünf Uhr aufstehen und kannte niemanden. Jetzt habe ich andere Zeiten und fange erst um zehn an. Meine Kollegen kommen aus sechs Ländern, wir sprechen alle Deutsch miteinander. Das ist gut für mich!\n\nNur das Wetter ist schlecht. Eigentlich wollte ich viel wandern, aber es regnet fast jeden Tag. Deshalb gehe ich in meiner Freizeit ins Schwimmbad im Dorf.\n\nIm September habe ich eine Woche Urlaub. Kann ich dann bei dir wohnen? Hotels in Hamburg sind mir zu teuer. Ich koche auch jeden Abend für uns!\n\nDeine Milena',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l11',
              question: 'Was war am Anfang ein Problem für Milena?',
              options: [
                'Sie verstand kein Deutsch.',
                'Sie musste sehr früh anfangen.',
                'Sie hatte zu wenig Arbeit.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Was gefällt ihr an den Kollegen?',
              options: [
                'Sie kommen alle aus ihrem Land.',
                'Sie kochen gern zusammen.',
                'Sie kann mit ihnen Deutsch üben.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l13',
              question: 'Warum geht sie nicht wandern?',
              options: [
                'Sie mag die Berge nicht.',
                'Das Wetter ist zu schlecht.',
                'Sie hat keine Zeit.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l14',
              question: 'Was macht sie in der Freizeit?',
              options: [
                'Sie lernt kochen.',
                'Sie besucht Franzi.',
                'Sie schwimmt.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l15',
              question: 'Was möchte Milena im September?',
              options: [
                'bei Franzi übernachten',
                'in Hamburg arbeiten',
                'mit Franzi in ein Hotel gehen',
              ],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر X.',
          texts: [
            ReadingText(
              heading: 'a · Umzug leicht gemacht',
              body: 'Zwei starke Männer und ein großes Auto. Auch am Wochenende. Ab 49 € pro Stunde.',
            ),
            ReadingText(
              heading: 'b · Sprachcafé im Stadthaus',
              body: 'Jeden Mittwoch 18 Uhr: Deutsch sprechen bei Tee und Kuchen. Kostenlos, ohne Anmeldung.',
            ),
            ReadingText(
              heading: 'c · Schwimmkurse',
              body: 'Für Kinder ab 5 Jahren. Kleine Gruppen, immer samstags. Hallenbad Nord.',
            ),
            ReadingText(
              heading: 'd · Haustierhilfe Pfote',
              body: 'Sie fahren weg? Wir füttern Ihre Katze und gehen mit Ihrem Hund spazieren.',
            ),
            ReadingText(
              heading: 'e · Kochen wie in Italien',
              body: 'Kurs für Erwachsene, vier Abende, alle Zutaten im Preis.',
            ),
            ReadingText(
              heading: 'f · Alte Handys?',
              body: 'Wir kaufen Ihr altes Telefon, auch wenn es kaputt ist. Geld sofort.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l16',
              question: 'Sina macht zwei Wochen Urlaub und kann ihren Hund nicht mitnehmen.',
              letters: 'abcdefx',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l17',
              question:
                  'Oleg möchte besser Deutsch sprechen, aber nichts bezahlen.',
              letters: 'abcdefx',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l18',
              question:
                  'Familie Arslan zieht am Samstag in eine andere Wohnung.',
              letters: 'abcdefx',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'Greta ist dreißig und möchte schwimmen lernen.',
              letters: 'abcdefx',
              answer: 'x',
            ),
            LetterQuestion(
              id: 'l20',
              question:
                  'Bens Handy funktioniert nicht mehr. Er möchte es verkaufen.',
              letters: 'abcdefx',
              answer: 'f',
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist Radio Welle Süd mit dem Wetter: Heute bleibt es noch trocken bei zwanzig Grad. Morgen kommt aber starker Wind, und am Nachmittag regnet es. Erst am Wochenende wird es wieder schön.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Wie wird das Wetter morgen?',
                options: ['trocken und warm', 'sonnig', 'windig und nass'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Frau Petersen, hier ist die Autowerkstatt. Die Bremsen sind neu, aber wir haben noch ein Problem mit dem Licht gefunden. Das Auto ist deshalb erst morgen Mittag fertig, nicht heute Abend.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Wann kann Frau Petersen das Auto abholen?',
                options: ['übermorgen', 'morgen Mittag', 'heute Abend'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Fahrgäste, wegen einer Baustelle hält die Linie zwölf heute nicht am Theater. Bitte steigen Sie am Marktplatz aus und gehen Sie fünf Minuten zu Fuß.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Was sollen die Fahrgäste zum Theater tun?',
                options: [
                  'ein Stück laufen',
                  'bis zum Ende fahren',
                  'eine andere Linie nehmen',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hi Robin, hier ist Sophie. Der Film gestern war super, schade, dass du nicht da warst! Du, ich glaube, meine Brille liegt noch bei dir in der Küche. Kannst du sie mir morgen in die Uni mitbringen?',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                question: 'Was hat Sophie vergessen?',
                options: ['ihre Karte', 'ihre Brille', 'ihr Buch'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie hören eine Information für unsere Gäste. Die Stadtführung heute beginnt um elf vor dem Rathaus. Sie dauert zwei Stunden. Kinder gehen mit, ohne zu bezahlen. Bitte ziehen Sie bequeme Schuhe an.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                question: 'Was ist für Kinder anders?',
                options: [
                  'Sie haben eine eigene Führung.',
                  'Sie treffen sich früher.',
                  'Sie bezahlen nichts.',
                ],
                answer: 2,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر الحرف المناسب لكل سؤال. كل حرف يُستعمل مرّة واحدة على الأكثر.',
          maxPlays: 1,
          texts: [
            ReadingText(heading: 'a', body: 'im Büro'),
            ReadingText(heading: 'b', body: 'im Fitnessstudio'),
            ReadingText(heading: 'c', body: 'bei den Eltern'),
            ReadingText(heading: 'd', body: 'im Garten'),
            ReadingText(heading: 'e', body: 'beim Zahnarzt'),
            ReadingText(heading: 'f', body: 'auf dem Flohmarkt'),
            ReadingText(heading: 'g', body: 'am Bahnhof'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Vera! Wollen wir uns diese Woche mal treffen? Vielleicht am Montag?',
                ),
                ListeningLine(
                  'Montag ist schlecht, da muss ich nach der Arbeit noch zum Zahnarzt.',
                  voice: 1,
                ),
                ListeningLine('Und Dienstag?'),
                ListeningLine(
                  'Dienstags bin ich immer im Fitnessstudio, das weißt du doch.',
                  voice: 1,
                ),
                ListeningLine('Stimmt. Mittwoch?'),
                ListeningLine(
                  'Am Mittwoch bleibe ich länger im Büro. Mein Chef ist krank, und ich mache seine Arbeit.',
                  voice: 1,
                ),
                ListeningLine('Du Arme! Was ist mit Donnerstag?'),
                ListeningLine(
                  'Da kommt meine Schwester mit dem Zug aus Wien. Ich hole sie ab.',
                  voice: 1,
                ),
                ListeningLine('Und am Freitag?'),
                ListeningLine(
                  'Am Freitag fahre ich mit ihr zu unseren Eltern. Aber weißt du was? Komm am Samstag mit uns auf den Flohmarkt!',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h6',
                question: 'Montag',
                letters: 'abcdefg',
                answer: 'e',
              ),
              more: [
                LetterQuestion(
                  id: 'h7',
                  question: 'Dienstag',
                  letters: 'abcdefg',
                  answer: 'b',
                ),
                LetterQuestion(
                  id: 'h8',
                  question: 'Mittwoch',
                  letters: 'abcdefg',
                  answer: 'a',
                ),
                LetterQuestion(
                  id: 'h9',
                  question: 'Donnerstag',
                  letters: 'abcdefg',
                  answer: 'g',
                ),
                LetterQuestion(
                  id: 'h10',
                  question: 'Freitag',
                  letters: 'abcdefg',
                  answer: 'c',
                ),
              ],
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Was möchtest du anziehen? Es ist kalt!'),
                ListeningLine(
                  'Den Mantel finde ich zu warm. Ich nehme den dicken Pullover und einen Schal.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Was zieht das Mädchen an?',
                options: ['Pullover und Schal', 'eine Jacke', 'den Mantel'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Fährst du mit dem Zug in den Urlaub?'),
                ListeningLine(
                  'Der Zug war mir zu voll, und fliegen mag ich nicht. Ich fahre mit meinem Bruder im Auto mit.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                question: 'Wie reist die Frau?',
                options: ['mit dem Flugzeug', 'mit dem Auto', 'mit dem Zug'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was brauchen wir noch für den Salat? Tomaten?'),
                ListeningLine(
                  'Tomaten sind da, Öl auch. Nur die Gurke fehlt noch.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                question: 'Was muss man noch kaufen?',
                options: ['Tomaten', 'Öl', 'eine Gurke'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und, wie war die Wohnung?'),
                ListeningLine(
                  'Hell und ruhig, und die Miete geht auch. Aber sie liegt im fünften Stock, ohne Aufzug. Das geht nicht mit dem Kinderwagen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h14',
                question: 'Was ist das Problem mit der Wohnung?',
                options: [
                  'Es gibt keinen Aufzug.',
                  'Sie ist zu teuer.',
                  'Sie ist zu laut.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du die Prüfung geschafft?'),
                ListeningLine(
                  'Den schriftlichen Teil schon. Das Sprechen muss ich noch einmal machen, im Juni.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h15',
                question: 'Was muss der Mann noch einmal machen?',
                options: [
                  'den ganzen Kurs',
                  'die mündliche Prüfung',
                  'die schriftliche Prüfung',
                ],
                answer: 1,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 4',
          instruction:
              'ستسمع مقابلة. هل الجملة موافقة لما قيل؟ اختر Ja أو Nein.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute ist Bäcker Ahmet Kaya bei uns im Studio. Herr Kaya, wann stehen Sie auf?',
                ),
                ListeningLine(
                  'Um zwei Uhr nachts. Früher war das schwer, heute brauche ich nicht mal einen Wecker.',
                  voice: 1,
                ),
                ListeningLine('War Bäcker immer Ihr Traumberuf?'),
                ListeningLine(
                  'Nein, ich wollte Lehrer werden. Aber dann habe ich in den Ferien in einer Bäckerei geholfen, und das war\'s.',
                  voice: 1,
                ),
                ListeningLine('Jetzt haben Sie ein eigenes Geschäft.'),
                ListeningLine(
                  'Ja, seit vier Jahren. Meine Frau macht die Rechnungen, und wir haben drei Angestellte.',
                  voice: 1,
                ),
                ListeningLine('Was verkaufen Sie am besten?'),
                ListeningLine(
                  'Unser Nussbrot. Das Rezept kommt von meiner Großmutter.',
                  voice: 1,
                ),
                ListeningLine('Und am Sonntag?'),
                ListeningLine(
                  'Da bleibt der Laden zu. Der Sonntag gehört den Kindern.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h16',
                question: 'Herr Kaya braucht einen Wecker.',
                options: ['Ja', 'Nein'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h17',
                  question: 'Als junger Mann wollte er Lehrer sein.',
                  options: ['Ja', 'Nein'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Er arbeitet ganz allein.',
                  options: ['Ja', 'Nein'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question: 'Das Nussbrot ist sehr beliebt.',
                  options: ['Ja', 'Nein'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'Am Sonntag ist sein Geschäft offen.',
                  options: ['Ja', 'Nein'],
                  answer: 1,
                  fixedOrder: true,
                ),
              ],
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
          title: 'Teil 1',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie wollten heute mit Ihrem Freund Jannis ins Kino gehen, aber Sie kommen später. Schreiben Sie ihm eine kurze Nachricht.',
          points: [
            'Entschuldigen Sie sich.',
            'Schreiben Sie, warum Sie später kommen.',
            'Machen Sie einen Vorschlag für eine neue Uhrzeit.',
          ],
          targetWords: 25,
          model: 'Hallo Jannis, tut mir leid, ich komme zu spät! Mein Bus steht im Stau, und mein Handy ist fast leer. Wollen wir den Film um 20:30 Uhr nehmen? Ich kaufe das Popcorn. Bis gleich!',
        ),
        WritingTask(
          id: 'w2',
          title: 'Teil 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Ihre Chefin, Frau Winter, hat Sie zu einem Sommerfest eingeladen. Schreiben Sie ihr eine E-Mail.',
          points: [
            'Bedanken Sie sich und sagen Sie, dass Sie kommen.',
            'Fragen Sie, ob Sie etwas mitbringen können.',
            'Fragen Sie nach dem Weg.',
          ],
          targetWords: 35,
          model: 'Sehr geehrte Frau Winter,\n\nvielen Dank für Ihre Einladung zum Sommerfest. Ich komme sehr gern! Kann ich etwas mitbringen, zum Beispiel einen Salat? Ich habe kein Auto. Wie komme ich vom Bahnhof zu Ihnen?\n\nMit freundlichen Grüßen\nYasmin Karoui',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Fragen zur Person',
          instruction: 'لكل كلمة في البطاقات، اطرح سؤالاً ثم أجب عنه، كأنّك تتحدّث مع شريك.',
          prompt: 'Stellen Sie Ihrer Partnerin oder Ihrem Partner vier Fragen und antworten Sie.',
          points: ['Geburtstag?', 'Wohnort?', 'Beruf?', 'Hobby?'],
          phrases: ['Wann bist du …?', 'Seit wann …?', 'Was machst du …?'],
          model: [
            ListeningLine('Wann hast du Geburtstag?'),
            ListeningLine(
              'Am zweiten November. Ich feiere immer mit meiner Familie.',
              voice: 1,
            ),
            ListeningLine('Seit wann wohnst du hier?'),
            ListeningLine(
              'Seit zwei Jahren. Vorher habe ich in Sfax gewohnt.',
              voice: 1,
            ),
            ListeningLine('Was bist du von Beruf?'),
            ListeningLine(
              'Ich bin Mechaniker, aber jetzt mache ich einen Sprachkurs.',
              voice: 1,
            ),
            ListeningLine('Was machst du gern in deiner Freizeit?'),
            ListeningLine(
              'Ich gehe gern angeln, weil es so ruhig ist.',
              voice: 1,
            ),
          ],
          checklist: [
            'طرحتُ سؤالاً لكل بطاقة.',
            'الفعل في مكانه: أوّلاً في سؤال نعم/لا، وبعد أداة السؤال في غيره.',
            'أجبتُ عن كل سؤال بجملة كاملة.',
          ],
          answerTime: Duration(seconds: 90),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Teil 2: Von sich erzählen',
          instruction: 'تحدّث عن الموضوع نحو دقيقتين. النقاط تساعدك.',
          prompt: 'Was machen Sie mit Ihrem Geld?',
          points: ['einkaufen?', 'reisen?', 'sparen?', 'Kleidung?'],
          phrases: [
            'Das meiste Geld brauche ich für …',
            'Ich spare, weil …',
            'Letzten Monat habe ich …',
          ],
          model: [
            ListeningLine(
              'Das meiste Geld brauche ich für die Miete und das Essen. Ich kaufe einmal in der Woche auf dem Markt ein, weil es dort billiger ist. Für Kleidung gebe ich nicht viel aus. Letzten Monat habe ich nur ein Paar Schuhe gekauft. Ich reise gern, aber Reisen kosten viel. Deshalb spare ich jeden Monat fünfzig Euro. Nächstes Jahr möchte ich nach Österreich fahren.',
            ),
          ],
          checklist: [
            'تحدّثتُ عن كل النقاط.',
            'ربطتُ الجمل: [[und]]، [[aber]]، [[weil]]، [[dann]].',
            'أعطيتُ مثالاً من حياتي.',
            'تكلّمتُ بلا توقّف طويل.',
          ],
          answerTime: Duration(seconds: 120),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Gemeinsam etwas planen',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Sie wollen für Ihren Freund Patrick ein Geschenk kaufen und suchen einen Termin am Samstag. Ihre Termine: 9–11 Uhr Deutschkurs, 13 Uhr Mittagessen bei Oma, ab 18 Uhr Kino.',
          points: [
            'Wann haben beide Zeit?',
            'Wo treffen Sie sich?',
            'Was kaufen Sie?',
          ],
          phrases: [
            'Hast du um … Zeit?',
            'Da kann ich leider nicht, weil …',
            'Was hältst du von …?',
          ],
          model: [
            ListeningLine(
              'Patrick hat bald Geburtstag. Hast du am Samstag um zehn Zeit?',
            ),
            ListeningLine(
              'Um zehn kann ich leider nicht, weil ich Fußball spiele. Geht es um vierzehn Uhr?',
              voice: 1,
            ),
            ListeningLine(
              'Da bin ich noch bei meiner Oma. Was hältst du von sechzehn Uhr?',
            ),
            ListeningLine(
              'Ja, das passt gut. Treffen wir uns vor dem Kaufhaus?',
              voice: 1,
            ),
            ListeningLine('Gern. Was kaufen wir? Ein Buch?'),
            ListeningLine(
              'Er liest nicht so gern. Aber er kocht viel.',
              voice: 1,
            ),
            ListeningLine('Dann kaufen wir ihm ein Kochbuch und Gewürze!'),
            ListeningLine(
              'Super Idee. Also, Samstag um vier vor dem Kaufhaus.',
              voice: 1,
            ),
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
