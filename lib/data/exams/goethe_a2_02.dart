import '../../models/exam.dart';

/// «امتحان تدريبي على شكل Goethe A2 – رقم 2».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const goetheA2Exam02 = PracticeExam(
  id: 'goethe-a2-02',
  format: ExamFormat.goethe,
  levelCode: 'A2',
  number: 2,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Schule auf dem Schiff',
              body: 'Für 34 Jugendliche beginnt am Montag ein besonderes Schuljahr. Sie fahren sechs Monate lang mit dem Segelschiff „Möwe“ über das Meer, von Kiel bis nach Südamerika und zurück. An Bord sind auch fünf Lehrerinnen und Lehrer, denn der Unterricht geht weiter: Mathe am Vormittag, Kochen und Putzen am Nachmittag. Jeder muss auch nachts einmal arbeiten.\n\n„Handys gibt es nur im Hafen“, sagt Kapitänin Ulla Brandt. „Am Anfang finden das alle schrecklich. Nach zwei Wochen spricht niemand mehr darüber.“ Die Reise kostet viel Geld. Wer nicht genug hat, kann aber Hilfe von einem Verein bekommen.\n\nJonte, 16, freut sich auf die Tiere im Meer. Nur vor einer Sache hat er Angst: „Ich werde schon im Bus krank. Wie wird das erst auf dem Schiff?“',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question: 'Wie lange dauert die Reise?',
              options: ['zwei Wochen', 'ein ganzes Jahr', 'ein halbes Jahr'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Was machen die Jugendlichen am Nachmittag?',
              options: [
                'Sie arbeiten auf dem Schiff.',
                'Sie haben frei.',
                'Sie haben Mathe.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Was sagt die Kapitänin über Handys?',
              options: [
                'Alle sprechen immer darüber.',
                'Die Jugendlichen gewöhnen sich daran.',
                'Man darf sie nachts benutzen.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Was kann man tun, wenn man wenig Geld hat?',
              options: [
                'einen Verein fragen',
                'auf dem Schiff mehr arbeiten',
                'kürzer mitfahren',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Wovor hat Jonte Angst?',
              options: [
                'vor dem Unterricht',
                'vor den Tieren',
                'dass er krank wird',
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
              heading: 'Bürgerhaus Lindenhof – Programm',
              body: 'Raum 1: Computerkurs für Senioren, Mo 10 Uhr\nRaum 2: Nähen und Reparieren, Di 18 Uhr\nRaum 3: Hilfe bei Briefen und Formularen, Mi 14–17 Uhr\nRaum 4: Chor „Klangvoll“, Do 19 Uhr\nRaum 5: Spielgruppe für Kinder bis 3 Jahre mit Eltern, Fr 9 Uhr\nSaal: Konzerte, Feste (kann man mieten, Büro im 1. Stock)\nGarten: Gemeinsam Gemüse pflanzen, Sa 11 Uhr',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Sie haben einen Brief vom Amt bekommen und verstehen ihn nicht.',
              options: ['anderer Raum', 'Raum 3', 'Raum 1'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l7',
              question:
                  'Ihre Hose ist kaputt. Sie möchten sie selbst reparieren.',
              options: ['Raum 2', 'anderer Raum', 'Raum 4'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Sie singen gern.',
              options: ['anderer Raum', 'Raum 4', 'Raum 5'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Sie möchten Ihre Hochzeit im Bürgerhaus feiern.',
              options: ['Raum 5', 'Raum 1', 'anderer Raum'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Ihr Sohn ist zwei Jahre alt und möchte mit anderen Kindern spielen.',
              options: ['anderer Raum', 'Raum 5', 'Raum 2'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body: 'Lieber Herr Schuster,\n\nwir wohnen jetzt seit einem Monat in Ihrer Wohnung in der Ahornstraße und sind sehr zufrieden. Die Nachbarn sind freundlich, und die Kinder haben schon Freunde im Hof gefunden.\n\nLeider gibt es zwei Probleme. Die Heizung im Kinderzimmer wird nicht warm, und es ist schon Oktober. Außerdem schließt das Fenster in der Küche nicht richtig. Mein Mann hat versucht, es zu reparieren, aber ohne Erfolg.\n\nKönnen Sie bitte schnell einen Handwerker schicken? Ich bin vormittags immer zu Hause, denn ich arbeite erst ab 13 Uhr. Am Freitag sind wir aber nicht da, weil meine Eltern Hochzeitstag feiern.\n\nNoch eine Frage: Dürfen wir im Hof ein kleines Regal für die Schuhe der Kinder aufstellen?\n\nMit freundlichen Grüßen\nDina Petrova',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l11',
              question: 'Wie findet Frau Petrova die Wohnung?',
              options: [
                'Sie ist ihr zu klein.',
                'Sie ist ihr zu laut.',
                'Sie gefällt ihr gut.',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l12',
              question: 'Was ist im Kinderzimmer das Problem?',
              options: [
                'Es ist kalt.',
                'Es ist zu dunkel.',
                'Das Fenster ist kaputt.',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l13',
              question: 'Wer wollte das Fenster reparieren?',
              options: [
                'Herr Schuster',
                'Frau Petrovas Mann',
                'ein Handwerker',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l14',
              question: 'Wann passt es Frau Petrova?',
              options: [
                'am Donnerstagvormittag',
                'am Freitagvormittag',
                'am Donnerstagabend',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l15',
              question: 'Was möchte Frau Petrova im Hof?',
              options: [
                'Fahrräder parken',
                'mit den Kindern feiern',
                'Schuhe abstellen',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر X.',
          texts: [
            ReadingText(
              heading: 'a · Nachhilfe Mathe',
              body: 'Student hilft Schülern der Klassen 5 bis 10. Auch online. 15 € pro Stunde.',
            ),
            ReadingText(
              heading: 'b · Theater für alle',
              body: 'Montag ist Studententag: alle Karten nur 8 €!',
            ),
            ReadingText(
              heading: 'c · Bio-Kiste Grünkorn',
              body: 'Frisches Obst und Gemüse, jede Woche direkt an Ihre Tür.',
            ),
            ReadingText(
              heading: 'd · Wander-Freunde',
              body: 'Jeden Sonntag eine leichte Tour. Treffpunkt Bahnhof, 9 Uhr. Alle sind willkommen.',
            ),
            ReadingText(
              heading: 'e · Computer-Doktor',
              body: 'Ihr Laptop ist langsam? Wir kommen zu Ihnen nach Hause.',
            ),
            ReadingText(
              heading: 'f · Zimmer gesucht',
              body: 'Ruhige Krankenschwester sucht ab März ein Zimmer in einer WG.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l16',
              question: 'Lena studiert und möchte günstig ein Stück sehen.',
              letters: 'abcdefx',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l17',
              question:
                  'Herr Otto ist alt und kann nicht mehr auf den Markt gehen.',
              letters: 'abcdefx',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l18',
              question: 'Pawel ist neu in der Stadt und möchte draußen Leute kennenlernen.',
              letters: 'abcdefx',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l19',
              question: 'In der WG von Mia ist ab März ein Zimmer frei.',
              letters: 'abcdefx',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l20',
              question:
                  'Frau Yildiz sucht einen neuen Laptop zum halben Preis.',
              letters: 'abcdefx',
              answer: 'x',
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
                  'Guten Tag, hier ist die Kinderarztpraxis Doktor Lorenz. Wir haben im Moment sehr viele Patienten. Wenn Sie nur ein Rezept brauchen, schreiben Sie uns bitte eine E-Mail. In einem Notfall wählen Sie die eins eins zwei.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                question: 'Was soll man tun, wenn man ein Rezept möchte?',
                options: [
                  'in die Praxis kommen',
                  'eine E-Mail schreiben',
                  'die 112 anrufen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und nun der Verkehr: Auf der Autobahn sieben zwischen Kassel und Göttingen liegt ein Baum auf der Straße. Fahren Sie bitte langsam. Es gibt dort acht Kilometer Stau.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                question: 'Warum gibt es Stau?',
                options: [
                  'Es gibt eine Baustelle.',
                  'Es hat geschneit.',
                  'Etwas liegt auf der Straße.',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Schatz, ich bin\'s. Der Kühlschrank kommt heute doch nicht. Die Firma hat gerade angerufen, sie bringen ihn morgen zwischen acht und zwölf. Kannst du da zu Hause sein? Ich habe eine Besprechung.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                question: 'Was möchte die Frau?',
                options: [
                  'dass ihr Mann zu Hause wartet',
                  'dass ihr Mann einkauft',
                  'dass ihr Mann die Firma anruft',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Liebe Studierende, die Bibliothek schließt heute wegen einer Feier schon um sechzehn Uhr. Die Bücher können Sie bis Mitternacht in den Kasten neben dem Eingang legen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                question: 'Was kann man um 20 Uhr noch machen?',
                options: [
                  'Bücher ausleihen',
                  'Bücher zurückgeben',
                  'in der Bibliothek lernen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Willkommen im Museum! Im ersten Saal sehen Sie Bilder aus dem neunzehnten Jahrhundert. Fotografieren ist erlaubt, aber bitte ohne Blitz. Ihre Jacken und Taschen müssen Sie unten lassen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                question: 'Was darf man im Museum?',
                options: [
                  'die Tasche mitnehmen',
                  'die Bilder anfassen',
                  'Fotos machen',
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
            ReadingText(heading: 'a', body: 'Getränke'),
            ReadingText(heading: 'b', body: 'Kuchen'),
            ReadingText(heading: 'c', body: 'Musik'),
            ReadingText(heading: 'd', body: 'Stühle'),
            ReadingText(heading: 'e', body: 'Grill'),
            ReadingText(heading: 'f', body: 'Einladungen'),
            ReadingText(heading: 'g', body: 'Spiele für Kinder'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Also, unser Hoffest ist in zwei Wochen. Wer macht was?',
                ),
                ListeningLine(
                  'Ich habe schon mit Frau Pohl gesprochen. Sie backt zwei Apfelkuchen.',
                  voice: 1,
                ),
                ListeningLine('Wunderbar! Und Herr Amiri?'),
                ListeningLine(
                  'Der hat einen großen Grill im Keller. Den bringt er mit.',
                  voice: 1,
                ),
                ListeningLine(
                  'Sehr gut. Mein Sohn Lukas möchte auch helfen. Er schreibt am Computer die Einladungen.',
                ),
                ListeningLine(
                  'Prima. Und Familie Brandt? Die haben doch die Band.',
                  voice: 1,
                ),
                ListeningLine(
                  'Leider spielt die Band an dem Tag woanders. Aber Herr Brandt fährt zum Getränkemarkt. Er hat das große Auto.',
                ),
                ListeningLine('Und du?', voice: 1),
                ListeningLine(
                  'Ich denke mir ein paar Spiele für die Kleinen aus.',
                ),
                ListeningLine(
                  'Dann frage ich in der Schule, ob wir Stühle leihen können.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h6',
                question: 'Frau Pohl',
                letters: 'abcdefg',
                answer: 'b',
              ),
              more: [
                LetterQuestion(
                  id: 'h7',
                  question: 'Herr Amiri',
                  letters: 'abcdefg',
                  answer: 'e',
                ),
                LetterQuestion(
                  id: 'h8',
                  question: 'Lukas',
                  letters: 'abcdefg',
                  answer: 'f',
                ),
                LetterQuestion(
                  id: 'h9',
                  question: 'Herr Brandt',
                  letters: 'abcdefg',
                  answer: 'a',
                ),
                LetterQuestion(
                  id: 'h10',
                  question: 'die Person, die zuerst spricht',
                  letters: 'abcdefg',
                  answer: 'g',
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
                ListeningLine('Nehmen Sie das Zimmer mit Blick auf den See?'),
                ListeningLine(
                  'Das ist schön, aber teuer. Ich nehme das Zimmer zum Garten. Das zur Straße ist mir zu laut.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h11',
                question: 'Welches Zimmer nimmt der Gast?',
                options: [
                  'das Zimmer zum Garten',
                  'das Zimmer zur Straße',
                  'das Zimmer zum See',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Was hast du denn mit dem Arm gemacht? Beim Skifahren?',
                ),
                ListeningLine(
                  'Nein, viel dümmer! Ich bin zu Hause von der Leiter gefallen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h12',
                question: 'Wie ist das passiert?',
                options: [
                  'auf der Straße',
                  'beim Skifahren',
                  'bei der Arbeit im Haus',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie war dein erster Arbeitstag?'),
                ListeningLine(
                  'Die Kollegen sind nett, und das Büro ist modern. Nur in der Kantine war das Essen furchtbar!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h13',
                question: 'Was hat dem Mann nicht gefallen?',
                options: ['das Essen', 'die Kollegen', 'das Büro'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann kommt denn der Bus?'),
                ListeningLine(
                  'Der kommt heute gar nicht. Hier steht: Streik bis morgen.',
                  voice: 1,
                ),
                ListeningLine('Dann nehmen wir ein Taxi.'),
                ListeningLine(
                  'Zu Fuß sind es doch nur zehn Minuten!',
                  voice: 1,
                ),
                ListeningLine('Na gut, dann gehen wir.'),
              ],
              question: ChoiceQuestion(
                id: 'h14',
                question: 'Wie kommen die beiden nach Hause?',
                options: ['mit dem Taxi', 'zu Fuß', 'mit dem Bus'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Möchten Sie zum Fisch Reis oder Kartoffeln?'),
                ListeningLine('Lieber einen Salat, bitte.', voice: 1),
                ListeningLine('Und zu trinken?'),
                ListeningLine('Ein Mineralwasser.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h15',
                question: 'Was isst die Frau zum Fisch?',
                options: ['Kartoffeln', 'Reis', 'Salat'],
                answer: 2,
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
                  'Bei uns ist heute Miriam Voss. Sie lebt seit einem Jahr ohne Auto. Frau Voss, warum?',
                ),
                ListeningLine(
                  'Ganz einfach: Mein altes Auto ist kaputtgegangen, und ein neues war mir zu teuer.',
                  voice: 1,
                ),
                ListeningLine('Und wie kommen Sie zur Arbeit?'),
                ListeningLine(
                  'Mit dem Fahrrad, acht Kilometer. Nur bei Eis nehme ich die Straßenbahn.',
                  voice: 1,
                ),
                ListeningLine('Vermissen Sie das Auto?'),
                ListeningLine(
                  'Beim Einkaufen schon. Kisten mit Wasser kann ich nicht tragen. Die lasse ich mir jetzt bringen.',
                  voice: 1,
                ),
                ListeningLine('Was sagen Ihre Kinder?'),
                ListeningLine(
                  'Meine Tochter war sauer, sie ist sechzehn und wollte bald fahren lernen. Aber jetzt findet sie es gut.',
                  voice: 1,
                ),
                ListeningLine('Sparen Sie viel Geld?'),
                ListeningLine(
                  'Ungefähr zweihundert Euro im Monat. Damit machen wir im Sommer eine Reise.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h16',
                question:
                    'Frau Voss hat ihr Auto verkauft, um Geld zu verdienen.',
                options: ['Ja', 'Nein'],
                answer: 1,
                fixedOrder: true,
              ),
              more: [
                ChoiceQuestion(
                  id: 'h17',
                  question: 'Sie fährt meistens mit dem Rad zur Arbeit.',
                  options: ['Ja', 'Nein'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h18',
                  question: 'Getränke trägt sie selbst nach Hause.',
                  options: ['Ja', 'Nein'],
                  answer: 1,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h19',
                  question: 'Ihre Tochter fand die Idee zuerst schlecht.',
                  options: ['Ja', 'Nein'],
                  answer: 0,
                  fixedOrder: true,
                ),
                ChoiceQuestion(
                  id: 'h20',
                  question: 'Das gesparte Geld gibt sie für eine Reise aus.',
                  options: ['Ja', 'Nein'],
                  answer: 0,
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
          prompt: 'Sie sind bei einem Freund eingeladen, aber Sie finden das Haus nicht. Schreiben Sie Ihrem Freund Emil eine Nachricht.',
          points: [
            'Schreiben Sie, wo Sie jetzt sind.',
            'Fragen Sie nach dem Weg.',
            'Bitten Sie ihn, Sie anzurufen.',
          ],
          targetWords: 25,
          model: 'Hallo Emil, ich finde dein Haus nicht! Ich stehe jetzt vor einer Apotheke am Lindenplatz. Muss ich links oder rechts gehen? Welche Hausnummer hast du? Ruf mich bitte schnell an. Danke!',
        ),
        WritingTask(
          id: 'w2',
          title: 'Teil 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Sie haben einen Termin bei Ihrer Deutschlehrerin, Frau Albers, aber Sie können nicht kommen. Schreiben Sie ihr eine E-Mail.',
          points: [
            'Sagen Sie, dass Sie nicht kommen können.',
            'Schreiben Sie, warum.',
            'Bitten Sie um einen neuen Termin.',
          ],
          targetWords: 35,
          model: 'Sehr geehrte Frau Albers,\n\nleider kann ich am Dienstag nicht zu unserem Termin kommen, weil ich an diesem Tag lange arbeiten muss. Haben Sie vielleicht am Donnerstag oder Freitag Zeit? Ich kann immer ab 16 Uhr. Vielen Dank für Ihre Hilfe!\n\nMit freundlichen Grüßen\nBilal Hamdi',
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
          points: ['Familie?', 'Lieblingsessen?', 'Urlaub?', 'Sprachen?'],
          phrases: [
            'Wie groß ist …?',
            'Was isst du am liebsten?',
            'Warst du schon einmal in …?',
          ],
          model: [
            ListeningLine('Wie groß ist deine Familie?'),
            ListeningLine(
              'Wir sind fünf Personen: meine Eltern, zwei Brüder und ich.',
              voice: 1,
            ),
            ListeningLine('Was isst du am liebsten?'),
            ListeningLine(
              'Am liebsten esse ich Couscous mit Gemüse.',
              voice: 1,
            ),
            ListeningLine('Wohin fährst du gern in den Urlaub?'),
            ListeningLine('Ans Meer, weil ich gern schwimme.', voice: 1),
            ListeningLine('Welche Sprachen sprichst du?'),
            ListeningLine(
              'Arabisch und Englisch, und seit einem Jahr lerne ich Deutsch.',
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
          prompt: 'Was machen Sie am Wochenende?',
          points: [
            'ausschlafen?',
            'Freunde treffen?',
            'Haushalt?',
            'Ausflüge?',
          ],
          phrases: [
            'Am Samstag … ich meistens …',
            'Danach …',
            'Letztes Wochenende habe ich …',
          ],
          model: [
            ListeningLine(
              'Am Samstag schlafe ich lange, weil ich in der Woche früh aufstehen muss. Danach putze ich die Wohnung und kaufe ein. Das macht mir keinen Spaß, aber es muss sein. Am Abend treffe ich meistens Freunde. Wir kochen zusammen oder gehen ins Café. Letztes Wochenende habe ich einen Ausflug in die Berge gemacht. Das Wetter war toll, aber am Montag war ich sehr müde.',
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
          prompt: 'Sie wollen zusammen für eine Prüfung lernen und suchen einen Termin am Mittwoch. Ihre Termine: 8–12 Uhr Arbeit, 14–15 Uhr Arzt, ab 19 Uhr Besuch von Freunden.',
          points: [
            'Wann haben beide Zeit?',
            'Wo lernen Sie?',
            'Was bringen Sie mit?',
          ],
          phrases: [
            'Wie wäre es um …?',
            'Das passt mir nicht so gut.',
            'Dann machen wir es so: …',
          ],
          model: [
            ListeningLine(
              'Wollen wir am Mittwoch zusammen lernen? Wie wäre es um zwölf?',
            ),
            ListeningLine(
              'Um zwölf esse ich mit meiner Mutter. Und um vierzehn Uhr?',
              voice: 1,
            ),
            ListeningLine(
              'Das passt mir nicht so gut, ich muss zum Arzt. Aber ab halb vier habe ich Zeit.',
            ),
            ListeningLine('Halb vier ist gut. Kommst du zu mir?', voice: 1),
            ListeningLine(
              'Bei dir ist es oft laut. Sollen wir in die Bibliothek gehen?',
            ),
            ListeningLine('Gute Idee. Ich bringe die Übungen mit.', voice: 1),
            ListeningLine(
              'Und ich das Wörterbuch. Dann machen wir es so: Mittwoch, halb vier, Bibliothek.',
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
