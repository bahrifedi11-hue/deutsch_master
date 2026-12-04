import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 2 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam2 = LevelExam(
  id: 'a1-level-exam-2',
  levelCode: 'A1',
  number: 2,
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
              question: 'Wir ___, du kommst bald wieder zu Besuch.',
              options: ['hofft', 'hoffst', 'hoffen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: 'Was ___ es heute Abend im Kino?',
              options: ['gibt', 'gebt', 'geben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Im Herbst ___ die Blätter von den Bäumen.',
              options: ['fällt', 'fallen', 'fallt'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Vielleicht ___ wir am Sonntag ins Museum.',
              options: ['wir gehen', 'geht', 'gehen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Koffer steht schon im Auto.',
              options: ['Der', 'Die', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: 'Wo ist ___ Decke? Mir ist so kalt.',
              options: ['der', 'die', 'das'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Ich suche meine ___. Ich finde nur eine Socke!',
              options: ['Socke', 'Sockes', 'Socken'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: 'Die Tasche ist nicht schwer, sie ist ___.',
              options: ['leicht', 'billig', 'teuer'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.nominative,
              question: '___ Schrank im Flur ist neu und toll.',
              options: ['Den', 'Der', 'Dem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusative,
              question: '___ suchst du? – Ich suche meine Kollegin.',
              options: ['Wer', 'Wen', 'Wem'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.accusative,
              question: 'Für den Brief brauche ich noch ___ Briefmarke.',
              options: ['einen', 'ein', 'eine'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.accusativePronouns,
              question:
                  'Besuchst du ___ morgen? Wir sind den ganzen Tag zu '
                  'Hause.',
              options: ['uns', 'wir', 'unser'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Lena ist neu im Büro. Möchtest du ___ kennenlernen?',
              options: ['ihr', 'sie', 'ihre'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.negation,
              question:
                  'Ich verstehe ___. Kannst du das bitte noch einmal sagen?',
              options: ['kein', 'keine', 'nichts'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.possessives,
              question: 'Kinder, wo ist ___ Lehrer?',
              options: ['euer', 'eure', 'euren'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.separableVerbs,
              question: 'Am Sonntag möchte ich nicht so früh ___.',
              options: ['wache auf', 'aufwachen', 'aufwache'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Mein Sohn ___ Klavier lernen.',
              options: ['wollt', 'willst', 'will'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.modalVerbs2,
              question:
                  'Hier ___ man nicht parken. Siehst du das Schild nicht?',
              options: ['darf', 'dürfen', 'darfst'],
              answer: 0,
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
              question:
                  'Bitte rechnen: zwanzig plus zwanzig. Das Ergebnis ist …',
              options: ['zweiundzwanzig', 'vierzig', 'vierzehn'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: '„Ich kome aus Ägypten.“ Hier ist ein …',
              options: ['Fehler', 'Kugelschreiber', 'Heft'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.time,
              question: 'Um 15 Uhr ist …',
              options: ['Vormittag', 'Nachmittag', 'Mitternacht'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.weather,
              question: 'Es ist sehr kalt: nur zwei ___.',
              options: ['Regen', 'Klima', 'Grad'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.food,
              question:
                  'Mein Lieblingsessen? ___ esse ich Couscous mit Gemüse.',
              options: ['Am liebsten', 'Lieber', 'Gern am'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.body,
              question: 'Ich bin erkältet. Meine ___ ist ganz rot.',
              options: ['Hals', 'Nase', 'Fuß'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.doctor,
              question: 'Mein Kopf tut weh. Ich habe …',
              options: ['Bauchschmerzen', 'Husten', 'Kopfschmerzen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.perfectRegular,
              question: 'Hast du dein Hemd schon ___?',
              options: ['gebügelt', 'gebügeln', 'bügeln'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.perfectIrregular,
              question: 'Vom Turm hatten wir eine tolle ___ auf die Stadt.',
              options: ['Erlebnis', 'Aussicht', 'Wald'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.perfectSein,
              question: 'Wegen des Regens sind wir zu Hause ___.',
              options: ['gebleibt', 'bleiben', 'geblieben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.pastSeinHaben,
              question:
                  'Als Kind ___ ich einen großen Traum: Ich wollte Pilotin '
                  'werden.',
              options: ['hatte', 'war', 'habe'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.celebrations,
              question: 'Am 31. Dezember feiern wir …',
              options: ['Ostern', 'das Zuckerfest', 'Silvester'],
              answer: 2,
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
              heading: 'Anmeldung – Sprachschule Lindenweg',
              body:
                  'Name: Sami Haddad\nAdresse: Gartenstraße 12, 50667 '
                  'Köln\nKurs: Deutsch A1 am Abend\nUnterricht: dienstags '
                  'und donnerstags von 18 bis 20 Uhr\nKursbeginn: Dienstag, '
                  '4. März\nKursgebühr: 240 € für zehn Wochen\nIm Kurs üben '
                  'Sie viel Sprechen.\nDas Formular können Sie auch im Büro '
                  'abgeben.\nBitte bringen Sie dieses Formular und Ihren '
                  'Pass zur ersten Stunde mit.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.presentRegular,
              statement: 'Sami sucht einen Kurs am Morgen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.time,
              statement: 'Der Unterricht dauert jedes Mal zwei Stunden.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.separableVerbs,
              statement: 'Der Kurs fängt an einem Dienstag an.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.negation,
              statement: 'Sami muss keine Papiere mitbringen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.possessives,
              statement: 'Sami bringt seinen Pass und das Formular mit.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Café Sonnenblick',
              body:
                  'Frühstück bis 14 Uhr\nKleines Frühstück: Brötchen, '
                  'Butter, Marmelade, Kaffee oder Tee – 6,50 €\nGroßes '
                  'Frühstück: zwei Brötchen, Ei, Käse, Obst, Saft und '
                  'Kaffee – 11,90 €\nKuchen der Woche: Apfelkuchen, schön '
                  'süß – 3,20 € das Stück\nAlle Getränke gibt es auch zum '
                  'Mitnehmen.\nWir suchen eine Kellnerin oder einen Kellner '
                  'für das Wochenende.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.restaurant,
              question:
                  'Sie möchten ein Ei und einen Saft zum Frühstück. Was '
                  'bestellen Sie?',
              options: [
                'das kleine Frühstück',
                'den Kuchen der Woche',
                'das große Frühstück',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.restaurant,
              question: 'Wann gibt es im Café Frühstück?',
              options: ['bis 14 Uhr', 'ab 14 Uhr', 'nur am Wochenende'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.food,
              question: 'Was gibt es im kleinen Frühstück?',
              options: [
                'Ei und Käse',
                'Brötchen mit Marmelade',
                'Obst und Saft',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.work,
              question: 'Was sucht das Café?',
              options: [
                'eine Köchin',
                'einen Verkäufer',
                'eine Kellnerin oder einen Kellner',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.numbers,
              question:
                  'Sie kaufen zwei Stück Apfelkuchen. Wie viel kostet das?',
              options: ['6,40 €', '3,20 €', '6,50 €'],
              answer: 0,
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
                  'Lieber Jonas,\nam Samstag will ich endlich umziehen! '
                  'Meine neue Wohnung hat zwei Zimmer, ein großes Bad und '
                  'einen Balkon. Die Miete ist nicht billig, aber die '
                  'Wohnung ist toll. Kannst du mir helfen? Deine Freundin '
                  'kann gern mitkommen. Wir wollen um neun Uhr anfangen. '
                  'Bring bitte keinen Kuchen mit, meine Schwester backt '
                  'einen. Am Abend machen wir dann eine kleine '
                  'Feier.\nViele Grüße\nTom',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.housing,
              statement: 'Toms neue Wohnung hat einen Balkon.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.housing,
              statement: 'Die Miete für die neue Wohnung ist sehr billig.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.modalVerbs1,
              statement: 'Tom und seine Helfer wollen am Nachmittag anfangen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.imperative,
              statement: 'Jonas soll einen Kuchen mitbringen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.celebrations,
              statement: 'Am Abend gibt es eine Feier.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'S3 – Abfahrten ab Hauptbahnhof',
              body:
                  'Richtung Flughafen: 6:10 · 6:40 · 7:10 Uhr, dann alle 30 '
                  'Minuten\nRichtung Altstadt: 6:25 · 6:55 · 7:25 Uhr\nAm '
                  'Wochenende fährt die S-Bahn wegen Bauarbeiten nur bis '
                  'Messe. Bitte nehmen Sie dort den Bus.\nFahrkarte '
                  'einfach: 3,20 € · hin und zurück: 6,00 €\nFahrräder '
                  'dürfen Sie von 9 bis 16 Uhr mitnehmen.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.transport,
              question:
                  'Sie sind um 6:30 Uhr am Hauptbahnhof. Wann fährt die '
                  'nächste S-Bahn zum Flughafen?',
              options: ['um 6:40 Uhr', 'um 6:55 Uhr', 'um 7:10 Uhr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.transport,
              question: 'Was kostet eine Fahrkarte hin und zurück?',
              options: ['3,20 €', '6,00 €', '6,40 €'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Wann dürfen Sie ein Fahrrad mitnehmen?',
              options: [
                'den ganzen Tag',
                'nur am Wochenende',
                'von 9 bis 16 Uhr',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.questions,
              question:
                  'Welche Frage passt? „___ fährt die S3 nach Altstadt?“ – '
                  '„Um 6:25 Uhr.“',
              options: ['Wann', 'Wohin', 'Woher'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.wordOrder,
              question: 'Welcher Satz ist richtig?',
              options: [
                'Am Wochenende die S-Bahn fährt nur bis Messe.',
                'Am Wochenende nur bis Messe die S-Bahn fährt.',
                'Am Wochenende fährt die S-Bahn nur bis Messe.',
              ],
              answer: 2,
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
                ListeningLine('Praxis Dr. Lenz, guten Tag.'),
                ListeningLine(
                  'Guten Tag, ich muss meinen Termin am Mittwoch leider '
                  'verschieben. Geht es am Freitag?',
                  voice: 1,
                ),
                ListeningLine('Ja, am Freitag um elf Uhr.'),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.appointments,
                question: 'Wann ist der neue Termin?',
                options: [
                  'am Mittwoch um 11 Uhr',
                  'am Freitag um 11 Uhr',
                  'am Freitag um 10 Uhr',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Schau mal in deinen Kalender: Hast du am Donnerstag '
                  'Zeit?',
                ),
                ListeningLine(
                  'Am Donnerstag leider nicht, aber am Samstag.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.appointments,
                question: 'Wann hat die zweite Person Zeit?',
                options: ['am Donnerstag', 'am Sonntag', 'am Samstag'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Morgen! Vier Brötchen und einen Liter Milch, '
                  'bitte.',
                ),
                ListeningLine(
                  'Milch haben wir in der Bäckerei leider nicht.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.shopping,
                question: 'Was kann die Frau hier nicht kaufen?',
                options: ['Milch', 'Brötchen', 'Kuchen'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie oft soll ich das Medikament nehmen?'),
                ListeningLine(
                  'Dreimal am Tag, immer nach dem Essen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.doctor,
                question: 'Wann nimmt der Mann das Medikament?',
                options: ['vor dem Essen', 'nach dem Essen', 'nur am Abend'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ist das Frühstück inklusive?'),
                ListeningLine(
                  'Ja, das Frühstück ist im Preis. Ihr Gepäck können Sie '
                  'hier an der Rezeption lassen.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.travel,
                question: 'Was kostet das Frühstück extra?',
                options: ['zehn Euro', 'fünf Euro', 'nichts'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machst du in deiner Freizeit?'),
                ListeningLine(
                  'Ich spiele Volleyball in einem Verein, zweimal pro '
                  'Woche.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.hobbies,
                question: 'Wo spielt die Frau Volleyball?',
                options: ['in einem Verein', 'in der Schule', 'im Park'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Vielen Dank für Ihren Anruf. Ich sende Ihnen die '
                  'Unterlagen heute noch per E-Mail.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.communication,
                question: 'Wie bekommt die Person die Unterlagen?',
                options: ['mit der Post', 'per E-Mail', 'im Büro'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, wo ist das Museum?'),
                ListeningLine(
                  'Gehen Sie die Straße entlang bis zur Ampel und dann über '
                  'die Brücke.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.imperative,
                question: 'Wohin geht man nach der Ampel?',
                options: [
                  'nach links',
                  'zurück zum Bahnhof',
                  'über die Brücke',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist das Wetter für das Wochenende: viel Regen und '
                  'Wind, aber es bleibt warm.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.weather,
                question: 'Wie wird das Wetter am Wochenende?',
                options: [
                  'nass und windig',
                  'sonnig und heiß',
                  'kalt mit Schnee',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie ist deine Arbeit im Supermarkt?'),
                ListeningLine(
                  'Gut. Ich arbeite jetzt Teilzeit, nur am Vormittag. Ich '
                  'bin dort Verkäuferin.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.work,
                question: 'Wann arbeitet die Frau?',
                options: ['am Abend', 'den ganzen Tag', 'am Vormittag'],
                answer: 2,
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
                ListeningLine('Kann ich die Hose anprobieren?'),
                ListeningLine(
                  'Ja, natürlich. Die Kabine ist dort hinten.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.shopping,
                statement: 'Die Kundin möchte die Hose anprobieren.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich brauche neue Socken und zwei T-Shirts und eine Bluse '
                  'in Größe M.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.plural,
                statement: 'Die Person braucht eine Hose.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern habe ich viel Sport gemacht. Heute tun mir die '
                  'Arme weh, aber ich fühle mich stark.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.body,
                statement: 'Die Person hat heute keine Schmerzen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich gehe nie ins Fitnessstudio. Ich laufe lieber im '
                  'Park.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.hobbies,
                statement: 'Die Person geht oft ins Fitnessstudio.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Sehr geehrte Damen und Herren, bitte rufen Sie mich '
                  'zurück. Meine Nummer ist null eins sieben neun, drei '
                  'vier fünf.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.communication,
                statement: 'Die Person möchte einen Anruf.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unsere Reise nach Wien war schön, aber die Fahrt mit dem '
                  'Zug war sehr lang.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.travel,
                statement: 'Die Person ist nach Wien geflogen.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Danke für deine Hilfe! Du hast den ganzen Flur mit dem '
                  'Staubsauger sauber gemacht.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Jemand hat den Flur sauber gemacht.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern waren wir im Wald. Das war ein tolles Erlebnis: '
                  'Wir haben sogar ein Reh gesehen.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.perfectIrregular,
                statement: 'Die Familie hat im Wald ein Tier gesehen.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Auf der Hauptstraße ist ein Unfall passiert. Zum Glück '
                  'ist niemand verletzt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectSein,
                statement: 'Bei dem Unfall ist eine Person verletzt.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich war drei Jahre an der Universität in Leipzig. Damals '
                  'hatte ich wenig Geld.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.pastSeinHaben,
                statement: 'Die Person hatte früher viel Geld.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
