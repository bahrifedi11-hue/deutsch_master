import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam10 = LevelExam(
  id: 'a1-level-exam-10',
  levelCode: 'A1',
  number: 10,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: A1Lesson.presentRegular,
              question: 'Was ___ du dazu? – Ich finde die Idee gut.',
              options: ['sagt', 'sagst', 'sage'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Was ___ Sie mir? – Ich empfehle die Fischsuppe.',
              options: ['empfiehlt', 'empfiehlst', 'empfehlen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Die Ärztin ___ das Fieber.',
              options: ['misst', 'messt', 'messen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Es regnet, ___ bleiben wir heute zu Hause.',
              options: ['aber', 'also', 'denn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Kerze auf dem Tisch ist rot.',
              options: ['Der', 'Das', 'Die'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: 'Wo ist ___ Kamera? Ich will ein Foto machen.',
              options: ['die', 'der', 'das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Diese ___ sind zu klein. Haben Sie Größe 42?',
              options: ['Schuh', 'Schuhe', 'Schuhen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: '___ Jeans ist mir zu lang.',
              options: ['Der', 'Den', 'Die'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Bitte schreiben Sie ___ Empfänger auf das Paket.',
              options: ['den', 'der', 'dem'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusativePronouns,
              question:
                  'Wir machen am Freitag eine Party. Ich lade ___ ein, Ali!',
              options: ['dir', 'du', 'dich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.negation,
              question: 'Bist du schon fertig? – Nein, ___.',
              options: ['noch nicht', 'nicht mehr', 'noch kein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.possessives,
              question: 'Hast du ___ Pass dabei? Wir fahren ins Ausland.',
              options: ['dein', 'deinen', 'deine'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.separableVerbs,
              question: 'Bitte ___ Sie im Kurs Ihr Handy aus.',
              options: ['ausschalten', 'schaltet', 'schalten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.modalVerbs1,
              question: '___ du mir diesen Brief übersetzen?',
              options: ['Kannst', 'Kann', 'Könnt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Rauchen ist im Krankenhaus ___.',
              options: ['erlaubt', 'verboten', 'geöffnet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.time,
              question: 'Ich arbeite heute ___ 8 bis 16 Uhr.',
              options: ['ab', 'um', 'von'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.imperative,
              question: 'Das Museum ist ___ der Post und der Bank.',
              options: ['zwischen', 'neben', 'gegenüber'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.appointments,
              question:
                  'Passt dir Freitag? – Nein, Freitag ___ mir leider nicht.',
              options: ['passen', 'passt', 'passe'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g19',
              lessonId: A1Lesson.numbers,
              question: '50 von 100 sind …',
              options: ['5 Prozent', '100 Prozent', '50 Prozent'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: 'Macht bitte zu Hause Übung 3. Das ist die …',
              options: ['Tafel', 'Hausaufgabe', 'Pause'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Ich sehe die Straße nicht. Draußen ist dichter …',
              options: ['Himmel', 'Gewitter', 'Nebel'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Ich trinke meinen Tee immer ohne …',
              options: ['Zucker', 'Hähnchen', 'Reis'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Als ___ möchte ich ein Eis mit Früchten.',
              options: ['Vorspeise', 'Nachtisch', 'Hauptspeise'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question:
                  'Kann ich mit ___ bezahlen? – Ja, wir nehmen alle Karten.',
              options: ['Kunde', 'Kasse', 'Kreditkarte'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question:
                  'Die Wohnung ist …: Betten, Tisch und Schrank sind schon '
                  'da.',
              options: ['möbliert', 'ruhig', 'hell'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question: 'Sie arbeitet nachts im Krankenhaus. Sie ist …',
              options: ['Kellnerin', 'Krankenpflegerin', 'Verkäuferin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Ich höre nicht gut. Mein linkes ___ tut weh.',
              options: ['Auge', 'Knie', 'Ohr'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.doctor,
              question: 'Der Arzt gibt mir ein ___ für die Apotheke.',
              options: ['Rezept', 'Medikament', 'Pflaster'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.communication,
              question: 'Mein Handy ist leer, und ich habe mein ___ vergessen.',
              options: ['Passwort', 'Ladegerät', 'Internet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.hobbies,
              question:
                  'Gehst du oft ins ___? – Nein, nur manchmal. Die Karten '
                  'sind teuer.',
              options: ['Theater', 'Park', 'Wald'],
              answer: 0,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 13, seconds: 20),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht an alle Kollegen',
              body:
                  'Hallo zusammen,\nam Sonntag wird unsere Kollegin Petra '
                  'fünfzig. Wir planen eine Überraschung im Büro: Kuchen, '
                  'Kerzen und viele Luftballons. Bitte sagt Petra nichts! '
                  'Wir treffen uns am Montag um 8 Uhr, eine halbe Stunde '
                  'vor Petra. Jeder gibt bitte fünf Euro für das Geschenk. '
                  'Wir kaufen ihr eine Kamera, denn sie fotografiert so '
                  'gern. Wer möchte, kann am Abend mit uns '
                  'ausgehen.\nGrüße\nMarkus',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.celebrations,
              statement: 'Petra weiß von der Überraschung.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.celebrations,
              statement: 'Im Büro gibt es Luftballons.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.numbers,
              statement: 'Petra wird fünfzig Jahre alt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.time,
              statement: 'Petra kommt am Montag um 8:30 Uhr ins Büro.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.hobbies,
              statement: 'Petra fotografiert nicht gern.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Städtereise nach Wien – jetzt online buchen!',
              body:
                  '3 Übernachtungen im Doppelzimmer mit Frühstück: 299 € '
                  'pro Person\nZugverbindung: ab München, Abfahrt 7:28 Uhr '
                  'von Gleis 11\nInklusive: Stadtführung am ersten Tag – '
                  'Sie besichtigen den Dom und zwei Museen.\nNicht '
                  'inklusive: Eintritt ins Theater (ab 35 €)\nKinder bis 12 '
                  'Jahre zahlen die Hälfte.\nJedes Jahr besuchen über eine '
                  'Million Touristen die Stadt. Jeder Tourist bekommt einen '
                  'Stadtplan.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.travel,
              question: 'Wo können Sie die Reise buchen?',
              options: ['im Reisebüro', 'online', 'am Bahnhof'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.travel,
              question: 'Was ist nicht im Preis?',
              options: ['das Frühstück', 'die Stadtführung', 'das Theater'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.transport,
              question: 'Von welchem Gleis fährt der Zug in München ab?',
              options: ['Gleis 11', 'Gleis 7', 'Gleis 28'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.accusative,
              question: 'Was besichtigen Sie am ersten Tag?',
              options: [
                'das Theater',
                'den Dom und zwei Museen',
                'den Bahnhof',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.shopping,
              question: 'Was zahlt ein Kind mit acht Jahren?',
              options: ['299 €', '149,50 €', '35 €'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'E-Mail',
              body:
                  'Sehr geehrte Frau Lorenz,\nich habe Ihre Anzeige gelesen '
                  'und möchte mich für die Stelle als Verkäuferin bewerben. '
                  'Ich habe zwei Jahre in einer Bäckerei gearbeitet. Vor '
                  'zwei Tagen war mein letzter Arbeitstag dort, denn die '
                  'Bäckerei hat zugemacht. Ich spreche Arabisch, '
                  'Französisch und ein bisschen Deutsch. Ich kann ab sofort '
                  'anfangen. Meine Bewerbung und mein Zeugnis schicke ich '
                  'Ihnen mit dieser E-Mail.\nMit freundlichen Grüßen\nNour '
                  'Khalil',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Nour möchte die Stelle als Verkäuferin.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.work,
              statement: 'Nour hat schon in einer Bäckerei gearbeitet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.perfectIrregular,
              statement: 'Nour hat die Anzeige gelesen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.separableVerbs,
              statement: 'Die Bäckerei ist noch offen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Nours letzter Arbeitstag war vor zwei Wochen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Informationen für neue Mieter',
              body:
                  'Im Keller hat jede Wohnung einen eigenen Raum. Den '
                  'Schlüssel bekommen Sie beim Hausmeister.\nDie '
                  'Waschmaschine steht auch im Keller. Bitte machen Sie sie '
                  'nach dem Waschen sauber.\nDas Geschirr aus der '
                  'Gemeinschaftsküche bitte immer sofort spülen.\nGrillen '
                  'auf dem Balkon ist verboten. Bitte lassen Sie keine '
                  'Sachen im Flur stehen.\nGießen Sie die Pflanzen im Hof, '
                  'sonst sterben sie im Sommer.\nDer Hausmeister ist am '
                  'Vormittag von 9 bis 12 Uhr da.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.housing,
              question: 'Wo hat jede Wohnung einen eigenen Raum?',
              options: ['im Hof', 'im Keller', 'auf dem Dach'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.perfectRegular,
              question: 'Was sollen Sie mit dem Geschirr machen?',
              options: [
                'es in den Keller bringen',
                'es zum Hausmeister bringen',
                'es sofort spülen',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.perfectRegular,
              question: 'Was sollen Sie nach dem Waschen machen?',
              options: [
                'die Waschmaschine sauber machen',
                'den Keller abschließen',
                'den Hausmeister anrufen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Was darf man auf dem Balkon nicht machen?',
              options: ['sitzen', 'grillen', 'Blumen gießen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.appointments,
              question: 'Wann ist der Hausmeister da?',
              options: ['am Vormittag', 'am Nachmittag', 'am Abend'],
              answer: 0,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع إلى الحوار القصير، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Möchten Sie noch einen Nachtisch?'),
                ListeningLine(
                  'Ja, ein Eis, bitte. Und noch einen Löffel für mein Kind.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.restaurant,
                question: 'Was braucht die Frau noch?',
                options: ['einen Löffel', 'eine Gabel', 'ein Glas'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was gibt es heute zum Mittagessen?'),
                ListeningLine('Hähnchen mit Reis und Salat.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.food,
                question: 'Was gibt es zum Mittagessen?',
                options: [
                  'Fisch mit Reis',
                  'Hähnchen mit Reis',
                  'Hähnchen mit Kartoffeln',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich verschreibe Ihnen ein Medikament gegen den Husten. '
                  'Nehmen Sie es zwei Wochen lang.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.doctor,
                question: 'Wie lange soll der Mann das Medikament nehmen?',
                options: ['zwei Tage', 'einen Monat', 'zwei Wochen'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gibt es eine direkte Verbindung nach Bremen?'),
                ListeningLine(
                  'Nein, Sie müssen einmal in Hannover umsteigen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.transport,
                question: 'Wo muss man umsteigen?',
                options: ['in Hannover', 'in Bremen', 'in Hamburg'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist der Kurs auch online?'),
                ListeningLine(
                  'Ja, Sie können zu Hause am Computer lernen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.communication,
                question: 'Wie kann man den Kurs machen?',
                options: ['nur in der Schule', 'auch online', 'nur am Telefon'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist das Museum?'),
                ListeningLine(
                  'Gehen Sie über die Brücke. Das Museum ist zwischen dem '
                  'Park und dem Hotel.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.imperative,
                question: 'Wo ist das Museum?',
                options: [
                  'neben dem Park',
                  'hinter dem Hotel',
                  'zwischen dem Park und dem Hotel',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute Morgen gibt es noch Nebel, aber am Nachmittag '
                  'scheint die Sonne.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.weather,
                question: 'Wie ist das Wetter am Nachmittag?',
                options: ['sonnig', 'neblig', 'regnerisch'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kannst du das schnell übersetzen?'),
                ListeningLine('Ja, in zehn Minuten ist es fertig.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.modalVerbs1,
                question: 'Wann ist die Übersetzung fertig?',
                options: ['in zwei Stunden', 'in zehn Minuten', 'morgen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist euer Flugzeug pünktlich gestartet?'),
                ListeningLine('Ja, genau um sieben Uhr.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.perfectSein,
                question: 'Wann ist das Flugzeug gestartet?',
                options: ['um neun Uhr', 'um acht Uhr', 'um sieben Uhr'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Habt ihr die Hausaufgabe gemacht?'),
                ListeningLine(
                  'Ja, aber ich habe eine Frage zu Übung vier.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.questions,
                question: 'Wozu hat die Person eine Frage?',
                options: ['zu Übung vier', 'zu Übung zwei', 'zu Übung acht'],
                answer: 0,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر: هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Wochenende besuchen wir unsere Großeltern auf dem '
                  'Land.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Familie besucht am Wochenende Freunde.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Morgen fahre ich wieder nach Hause. Ich war zwei Wochen '
                  'hier.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person war zwei Wochen hier.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe drei Jeans, aber nur eine passt mir.'),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.plural,
                statement: 'Alle Jeans passen der Person.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Buch ist sehr interessant. Ich glaube, ich lese es '
                  'schon zum zweiten Mal.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.nominative,
                statement: 'Die Person findet das Buch langweilig.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir gehen zu zweit ins Kino, mein Bruder und ich. Er '
                  'möchte mich einladen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.accusativePronouns,
                statement: 'Der Bruder bezahlt das Kino.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Pizza oder Pasta?'),
                ListeningLine(
                  'Das ist mir egal. Ich esse beides gern.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.negation,
                statement: 'Die Person mag nur Pizza.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Wohnort ist jetzt Kleinfeld, aber ich bin in Kairo '
                  'geboren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.possessives,
                statement: 'Die Person wohnt in Kairo.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Sommer muss ich meine Haut vor der Sonne schützen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.body,
                statement: 'Die Person schützt im Sommer ihre Haut.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vor zwei Tagen hat meine Tochter zum ersten Mal eine Kuh '
                  'gesehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Tochter hat vor zwei Tagen eine Kuh gesehen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich musste zum Bus rennen, aber er ist schon abgefahren.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectSein,
                statement: 'Die Person hat den Bus noch bekommen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
