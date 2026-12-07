import '../../models/exam.dart';
import 'a2_lesson_ids.dart';

/// الامتحان الشامل 8 لمستوى A2. محتوى أصلي، والأسماء والأماكن خيالية.
const a2LevelExam8 = LevelExam(
  id: 'a2-level-exam-8',
  levelCode: 'A2',
  number: 8,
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
                  'Mit der Schokolade machen wir ___ Kindern eine große '
                  'Freude.',
              options: ['die', 'den', 'der'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A2Lesson.dativePronouns,
              question:
                  'Die Jacke aus Leder ist ganz neue Mode. Passt sie ___, Herr '
                  'Kurz?',
              options: ['Ihnen', 'Sie', 'Ihr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A2Lesson.dativeVerbs,
              question: 'Gestern bin ich ___ alten Lehrer im Park begegnet.',
              options: ['mein', 'meinen', 'meinem'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A2Lesson.dativePrepositions,
              question:
                  'Die Kinder spielen nach der Schule ___ dem Spielplatz.',
              options: ['auf', 'aus', 'zu'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A2Lesson.accusativePrepositions,
              question:
                  'Das Fitnessstudio ist zu teuer. Ich trainiere lieber ___ '
                  'Geld im Park.',
              options: ['gegen', 'ohne', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A2Lesson.twoWayLocation,
              question: 'Der Brief liegt in ___ Schublade hinter dem Sofa.',
              options: ['die', 'den', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A2Lesson.twoWayDirection,
              question:
                  'Wir wollen das Kinderzimmer neu einrichten. Das alte Bett '
                  'müssen wir zuerst ___.',
              options: ['abbauen', 'abgebaut', 'abbaut'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A2Lesson.timePrepositions,
              question:
                  'Der Kurs für Anfänger beginnt ___ ersten Tag vom Semester.',
              options: ['im', 'am', 'um'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A2Lesson.perfectSeparable,
              question:
                  'Du musst die Unterlagen heute abschicken! – Ich habe sie '
                  'schon ___.',
              options: ['abschickt', 'geabschickt', 'abgeschickt'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A2Lesson.perfectMixed,
              question: 'Das neue Handy hat von Anfang an nicht ___.',
              options: ['funktioniert', 'gefunktioniert', 'funktionieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A2Lesson.pastModalVerbs,
              question: 'Mein Vater war streng. Ich ___ nie lange fernsehen.',
              options: ['darf', 'durfte', 'dürfte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A2Lesson.comparative,
              question:
                  'Die Umgebung hier ist ___ als in der Stadt, das ist kein '
                  'Nachteil.',
              options: ['grüner', 'grün', 'am grünsten'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A2Lesson.superlative,
              question: 'Vom Gipfel hat man den ___ Blick.',
              options: ['schönen', 'schöneren', 'schönsten'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A2Lesson.adjectiveDefinite,
              question:
                  'Der Mann mit dem ___ Bart und den dicken Augenbrauen ist '
                  'mein Opa.',
              options: ['weiße', 'weißen', 'weißer'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A2Lesson.adjectiveIndefinite,
              question:
                  'Für den Job braucht man eine ___ Person. Man muss geduldig '
                  'sein.',
              options: ['kreative', 'kreativer', 'kreativen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A2Lesson.adjectiveNoArticle,
              question:
                  'Wir bieten ___ Lieferung für jeden Käufer, auch am '
                  'Wochenende.',
              options: ['schneller', 'schnellem', 'schnelle'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A2Lesson.reflexiveVerbs,
              question: 'Wer sich beeilen muss, hat keine Zeit. Zieht ___ schnell an, Kinder!',
              options: ['euch', 'sich', 'uns'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A2Lesson.flatHunting,
              question: 'Der Mieter, ___ unter uns wohnt, ist sehr nett.',
              options: ['den', 'der', 'dem'],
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
              question: 'Bitte mach das Licht aus. Wir müssen ___ sparen.',
              options: ['Abfall', 'Strom', 'Plastik'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A2Lesson.wenn,
              question: 'Am Ende des Monats bekomme ich mein …',
              options: ['Gehalt', 'Bargeld', 'Kredit'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A2Lesson.indirectQuestions,
              question: 'Wie baut man den Schrank auf? Lies die …',
              options: ['Broschüre', 'Beratung', 'Anleitung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A2Lesson.reflexivePrepositions,
              question: 'Du warst unhöflich. Du solltest dich bei ihr …',
              options: ['entschuldigen', 'erinnern', 'verabreden'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A2Lesson.health,
              question: 'Der Arzt misst den …',
              options: ['Vitamin', 'Blutdruck', 'Ratschlag'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A2Lesson.hospital,
              question: 'Ist der Fuß gebrochen? Wir machen ein …',
              options: ['Rezept', 'Pflaster', 'Röntgenbild'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A2Lesson.jobSearch,
              question:
                  'In den ersten sechs Monaten ist ___. Dann kann man '
                  'schneller kündigen.',
              options: ['Probezeit', 'Voraussetzung', 'Schicht'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A2Lesson.workplace,
              question: 'Ich will es noch einmal …',
              options: ['versuchen', 'verbieten', 'verlieren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A2Lesson.travelPlanning,
              question: 'Am Gate muss man die ___ und den Pass zeigen.',
              options: ['Quittung', 'Bordkarte', 'Postkarte'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A2Lesson.houseRules,
              question: 'Das Licht im Flur geht nicht. Wir rufen einen …',
              options: ['Klempner', 'Fotografen', 'Elektriker'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A2Lesson.authorities,
              question:
                  'Für den Antrag brauchen Sie einen ___ über Ihr Einkommen.',
              options: ['Nachweis', 'Termin', 'Stempel'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A2Lesson.familyCelebrations,
              question: 'Der ___ macht bei der Hochzeit viele Bilder.',
              options: ['Trauzeuge', 'Fotograf', 'Gastgeber'],
              answer: 1,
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
              heading: 'Zimmer in Wohngemeinschaft frei',
              body:
                  'Wir sind drei Studentinnen und suchen eine neue Mitbewohnerin '
                  'für unsere Wohngemeinschaft. Dein Zimmer ist 14 m² groß, '
                  'das kleinste in der Wohnung, aber auch das billigste: '
                  '320 € warm. Hinter dem Haus ist ein schöner Hof mit '
                  'Fahrrädern. Die Küche ist größer als bei den meisten WGs. '
                  'Bitte keine Partys unter der Woche, wir müssen morgens '
                  'früh zur Uni.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A2Lesson.flatHunting,
              statement: 'In der WG wohnen schon drei Personen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A2Lesson.comparative,
              statement: 'Die Küche ist kleiner als in anderen WGs.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A2Lesson.superlative,
              statement: 'Das freie Zimmer ist das größte.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A2Lesson.twoWayLocation,
              statement: 'Der Hof liegt hinter dem Haus.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A2Lesson.houseRules,
              statement: 'Partys sind jeden Tag erlaubt.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Trainer/in für Kinder gesucht',
              body:
                  'Der Sportverein TV Birkenau sucht eine Trainerin oder '
                  'einen Trainer für Kinder von 6 bis 10 Jahren. Das Training '
                  'ist zweimal pro Woche in der Halle am Stadtpark. '
                  'Voraussetzung: Sie sind geduldig und kreativ und haben '
                  'eine Trainerlizenz. Einmal im Jahr müssen Sie Ihre '
                  'Arbeit beim Vereinsfest präsentieren. Unser Verein ist '
                  'eine große Gemeinschaft: Bei uns sind Anfänger und Profis '
                  'willkommen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A2Lesson.jobSearch,
              question: 'Was braucht man für den Job?',
              options: ['ein Auto', 'eine Trainerlizenz', 'ein Studium'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A2Lesson.workplace,
              question: 'Was muss man einmal im Jahr machen?',
              options: [
                'die Arbeit präsentieren',
                'eine Prüfung machen',
                'ein Turnier spielen',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A2Lesson.adjectiveIndefinite,
              question: 'Was für eine Person sucht der Verein?',
              options: [
                'eine strenge Person',
                'eine ernste Person',
                'eine geduldige Person',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A2Lesson.timePrepositions,
              question: 'Wie oft ist das Training?',
              options: ['einmal pro Woche', 'zweimal pro Woche', 'jeden Tag'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A2Lesson.accusativePrepositions,
              question: 'Für wen ist das Training?',
              options: ['für Kinder', 'für Senioren', 'für Profis'],
              answer: 0,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Finanzamt Lindenburg',
              body:
                  'Sehr geehrte Frau Haddad,\nSie haben uns Ihre Unterlagen '
                  'geschickt. Vielen Dank! Leider fehlt noch der Nachweis '
                  'über Ihr Gehalt im Dezember. Wenn Sie den Nachweis bis '
                  'Ende Mai schicken, bekommen Sie Geld zurück. Für eine '
                  'persönliche Beratung können Sie einen Termin machen. Ob '
                  'Sie den Termin online oder am Telefon machen, ist egal. '
                  'Bitte bringen Sie keine Bankkarte mit, wir brauchen nur '
                  'Ihre Steuernummer.\nIhr Finanzamt',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A2Lesson.perfectSeparable,
              statement: 'Frau Haddad hat Unterlagen geschickt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A2Lesson.dass,
              statement: 'Alle Unterlagen sind komplett.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A2Lesson.adjectiveNoArticle,
              statement: 'Eine persönliche Beratung ist möglich.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A2Lesson.wenn,
              statement:
                  'Frau Haddad bekommt Geld zurück, wenn sie den Nachweis '
                  'bis Ende Mai schickt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A2Lesson.indirectQuestions,
              statement: 'Den Termin kann man nur am Telefon machen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Vom Dorf in die Welt',
              body:
                  'Ich bin in einem kleinen Dorf in Kroatien aufgewachsen. Die Bevölkerung dort ist heute sehr alt. '
                  'Viele Kinder wollen nicht auf dem Land aufwachsen, aber '
                  'ich war dort glücklich. Mit 25 bin ich nach Österreich '
                  'gezogen. Im Integrationskurs habe ich meinen Mann '
                  'kennengelernt, er kommt aus Peru. Meine Familie ist '
                  'religiös, und am Anfang war mein Vater sauer. Heute ist '
                  'er zufrieden mit meinem Leben. Jedes Jahr gehen wir '
                  'zusammen auf das große Volksfest in Graz. Ich möchte '
                  'einen Traum verwirklichen: eine eigene Bäckerei. '
                  'Hoffentlich klappt es bald!\nMarija, 33',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A2Lesson.pastNarration,
              question: 'Wo ist Marija aufgewachsen?',
              options: ['in einer Großstadt', 'in Peru', 'in einem Dorf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A2Lesson.pastNarration,
              question: 'Wo hat Marija ihren Mann kennengelernt?',
              options: [
                'im Integrationskurs',
                'auf dem Volksfest',
                'in der Bäckerei',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A2Lesson.customs,
              question: 'Wohin geht die Familie jedes Jahr?',
              options: ['in die Kirche', 'auf ein Volksfest', 'nach Peru'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A2Lesson.future,
              question: 'Was ist Marijas Traum?',
              options: [
                'eine eigene Bäckerei',
                'ein Haus in Kroatien',
                'eine Reise nach Peru',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A2Lesson.weil,
              question: 'Wie findet der Vater heute Marijas Leben?',
              options: [
                'Er ist sauer.',
                'Er ist zufrieden.',
                'Er ist traurig.',
              ],
              answer: 1,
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
                ListeningLine('Wohin fahrt ihr im Sommer?'),
                ListeningLine(
                  'An die Ostsee. Wir haben ein Haus direkt am Strand.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A2Lesson.travelPlanning,
                question: 'Wohin fährt die Familie?',
                options: ['in die Berge', 'an die Nordsee', 'an die Ostsee'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wegen eines Streiks fahren heute keine Busse und Bahnen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A2Lesson.travelProblems,
                question: 'Warum fahren heute keine Busse?',
                options: [
                  'wegen Schnee',
                  'wegen eines Streiks',
                  'wegen Bauarbeiten',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Mein Handy ist im Urlaub kaputtgegangen.'),
                ListeningLine(
                  'Hast du eine Reiseversicherung? Dann bekommst du '
                  'vielleicht Geld zurück.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A2Lesson.travelProblems,
                question: 'Was hilft vielleicht?',
                options: [
                  'eine Reiseversicherung',
                  'ein neues Handy',
                  'ein Reisebüro',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Muss ich den Verband jeden Tag wechseln?'),
                ListeningLine('Nein, nur alle zwei Tage.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A2Lesson.hospital,
                question: 'Wie oft soll man den Verband wechseln?',
                options: ['jeden Tag', 'zweimal am Tag', 'alle zwei Tage'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Finanzamt ist am Mittwochnachmittag geschlossen. Bitte '
                  'kommen Sie am Donnerstag.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A2Lesson.authorities,
                question: 'Wann soll man kommen?',
                options: ['am Mittwoch', 'am Donnerstag', 'am Freitag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich mache gerade eine Diät. Ich esse abends nur Salat.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A2Lesson.health,
                question: 'Was isst die Frau abends?',
                options: ['Salat', 'Suppe', 'Brot'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wem gehört die Schokolade?'),
                ListeningLine('Dem Kollegen aus dem Büro nebenan.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A2Lesson.dativeArticles,
                question: 'Wem gehört die Schokolade?',
                options: ['der Chefin', 'einem Kollegen', 'dem Kind'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Kellner war so unhöflich. Er hat uns gar nicht '
                  'geantwortet.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A2Lesson.dativeVerbs,
                question: 'Wie war der Kellner?',
                options: ['freundlich', 'schnell', 'unhöflich'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Fußgänger gehen bitte über die Brücke. Der Weg am Fluss ist '
                  'gesperrt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A2Lesson.dativePrepositions,
                question: 'Wo sollen die Fußgänger gehen?',
                options: ['über die Brücke', 'am Fluss', 'durch den Park'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was macht ihr an eurem Hochzeitstag?'),
                ListeningLine(
                  'Wir gehen in das Restaurant, wo wir uns kennengelernt '
                  'haben.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A2Lesson.familyCelebrations,
                question: 'Wohin geht das Paar?',
                options: ['ins Kino', 'in ein Restaurant', 'ins Theater'],
                answer: 1,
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
                  'Ich gebe euch die Schlüssel, dann könnt ihr schon '
                  'reingehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A2Lesson.dativePronouns,
                statement: 'Die Freunde bekommen die Schlüssel.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Häng die Jacke bitte nicht über den Stuhl, sondern an den '
                  'Haken.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A2Lesson.twoWayDirection,
                statement: 'Die Jacke soll über den Stuhl.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Journalist hat die ganze Nacht an seinem Artikel '
                  'gearbeitet.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A2Lesson.perfectMixed,
                statement: 'Der Journalist hat die ganze Nacht geschlafen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Meine Eltern wollten mir das Motorrad verbieten, aber ich '
                  'habe es trotzdem gekauft.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A2Lesson.pastModalVerbs,
                statement: 'Die Person hat ein Motorrad gekauft.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Der Junge mit der blauen Mütze ist mein Neffe.'),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A2Lesson.adjectiveDefinite,
                statement: 'Der Neffe trägt eine rote Mütze.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Für trockene Hände benutze ich jeden Abend eine Creme.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A2Lesson.reflexiveVerbs,
                statement: 'Die Person benutzt abends eine Creme.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Er wollte sich entschuldigen, aber sie hat das Telefon '
                  'nicht abgenommen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A2Lesson.reflexivePrepositions,
                statement: 'Er konnte mit ihr sprechen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin sauer, weil mein Bruder mein Fahrrad ohne zu fragen '
                  'genommen hat.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A2Lesson.weil,
                statement: 'Der Bruder hat das Fahrrad genommen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Am Laternenfest im Dorf singen alle Kinder zusammen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A2Lesson.customs,
                statement: 'Beim Fest singen die Kinder.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich werde die Stelle hoffentlich bekommen. Ich warte noch '
                  'auf die Antwort.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A2Lesson.future,
                statement: 'Die Person hat die Antwort schon bekommen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
