import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 9 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam9 = LevelExam(
  id: 'a2-level-exam-9',
  levelCode: 'A2',
  number: 9,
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
              lessonId: A2Lesson.dativeArticles,
              question:
                  'Wir bringen ___ Gastgeberin einen Blumenstrauß und ein '
                  'Andenken aus Tunesien mit.',
              options: ['die', 'der', 'den'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Das Kleid aus Seide ist sehr elegant. Es steht ___ '
                  'wunderbar, Mama!',
              options: ['dir', 'dich', 'du'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question:
                  'Der Chef ist sehr freundlich. Ich kann ___ nur zustimmen.',
              options: ['ihn', 'er', 'ihm'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question: 'Auf dem Radweg fahre ich in zehn Minuten ___ Stadion.',
              options: ['zur', 'zum', 'nach'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Ich spiele lieber Tennis. Fußball ist nichts ___ mich.',
              options: ['für', 'mit', 'bei'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Die Jacke hängt am Haken über ___ Bett.',
              options: ['das', 'den', 'dem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question:
                  'Die Einrichtung ist fertig. Jetzt schrauben wir noch die '
                  'Glühbirne in ___ Lampe.',
              options: ['die', 'der', 'den'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question: 'Dieser Kurs ist für alle, die schon fortgeschritten sind. Er beginnt ___ Lektion 10.',
              options: ['seit', 'mit', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Haben Sie meine E-Mail ___? – Ja, sie ist auf meinem '
                  'Bildschirm.',
              options: ['geerhalten', 'erhalten', 'erhaltet'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Die Journalistin hat das Spiel live ___.',
              options: ['gekommentiert', 'kommentieren', 'kommentiert'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question:
                  'Er war frech, deshalb ___ er nicht mitkommen. Die Mutter '
                  'wollte es nicht erlauben.',
              options: ['durfte', 'darf', 'dürfen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'Man kann die Städte nicht vergleichen. In Kairo ist der '
                  'Verkehr viel ___ als hier.',
              options: ['stark', 'stärker', 'am stärksten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question:
                  'Das Tal ist zehn Kilometer lang. Es ist das ___ Tal in der '
                  'Region.',
              options: ['längste', 'längsten', 'langste'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Der Mann mit der Glatze spricht mit dem Mädchen mit dem '
                  '___ Zopf.',
              options: ['lange', 'langer', 'langen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Sie ist nicht ungeduldig, und sie ist selbstbewusst. Sie ist eine ___ Frau.',
              options: ['selbstbewusste', 'selbstbewusster', 'selbstbewussten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Auf dem Flohmarkt gibt es ___ Sachen, im Onlineshop nur '
                  'neue.',
              options: ['alter', 'alte', 'altes'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question: 'Nach der Arbeit will er sich ausruhen. Er legt ___ aufs Sofa.',
              options: ['ihm', 'ihn', 'sich'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question: 'Die Mieterin, ___ das Haustier gehört, wohnt oben.',
              options: ['die', 'der', 'den'],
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
              lessonId: A2Lesson.dass,
              question: 'Für eine ___ bekommt man im Supermarkt 25 Cent zurück. So kann man Geld sparen.',
              options: ['Pfandflasche', 'Mülltonne', 'Verpackung'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Am Automaten muss man die ___ eingeben.',
              options: ['IBAN', 'Vorwahl', 'PIN'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question:
                  'Das war ein ___. Ich habe „Montag“ verstanden, nicht '
                  '„Mittwoch“.',
              options: ['Missverständnis', 'Hinweis', 'Durchsage'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Jedes Jahr ___ wir Geld für das Kinderheim.',
              options: ['sparen', 'spenden', 'leihen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Acht Stunden ___ pro Nacht sind gesund.',
              options: ['Schlaf', 'Sport', 'Blut'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Wir müssen den Arm ___, vielleicht ist er gebrochen.',
              options: ['operieren', 'röntgen', 'bluten'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'Bitte lesen Sie den ___ genau und unterschreiben Sie '
                  'hier.',
              options: ['Arbeitsvertrag', 'Lebenslauf', 'Mietvertrag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Von 12 bis 13 Uhr haben wir …',
              options: ['Feierabend', 'Überstunden', 'Mittagspause'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Im ___ stehen die besten Restaurants der Stadt.',
              options: ['Reisepass', 'Reiseführer', 'Reisebüro'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Der Wasserhahn …',
              options: ['tropft', 'brennt', 'klingelt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question: 'Das Zeugnis muss man vom Amt ___ lassen.',
              options: ['beraten', 'beglaubigen', 'bestehen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Der Vater der Braut hält eine …',
              options: ['Rede', 'Zeremonie', 'Gästeliste'],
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
          instruction: 'اقرأ الإعلان. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Familienwohnung mit Garten',
              body:
                  '4 Zimmer, 95 m², nur zwei Kilometer vom Zentrum. Haustiere '
                  'sind erlaubt. Die Wohnung ist teurer als andere Wohnungen '
                  'in der Straße, aber sie ist die größte. Über dem Esstisch '
                  'hängt eine schöne alte Lampe. Die Mülltonnen stehen im Hof. '
                  'Wenn der Wasserhahn tropfen sollte, sagen Sie es bitte '
                  'sofort dem Vermieter.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'Man darf in der Wohnung ein Haustier haben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Die Wohnung ist billiger als andere in der Straße.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Es ist die größte Wohnung in der Straße.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Die Lampe hängt über dem Sofa.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Die Mülltonnen findet man im Keller.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Fahrer/in für Lieferdienst',
              body:
                  'Lieferdienst Blitz sucht Fahrerinnen und Fahrer. Ihre '
                  'Kenntnisse: Sie haben einen Führerschein und kennen die '
                  'Stadt gut. Jeder Auftrag kommt per App. Sie bekommen '
                  'einen festen Arbeitsvertrag. Der Lohn ist 14 Euro pro '
                  'Stunde. Mittagspause machen Sie, wann Sie wollen. Wir '
                  'suchen freundliche Leute, die gern lächeln. Wir beraten '
                  'Sie gern am Telefon.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was muss man haben?',
              options: ['ein Studium', 'einen Führerschein', 'ein Fahrrad'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Wie bekommt man einen Auftrag?',
              options: ['per Telefon', 'per Post', 'per App'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für Leute sucht die Firma?',
              options: ['freundliche Leute', 'stille Leute', 'strenge Leute'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wann ist die Mittagspause?',
              options: ['um 12 Uhr', 'wann man will', 'um 13 Uhr'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Wie viel verdient man pro Stunde?',
              options: ['14 Euro', '12 Euro', '40 Euro'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Bürgerbüro Talheim: Ihre Anmeldung',
              body:
                  'Sehr geehrter Herr Mensah,\nwir haben Ihre Unterlagen '
                  'erhalten. Ihr neuer Wohnsitz ist jetzt in Talheim '
                  'angemeldet. Wir möchten Sie informieren, dass Sie für Ihr '
                  'Zeugnis aus Ghana eine beglaubigte Übersetzung brauchen. '
                  'Wenn Sie die Übersetzung haben, können Sie Ihren '
                  'Sprachkurs beginnen. Damit es kein Missverständnis gibt: '
                  'Der Kurs ist für Sie kostenlos. Ob der Kurs am Vormittag '
                  'oder am Abend ist, können Sie selbst wählen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Das Amt hat die Unterlagen nicht bekommen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Herr Mensah braucht eine Übersetzung.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Der Kurs kostet Geld.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement:
                  'Mit der Übersetzung kann Herr Mensah den Kurs beginnen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Herr Mensah kann die Kurszeit selbst wählen.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Zwei Kulturen, ein Leben',
              body:
                  'Mein Großvater hat mit 20 Jahren sein Land verlassen. Es '
                  'war nicht leicht, die Heimat zu verlassen. In Deutschland '
                  'hat er eine neue Kultur kennengelernt. Er war oft '
                  'überrascht, wie anders alles war. Er hat sich in meine Oma '
                  'verliebt, eine Deutsche. Er betet jeden Tag, und sie geht '
                  'sonntags in die Kirche. Beide gehen gern auf den '
                  'Jahrmarkt. Ich bin jetzt 19 und denke viel über meine '
                  'Karriere nach. Meine Hoffnung ist, dass ich Ärztin werde.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Wann hat der Großvater sein Land verlassen?',
              options: ['mit 20 Jahren', 'mit 40 Jahren', 'als Kind'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Wie war es für ihn in Deutschland?',
              options: [
                'Alles war wie zu Hause.',
                'Vieles war anders.',
                'Es war langweilig.',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Wohin gehen die Großeltern gern zusammen?',
              options: ['in die Kirche', 'ins Kino', 'auf den Jahrmarkt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was möchte die Enkelin werden?',
              options: ['Lehrerin', 'Ärztin', 'Journalistin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wie hat der Großvater oft reagiert?',
              options: ['Er war überrascht.', 'Er war wütend.', 'Er war müde.'],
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
                ListeningLine('Hast du deinen Reisepass dabei?'),
                ListeningLine(
                  'Oh nein, er liegt noch auf dem Schreibtisch zu Hause!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wo ist der Reisepass?',
                options: ['im Koffer', 'zu Hause', 'im Auto'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Piloten streiken morgen. Sie können Ihren Flug '
                  'kostenlos stornieren.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Was kann man kostenlos machen?',
                options: [
                  'den Flug stornieren',
                  'ein Hotel buchen',
                  'mit dem Zug fahren',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unser Zimmer ist zu laut. Es liegt an der Straße.',
                ),
                ListeningLine(
                  'Ich gebe Ihnen gern ein Zimmer zum Garten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was bekommen die Gäste?',
                options: [
                  'ein Zimmer zur Straße',
                  'ein Frühstück',
                  'ein ruhigeres Zimmer',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Die Wunde ist tief. Wir müssen sie nähen.'),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Was macht der Arzt mit der Wunde?',
                options: ['Er näht sie.', 'Er röntgt sie.', 'Nichts.'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sie wollen Ihren Wohnsitz ummelden? Dann ziehen Sie bitte '
                  'eine Nummer am Eingang.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Was soll man am Eingang machen?',
                options: [
                  'ein Formular ausfüllen',
                  'eine Nummer ziehen',
                  'bezahlen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Bei der Blutspende geben Sie einen halben Liter Blut. Danach '
                  'sollten Sie viel trinken.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was soll man nach der Blutspende machen?',
                options: ['Sport machen', 'viel trinken', 'nichts essen'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Für wen ist der Blumenstrauß?'),
                ListeningLine(
                  'Für die Oma. Sie hat heute Geburtstag.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Wer hat heute Geburtstag?',
                options: ['die Mutter', 'die Tante', 'die Oma'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Findest du den Plan gut?'),
                ListeningLine(
                  'Ja, ich stimme dir zu. Lass uns so machen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Was denkt der Freund über den Plan?',
                options: [
                  'Er findet ihn gut.',
                  'Er findet ihn schlecht.',
                  'Er weiß es nicht.',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nach dem Spiel fahren Busse vom Stadion zum Hauptbahnhof.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wohin fahren die Busse?',
                options: ['zum Flughafen', 'zum Hauptbahnhof', 'zum Stadion'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Kommen alle Verwandten zur Feier?'),
                ListeningLine(
                  'Fast alle, nur mein Onkel aus Kanada kann nicht kommen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wer kommt nicht zur Feier?',
                options: ['der Onkel', 'die Tante', 'der Cousin'],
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
                  'Die Bluse ist elegant, aber sie ist ihr zu weit.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Bluse passt der Frau perfekt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Stell den Fernseher bitte zwischen die Fenster.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Der Fernseher soll zwischen die Fenster.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe den Bildschirm gestern neu gekauft. Der alte war '
                  'kaputt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Der alte Bildschirm war kaputt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Früher durften wir nicht am Fluss spielen. Es war zu '
                  'gefährlich.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Kinder durften am Fluss spielen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Junge mit dem roten Fahrrad wohnt neben uns.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Das Fahrrad des Jungen ist rot.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Rasierer ist kaputt. Ich muss einen neuen kaufen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Der Rasierer funktioniert gut.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Urlaub kann man sich verlieben. Meine Schwester hat '
                  'ihren Mann in Spanien kennengelernt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement:
                    'Die Schwester hat ihren Mann in Italien '
                    'kennengelernt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Baby lächelt immer, wenn es seinen Vater sieht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Das Baby lächelt beim Vater.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vor dem Essen beten wir zusammen, das ist bei uns Tradition.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Die Familie betet vor dem Essen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich habe die Hoffnung, dass ich bald eine bessere Stelle '
                  'finde. Für meine Karriere ist das wichtig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person ist mit ihrer Stelle sehr zufrieden.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
