import '../../models/exam.dart';

/// «امتحان تدريبي على شكل ÖSD A1 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const osdA1Exam01 = PracticeExam(
  id: 'osd-a1-01',
  format: ExamFormat.osd,
  levelCode: 'A1',
  number: 1,
  sections: [
    ReadingSection(
      timeLimit: Duration(minutes: 25),
      parts: [
        ReadingPart(
          title: 'Aufgabe 1',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Fahrschule Rotlicht: Autofahren lernen in vier Wochen, Kurse am Abend.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Hundesalon Bello: Waschen und Schneiden für kleine und große Hunde.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Verkaufe Kinderbett, 1 Jahr alt, wie neu, 70 €. Tel. 0660 412',
            ),
            ReadingText(
              heading: 'd',
              body:
                  'Tanzkurs für Anfänger, jeden Donnerstag, auch ohne Partner.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Nette Studentin passt am Wochenende auf Ihre Kinder auf.',
            ),
            ReadingText(
              heading: 'f',
              body: 'Wohnung mit Garten in Linz, 3 Zimmer, ab sofort, 890 € im Monat.',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l1',
              question: 'Sie haben ein Baby und brauchen Möbel.',
              letters: 'abcdef',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l2',
              question: 'Sie möchten am Samstag ausgehen. Ihre Tochter ist erst drei.',
              letters: 'abcdef',
              answer: 'e',
            ),
            LetterQuestion(
              id: 'l3',
              question: 'Sie möchten einen Führerschein machen.',
              letters: 'abcdef',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l4',
              question: 'Sie suchen eine neue Wohnung.',
              letters: 'abcdef',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l5',
              question:
                  'Sie möchten abends etwas Neues lernen und Leute treffen.',
              letters: 'abcdef',
              answer: 'd',
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 2',
          instruction: 'اقرأ. اختر Ja أو Nein.',
          texts: [
            ReadingText(
              heading: 'A · Im Treppenhaus',
              body: 'Liebe Nachbarn! Ich habe eine schwarze Katze gefunden. Sie ist sehr lieb und hat Hunger. Ist das Ihre Katze? Dann kommen Sie bitte zu mir, Tür 7. Ich bin ab 17 Uhr zu Hause. Greta Moser',
            ),
            ReadingText(
              heading: 'B · Nachricht',
              body: 'Servus Toni! Wir fahren am Sonntag zum See. Hast du Lust? Wir nehmen das Auto von Resi, denn der Zug fährt am Sonntag nicht oft. Bring ein Handtuch mit. Das Essen kaufen wir dort. Kathi',
            ),
            ReadingText(
              heading: 'C · E-Mail',
              body: 'Sehr geehrter Herr Aziz, Ihre Brille ist fertig. Sie kostet 129 Euro. Sie können sie von Montag bis Freitag zwischen 9 und 18 Uhr abholen. Bitte bringen Sie diesen Brief mit. Optik Klar',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l6',
              question: 'Greta Moser sucht ihre Katze.',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l7',
              question: 'Um 18 Uhr ist Greta Moser zu Hause.',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l8',
              question: 'Die Freunde fahren mit dem Zug zum See.',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l9',
              question: 'Toni soll das Essen mitbringen.',
              options: ['Ja', 'Nein'],
              answer: 1,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l10',
              question: 'Herr Aziz kann seine Brille am Mittwoch holen.',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
            ChoiceQuestion(
              id: 'l11',
              question: 'Herr Aziz muss den Brief mitbringen.',
              options: ['Ja', 'Nein'],
              answer: 0,
              fixedOrder: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Aufgabe 3',
          instruction: 'اقرأ النصوص القصيرة. أيّ وصف يناسب كل نص؟ يبقى وصف واحد بلا استعمال.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Ein Mann steht mit einem Koffer am Bahnsteig.',
            ),
            ReadingText(
              heading: 'b',
              body: 'Zwei Kinder bauen einen Schneemann.',
            ),
            ReadingText(
              heading: 'c',
              body: 'Eine Frau liegt im Bett und trinkt Tee.',
            ),
            ReadingText(
              heading: 'd',
              body: 'Eine Familie sitzt im Garten und isst Kuchen.',
            ),
            ReadingText(
              heading: 'e',
              body: 'Ein junger Mann kauft auf dem Markt Gemüse.',
            ),
            ReadingText(heading: 'f', body: 'Drei Leute sitzen im Kino.'),
          ],
          questions: [
            LetterQuestion(
              id: 'l12',
              question:
                  '„Ich kann heute nicht kommen. Ich habe Husten und Fieber.“',
              letters: 'abcdef',
              answer: 'c',
            ),
            LetterQuestion(
              id: 'l13',
              question:
                  '„Mein Zug kommt erst in einer Stunde. Es ist kalt hier!“',
              letters: 'abcdef',
              answer: 'a',
            ),
            LetterQuestion(
              id: 'l14',
              question: '„Heute hat Opa Geburtstag. Das Wetter ist wunderbar!“',
              letters: 'abcdef',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l15',
              question: '„Endlich Winter! Wir waren den ganzen Tag draußen.“',
              letters: 'abcdef',
              answer: 'b',
            ),
            LetterQuestion(
              id: 'l16',
              question: '„Ein Kilo Karotten und Zwiebeln, bitte. Ich koche heute Suppe.“',
              letters: 'abcdef',
              answer: 'e',
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 12),
      parts: [
        ListeningPart(
          title: 'Aufgabe 1',
          instruction: 'استمع، ثم اختر الحرف المناسب لكل سؤال. كل حرف يُستعمل مرّة واحدة على الأكثر.',
          maxPlays: 1,
          texts: [
            ReadingText(heading: 'a', body: 'im Schwimmbad'),
            ReadingText(heading: 'b', body: 'im Supermarkt'),
            ReadingText(heading: 'c', body: 'beim Arzt'),
            ReadingText(heading: 'd', body: 'im Taxi'),
            ReadingText(heading: 'e', body: 'in der Schule'),
            ReadingText(heading: 'f', body: 'im Restaurant'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Machen Sie bitte den Mund auf. Tut das weh? Sie bekommen Tabletten, dreimal am Tag.',
                ),
              ],
              question: LetterQuestion(
                id: 'h1',
                question: 'Sprecher 1: Wo ist das?',
                letters: 'abcdef',
                answer: 'c',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'So, öffnet bitte das Buch auf Seite zehn. Lina, liest du den ersten Satz?',
                ),
              ],
              question: LetterQuestion(
                id: 'h2',
                question: 'Sprecher 2: Wo ist das?',
                letters: 'abcdef',
                answer: 'e',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Abend, haben Sie reserviert? Hier ist ein Tisch für zwei. Möchten Sie schon etwas trinken?',
                ),
              ],
              question: LetterQuestion(
                id: 'h3',
                question: 'Sprecher 3: Wo ist das?',
                letters: 'abcdef',
                answer: 'f',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Zum Flughafen? Kein Problem. Das dauert zwanzig Minuten und kostet ungefähr dreißig Euro.',
                ),
              ],
              question: LetterQuestion(
                id: 'h4',
                question: 'Sprecher 4: Wo ist das?',
                letters: 'abcdef',
                answer: 'd',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Nicht vom Rand springen, bitte! Und das große Becken ist nur für Schwimmer.',
                ),
              ],
              question: LetterQuestion(
                id: 'h5',
                question: 'Sprecher 5: Wo ist das?',
                letters: 'abcdef',
                answer: 'a',
              ),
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
                  'Guten Tag, hier ist die Ordination Doktor Huber. Ihr Termin ist am Donnerstag um neun Uhr fünfzehn. Bitte bringen Sie Ihre E-Card mit. Wir sind jetzt in der Parkstraße achtundzwanzig. Haben Sie Fragen? Unsere Nummer ist vier sieben eins null. Die Untersuchung dauert dreißig Minuten.',
                ),
              ],
              question: TextQuestion(
                id: 'h6',
                question: 'Tag: ___',
                accepted: ['Donnerstag', 'am Donnerstag'],
              ),
              more: [
                TextQuestion(
                  id: 'h7',
                  question: 'Uhrzeit: ___',
                  accepted: [
                    '9:15',
                    '9.15',
                    '9 Uhr 15',
                    '9:15 Uhr',
                    '9.15 Uhr',
                    'neun Uhr fünfzehn',
                    'Viertel nach neun',
                  ],
                ),
                TextQuestion(
                  id: 'h8',
                  question: 'Adresse: Parkstraße ___',
                  accepted: ['28', 'achtundzwanzig', 'Parkstraße 28'],
                ),
                TextQuestion(
                  id: 'h9',
                  question: 'Telefonnummer: ___',
                  accepted: ['4710', '47 10', '4 7 1 0'],
                ),
                TextQuestion(
                  id: 'h10',
                  question: 'Wie lange? ___ Minuten',
                  accepted: ['30', 'dreißig', '30 Minuten'],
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
            ReadingText(heading: 'a', body: 'Rad fahren'),
            ReadingText(heading: 'b', body: 'lesen'),
            ReadingText(heading: 'c', body: 'Musik machen'),
            ReadingText(heading: 'd', body: 'kochen'),
            ReadingText(heading: 'e', body: 'im Garten arbeiten'),
            ReadingText(heading: 'f', body: 'fotografieren'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Entschuldigung, was machen Sie gern in der Freizeit?',
                ),
                ListeningLine(
                  'Ich habe eine Gitarre und spiele in einer kleinen Band.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h11',
                question: 'Person 1',
                letters: 'abcdef',
                answer: 'c',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und Sie? Was ist Ihr Hobby?'),
                ListeningLine(
                  'Ich bin gern draußen. Am Wochenende fahre ich dreißig Kilometer, immer am Fluss.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h12',
                question: 'Person 2',
                letters: 'abcdef',
                answer: 'a',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was machen Sie am liebsten?'),
                ListeningLine(
                  'Ich mache Bilder. Von Menschen, Tieren, von der Stadt. Meine Kamera ist immer dabei.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h13',
                question: 'Person 3',
                letters: 'abcdef',
                answer: 'f',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Haben Sie ein Hobby?'),
                ListeningLine(
                  'Im Sommer habe ich Tomaten, Rosen und viel Arbeit. Aber ich liebe meine Blumen!',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h14',
                question: 'Person 4',
                letters: 'abcdef',
                answer: 'e',
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Und was machen Sie am Abend?'),
                ListeningLine(
                  'Ich lade Freunde ein, und dann gibt es Suppe, Fisch und etwas Süßes. Alles selbst gemacht!',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h15',
                question: 'Person 5',
                letters: 'abcdef',
                answer: 'd',
              ),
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
          title: 'Aufgabe 1',
          instruction:
              'اقرأ عن الشخص، ثم أكمل المعلومات الخمس الناقصة في الاستمارة.',
          prompt: 'Ihr Bruder Elias Farah möchte einen Deutschkurs machen. Er ist 22 Jahre alt und kommt aus dem Libanon. Er wohnt in Wien, Marktgasse 6. Seine Muttersprache ist Arabisch. Er arbeitet am Vormittag und möchte am Abend lernen. Helfen Sie Elias mit dem Formular.',
          points: [],
          targetWords: 5,
          fields: [
            TextQuestion(
              id: 'f1',
              question: 'Familienname',
              accepted: ['Farah'],
            ),
            TextQuestion(
              id: 'f2',
              question: 'Alter',
              accepted: ['22', '22 Jahre'],
            ),
            TextQuestion(
              id: 'f3',
              question: 'Adresse in Wien',
              accepted: ['Marktgasse 6', 'Marktgasse 6, Wien'],
            ),
            TextQuestion(
              id: 'f4',
              question: 'Muttersprache',
              accepted: ['Arabisch'],
            ),
            TextQuestion(
              id: 'f5',
              question: 'Kurs am Vormittag, Nachmittag oder Abend?',
              accepted: ['Abend', 'am Abend'],
            ),
          ],
        ),
        WritingTask(
          id: 'w1',
          title: 'Aufgabe 2',
          instruction: 'اكتب نصّاً قصيراً، وتحدّث عن النقاط الثلاث.',
          prompt: 'Ihre Freundin Vroni schreibt: „Ich habe am Samstag frei! Wollen wir etwas zusammen machen? Was möchtest du machen, und wann treffen wir uns?“ Antworten Sie Vroni.',
          points: [
            'Was möchten Sie machen?',
            'Wann und wo treffen Sie sich?',
            'Was soll Vroni mitbringen?',
          ],
          targetWords: 30,
          model: 'Liebe Vroni,\n\ndanke für deine Nachricht! Ich habe am Samstag auch Zeit. Wollen wir in den Zoo gehen? Wir treffen uns um elf Uhr am Eingang. Bring bitte deine Kamera mit! Danach können wir ein Eis essen.\n\nLiebe Grüße\nHana',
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
          prompt: 'Wählen Sie vier Themen und stellen Sie sich vor.',
          points: [
            'Name und Herkunft',
            'Familie',
            'Wohnen',
            'Arbeit oder Schule',
            'Sprachen',
            'Freizeit',
          ],
          phrases: [
            'Ich habe … Geschwister.',
            'Ich wohne mit … zusammen.',
            'In der Freizeit …',
          ],
          model: [
            ListeningLine(
              'Grüß Gott, ich bin Hana Farah und komme aus dem Libanon. Farah buchstabiert man F-A-R-A-H. Meine Familie ist groß: Ich habe drei Geschwister. Ich wohne mit meinem Bruder in einer kleinen Wohnung in Wien. Ich arbeite in einem Hotel, von Mittwoch bis Sonntag. In der Freizeit gehe ich gern spazieren.',
            ),
          ],
          checklist: [
            'ذكرتُ كل كلمات البطاقة.',
            'تكلّمتُ بجمل كاملة: الفعل في المكان الثاني.',
            'هجّيتُ اسمي أو قلتُ رقماً بوضوح.',
          ],
          answerTime: Duration(seconds: 90),
        ),
        SpeakingTask(
          id: 's2',
          title: 'Aufgabe 2: Ein Bild beschreiben',
          instruction:
              'تخيّل الصورة الموصوفة. قل ماذا ترى، وأين، وماذا يفعل الناس.',
          prompt: 'Das Bild: ein Marktplatz an einem sonnigen Tag. Links verkauft eine Frau Obst. Rechts sitzen zwei Männer vor einem Café. In der Mitte spielt ein Kind mit einem Ball.',
          points: [
            'Wo ist das?',
            'Wer ist auf dem Bild?',
            'Was machen die Leute?',
          ],
          phrases: [
            'Auf dem Bild sehe ich …',
            'Links / Rechts / In der Mitte ist …',
            'Das Wetter ist …',
          ],
          model: [
            ListeningLine(
              'Auf dem Bild sehe ich einen Marktplatz. Das Wetter ist schön, die Sonne scheint. Links steht eine Frau. Sie verkauft Äpfel und Bananen. Rechts ist ein Café. Zwei Männer sitzen dort und trinken Kaffee. In der Mitte spielt ein Kind mit einem Ball. Ich glaube, es ist Samstag, denn viele Leute haben Zeit.',
            ),
          ],
          checklist: [
            'قلتُ أين المكان ومن في الصورة.',
            'وصفتُ ماذا يفعل كل شخص.',
            'استعملتُ كلمات المكان: [[links]]، [[rechts]]، [[im Hintergrund]].',
          ],
          answerTime: Duration(seconds: 60),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Aufgabe 3: Im Gespräch',
          instruction: 'العب الدور في الموقف. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Sie sind auf dem Marktplatz bei der Obstverkäuferin. Sie möchten Obst kaufen.',
          points: ['Was möchten Sie?', 'Wie viel?', 'Preis?'],
          phrases: [
            'Ich hätte gern …',
            'Was kostet …?',
            'Das ist alles, danke.',
          ],
          model: [
            ListeningLine('Guten Tag! Ich hätte gern Äpfel.'),
            ListeningLine('Gern, wie viele?', voice: 1),
            ListeningLine('Ein Kilo, bitte. Was kosten die Bananen?'),
            ListeningLine('Zwei Euro das Kilo.', voice: 1),
            ListeningLine('Dann nehme ich auch ein halbes Kilo Bananen.'),
            ListeningLine('Sonst noch etwas?', voice: 1),
            ListeningLine('Nein, das ist alles, danke.'),
            ListeningLine('Das macht drei Euro fünfzig.', voice: 1),
            ListeningLine('Bitte schön. Auf Wiedersehen!'),
          ],
          checklist: [
            'بدأتُ بتحيّة وختمتُ بشكر.',
            'قلتُ ماذا أريد بوضوح.',
            'سألتُ عن السعر أو الوقت أو المكان.',
          ],
          answerTime: Duration(seconds: 90),
        ),
      ],
    ),
  ],
);
