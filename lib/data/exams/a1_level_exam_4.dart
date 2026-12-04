import '../../models/exam.dart';
import 'a1_lesson_ids.dart';

/// الامتحان الشامل 4 لمستوى A1. محتوى أصلي، والأسماء والأماكن خيالية.
const a1LevelExam4 = LevelExam(
  id: 'a1-level-exam-4',
  levelCode: 'A1',
  number: 4,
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
              question: 'Wir ___ schon zwanzig Minuten auf den Bus.',
              options: ['wartet', 'warten', 'wartest'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A1Lesson.presentIrregular,
              question: '___ du das Schild dort? – Ja, ich sehe es.',
              options: ['Sehst', 'Seht', 'Siehst'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A1Lesson.presentIrregular,
              question: 'Er ___ sein Auto in der Werkstatt reparieren.',
              options: ['lässt', 'lasst', 'lassen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A1Lesson.wordOrder,
              question: 'Jetzt habe ich keine Zeit. Später ___ ich dich an.',
              options: ['ich rufe', 'rufe', 'rufen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A1Lesson.articles,
              question: '___ Sofa im Wohnzimmer ist sehr bequem.',
              options: ['Der', 'Die', 'Das'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A1Lesson.articles,
              question: '___ Herd in der Küche ist leider kaputt.',
              options: ['Der', 'Die', 'Das'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A1Lesson.plural,
              question: 'Im Winter tragen die Kinder warme ___.',
              options: ['Mütze', 'Mützen', 'Mützes'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g8',
              lessonId: A1Lesson.nominative,
              question: 'Wer ist das? – Das ist ___ neue Kollege.',
              options: ['den', 'dem', 'der'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A1Lesson.accusative,
              question: 'Ich möchte ___ Pizza bestellen.',
              options: ['eine', 'einen', 'ein'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A1Lesson.accusative,
              question: 'Hast du ___ Umschlag für den Brief?',
              options: ['ein', 'eine', 'einen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A1Lesson.accusativePronouns,
              question: 'Du bist so weit weg! Ich vermisse ___.',
              options: ['dich', 'du', 'dir'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A1Lesson.negation,
              question: 'Ist hier ___? Ich höre etwas.',
              options: ['niemand', 'jemand', 'nichts'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g13',
              lessonId: A1Lesson.possessives,
              question: 'Bitte schreiben Sie hier ___ Nachnamen.',
              options: ['Ihr', 'Ihre', 'Ihren'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g14',
              lessonId: A1Lesson.separableVerbs,
              question: 'Der Unterricht ___ um neun Uhr an.',
              options: ['fängt', 'fangt', 'anfängt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g15',
              lessonId: A1Lesson.modalVerbs1,
              question: 'Mein Bruder ___ sehr gut schwimmen.',
              options: ['kannst', 'kann', 'können'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g16',
              lessonId: A1Lesson.modalVerbs2,
              question: 'Hier ___ man nicht rauchen.',
              options: ['dürft', 'darfst', 'darf'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g17',
              lessonId: A1Lesson.time,
              question: 'Ich arbeite ___ Montag bis Freitag.',
              options: ['von', 'um', 'im'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g18',
              lessonId: A1Lesson.transport,
              question: 'Ich fahre ___ dem Taxi zum Bahnhof.',
              options: ['mein', 'mit', 'im'],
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
              question: 'Sechs mal zehn ist …',
              options: ['sechzehn', 'sechsundzwanzig', 'sechzig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g20',
              lessonId: A1Lesson.questions,
              question: '„Haus“ ist ein deutsches …',
              options: ['Papier', 'Wort', 'Heft'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g21',
              lessonId: A1Lesson.weather,
              question: 'Im Januar ___ es oft, und alles ist weiß.',
              options: ['regnet', 'scheint', 'schneit'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g22',
              lessonId: A1Lesson.food,
              question: 'Am Abend essen wir alle zusammen. Das ist das …',
              options: ['Abendessen', 'Frühstück', 'Mittagessen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g23',
              lessonId: A1Lesson.restaurant,
              question: 'Wir möchten bezahlen. Die ___, bitte!',
              options: ['Speisekarte', 'Rechnung', 'Getränk'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g24',
              lessonId: A1Lesson.shopping,
              question: 'Für die Kinder kaufe ich eine ___ Kekse.',
              options: ['Flasche', 'Liter', 'Packung'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g25',
              lessonId: A1Lesson.housing,
              question: 'Am Abend sitzen wir auf dem Sofa im …',
              options: ['Wohnzimmer', 'Schlafzimmer', 'Bad'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g26',
              lessonId: A1Lesson.work,
              question: 'In der Küche vom Restaurant arbeitet eine …',
              options: ['Verkäuferin', 'Köchin', 'Lehrerin'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g27',
              lessonId: A1Lesson.body,
              question: 'Ich wasche mir morgens mit kaltem Wasser das …',
              options: ['Rücken', 'Bauch', 'Gesicht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g28',
              lessonId: A1Lesson.celebrations,
              question: 'Zum Geburtstag bekommt Lina ein schönes …',
              options: ['Geschenk', 'Fest', 'Lied'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g29',
              lessonId: A1Lesson.perfectRegular,
              question: 'Der Herd war kaputt. Papa hat ihn gestern ___.',
              options: ['gerepariert', 'repariert', 'reparieren'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g30',
              lessonId: A1Lesson.perfectSein,
              question: 'Ein Haus brennt! Ruf schnell die ___ an!',
              options: ['Feuerwehr', 'Bibliothek', 'Post'],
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
              heading: 'Anmeldung – Schwimmbad Wellenreiter',
              body:
                  'Nachname: Ortiz · Vorname: Lucía\nKurs: Schwimmen für '
                  'Erwachsene (Anfänger)\nTermine: jeden Mittwoch, 19:30 '
                  'bis 20:15 Uhr, ab 8. Oktober\nPreis: 85 € für zehn '
                  'Termine\nBitte bringen Sie eine Badekappe '
                  'mit.\nUnterschreiben Sie bitte hier: L. Ortiz',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A1Lesson.possessives,
              statement: 'Lucías Nachname ist Ortiz.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A1Lesson.modalVerbs1,
              statement: 'Lucía kann schon sehr gut schwimmen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A1Lesson.time,
              statement: 'Ein Termin dauert fünfundvierzig Minuten.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A1Lesson.hobbies,
              statement: 'Der Kurs ist jeden Mittwochabend.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r5',
              lessonId: A1Lesson.numbers,
              statement: 'Ein Termin kostet zehn Euro.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Pizzeria Bella Vista – Rechnung',
              body:
                  'Tisch 7 · 2 Personen\n1 Pizza Margherita: 8,50 €\n1 '
                  'Nudeln mit Tomatensoße: 9,00 €\n2 Orangensaft: 6,00 €\n1 '
                  'Mineralwasser: 2,50 €\nSumme: 26,00 €\nVielen Dank für '
                  'Ihren Besuch! Montag Ruhetag.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r6',
              lessonId: A1Lesson.restaurant,
              question: 'Was haben die Gäste getrunken?',
              options: [
                'zwei Wasser und einen Saft',
                'zwei Säfte und ein Wasser',
                'nur Saft',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A1Lesson.food,
              question: 'Was hat ein Gast gegessen?',
              options: ['Fisch', 'Salat', 'Nudeln'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r8',
              lessonId: A1Lesson.accusativePronouns,
              question: '„Die Rechnung? Ich bezahle ___.“ Welches Wort passt?',
              options: ['sie', 'ihr', 'ihn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r9',
              lessonId: A1Lesson.questions,
              question:
                  'Welche Frage passt? „___ kostet ein Orangensaft?“ – „3 '
                  'Euro.“',
              options: ['Wie viele', 'Wie viel', 'Wo'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r10',
              lessonId: A1Lesson.negation,
              question: 'An welchem Tag ist die Pizzeria nicht geöffnet?',
              options: ['am Sonntag', 'am Montag', 'am Samstag'],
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
                  'Liebe Oma,\nam Sonntag haben wir einen Ausflug gemacht. '
                  'Wir sind mit dem Zug in die Berge gefahren und dann zwei '
                  'Stunden gewandert. Die Kinder hatten viel Spaß. Wir '
                  'haben Kühe auf dem Feld gesehen und am See ein Picknick '
                  'gemacht. Leider war es am Nachmittag sehr kalt, und '
                  'Jonas hatte seine Mütze nicht dabei. Jetzt hat er ein '
                  'bisschen Fieber.\nViele Grüße\nDeine Sara',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r11',
              lessonId: A1Lesson.perfectIrregular,
              statement: 'Die Familie hat Tiere gesehen.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r12',
              lessonId: A1Lesson.perfectIrregular,
              statement: 'Die Familie hat im Restaurant gegessen.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r13',
              lessonId: A1Lesson.pastSeinHaben,
              statement: 'Die Kinder hatten keinen Spaß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r14',
              lessonId: A1Lesson.weather,
              statement: 'Am Nachmittag war das Wetter warm.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r15',
              lessonId: A1Lesson.plural,
              statement: 'Jonas hatte am Nachmittag keine Mütze.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 4',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Praxis Dr. Yilmaz – Allgemeinmedizin',
              body:
                  'Sprechstunde: Montag bis Freitag 8 bis 12 Uhr, Montag '
                  'und Donnerstag auch 15 bis 18 Uhr\nBitte bringen Sie '
                  'immer Ihre Karte von der Krankenversicherung '
                  'mit.\nTermine vereinbaren Sie am Telefon oder auf '
                  'unserer Webseite.\nIst das Telefon besetzt? Schreiben '
                  'Sie uns eine E-Mail.\nIm Herbst: Grippeimpfung ohne '
                  'Termin, jeden Mittwoch von 10 bis 12 Uhr.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r16',
              lessonId: A1Lesson.doctor,
              question: 'Was müssen Sie immer mitbringen?',
              options: [
                'ein Foto',
                'die Karte von der Krankenversicherung',
                'den Pass',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r17',
              lessonId: A1Lesson.appointments,
              question: 'Wann hat die Praxis am Donnerstag Sprechstunde?',
              options: [
                'nur von 8 bis 12 Uhr',
                'nur von 15 bis 18 Uhr',
                'von 8 bis 12 und von 15 bis 18 Uhr',
              ],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r18',
              lessonId: A1Lesson.appointments,
              question: 'Wann bekommen Sie eine Grippeimpfung ohne Termin?',
              options: [
                'mittwochs von 10 bis 12 Uhr',
                'montags von 15 bis 18 Uhr',
                'jeden Tag am Vormittag',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r19',
              lessonId: A1Lesson.communication,
              question: 'Das Telefon ist besetzt. Was können Sie machen?',
              options: [
                'ein Fax schicken',
                'eine E-Mail schreiben',
                'später vorbeikommen',
              ],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r20',
              lessonId: A1Lesson.modalVerbs2,
              question:
                  '„In der Praxis ___ man die Karte immer mitbringen.“ '
                  'Welches Wort passt?',
              options: ['muss', 'darf', 'möchte'],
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
                ListeningLine('Entschuldigung, wie komme ich zum Museum?'),
                ListeningLine(
                  'Gehen Sie hier rechts und dann an der Ecke links. Oder '
                  'schauen Sie auf den Stadtplan.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A1Lesson.imperative,
                question: 'Wo geht die Frau links?',
                options: ['an der Ecke', 'an der Ampel', 'an der Brücke'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Kinder, macht bitte das Fenster zu! Es ist so kalt.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A1Lesson.imperative,
                question: 'Was sollen die Kinder machen?',
                options: [
                  'das Fenster aufmachen',
                  'das Fenster zumachen',
                  'die Heizung ausmachen',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir übernachten nicht im Hotel, sondern in einer kleinen '
                  'Pension in den Bergen.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A1Lesson.travel,
                question: 'Wo übernachtet die Familie?',
                options: [
                  'in einem Hotel',
                  'in einer Jugendherberge',
                  'in einer Pension',
                ],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist das Taxi?'),
                ListeningLine(
                  'Es wartet vor dem Bahnhof. Du musst schnell einsteigen!',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A1Lesson.transport,
                question: 'Wo wartet das Taxi?',
                options: [
                  'vor dem Bahnhof',
                  'vor dem Hotel',
                  'an der Haltestelle',
                ],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Entschuldigung, wo ist hier ein Geschäft für Schuhe?',
                ),
                ListeningLine('In der Lindenstraße, neben der Post.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h5',
                lessonId: A1Lesson.shopping,
                question: 'Wo ist das Schuhgeschäft?',
                options: [
                  'neben der Bank',
                  'in der Lindenstraße',
                  'am Marktplatz',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Du fotografierst so gern! Was ist dein Lieblingsmotiv?',
                ),
                ListeningLine('Tiere, besonders Vögel.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                lessonId: A1Lesson.hobbies,
                question: 'Was fotografiert die Frau am liebsten?',
                options: ['Blumen', 'Berge', 'Vögel'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schenkst du Ahmad zum Zuckerfest?'),
                ListeningLine(
                  'Ein Buch, und für seine Kinder Süßigkeiten.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                lessonId: A1Lesson.celebrations,
                question: 'Was bekommen die Kinder?',
                options: ['Süßigkeiten', 'ein Buch', 'Spielzeug'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin morgen nicht im Büro. Ich arbeite von zu Hause.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                lessonId: A1Lesson.work,
                question: 'Wo arbeitet die Person morgen?',
                options: ['im Büro', 'zu Hause', 'im Café'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Hast du Fieber?'),
                ListeningLine(
                  'Ja, achtunddreißig fünf. Ich bleibe bis übermorgen im '
                  'Bett.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                lessonId: A1Lesson.doctor,
                question: 'Wie hoch ist das Fieber?',
                options: ['39,5 Grad', '37,5 Grad', '38,5 Grad'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'In meiner Kindheit hatte ich einen Hund. Er hieß Bello.',
                ),
                ListeningLine('Und wie alt warst du da?', voice: 1),
                ListeningLine('Sieben. Ich war in der Grundschule.'),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                lessonId: A1Lesson.pastSeinHaben,
                question: 'Was hatte die Person als Kind?',
                options: ['einen Hund', 'eine Katze', 'ein Pferd'],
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
                ListeningLine('Hast du das neue Passwort für das WLAN?'),
                ListeningLine(
                  'Ja, es steht auf dem Zettel am Kühlschrank.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h11',
                lessonId: A1Lesson.communication,
                statement: 'Das Passwort steht auf einem Zettel.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Im Sommer fahren wir in die Berge. Wir wandern sehr '
                  'gern.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h12',
                lessonId: A1Lesson.travel,
                statement: 'Die Familie fährt im Sommer ans Meer.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Unsere Nachbarn bauen ein neues Haus. Es ist bald '
                  'fertig.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h13',
                lessonId: A1Lesson.presentRegular,
                statement: 'Die Nachbarn bauen ein Haus.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Leider habe ich heute keine Zeit. Vielleicht später am '
                  'Abend.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h14',
                lessonId: A1Lesson.wordOrder,
                statement: 'Die Person hat am Abend vielleicht Zeit.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Dieses Buch ist sehr dick. Ich lese es nicht in einer '
                  'Woche.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h15',
                lessonId: A1Lesson.nominative,
                statement: 'Das Buch ist dünn.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Mein Wecker klingelt um sechs. Dann dusche ich immer '
                  'kalt. Dann bin ich wach.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h16',
                lessonId: A1Lesson.separableVerbs,
                statement: 'Die Person duscht am Abend.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Vermieterin wohnt im Erdgeschoss. Wir wohnen im '
                  'zweiten Stock.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h17',
                lessonId: A1Lesson.housing,
                statement: 'Die Vermieterin wohnt im zweiten Stock.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Nach dem Sport tut mir der Rücken weh.')],
              question: TrueFalseQuestion(
                id: 'h18',
                lessonId: A1Lesson.body,
                statement: 'Die Person hat Schmerzen im Rücken.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo ist der Eimer?'),
                ListeningLine(
                  'Im Keller. Ich habe ihn gestern dort hingestellt.',
                  voice: 1,
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h19',
                lessonId: A1Lesson.perfectRegular,
                statement: 'Der Eimer ist im Keller.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Gestern sind wir auf den Turm gestiegen. Die Aussicht '
                  'war toll.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h20',
                lessonId: A1Lesson.perfectSein,
                statement: 'Die Person ist auf einen Turm gestiegen.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
