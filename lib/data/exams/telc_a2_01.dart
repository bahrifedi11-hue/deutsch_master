import '../../models/exam.dart';

/// «امتحان تدريبي على شكل telc A2 – رقم 1».
///
/// محتوى أصلي مكتوب للتطبيق، بالأقسام وعدد الأسئلة في `docs/exam_formats.md`،
/// من غير أي نص منقول من امتحان رسمي. الأسماء والأماكن خيالية.
const telcA2Exam01 = PracticeExam(
  id: 'telc-a2-01',
  format: ExamFormat.telc,
  levelCode: 'A2',
  number: 1,
  sections: [
    ListeningSection(
      timeLimit: Duration(minutes: 20),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع واكتب المعلومة الناقصة: كلمة أو رقماً.',
          maxPlays: 2,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Guten Tag, Frau Ziegler, hier ist das Reisebüro Kompass. Ihre Reise nach Rom ist gebucht. Sie fliegen am vierzehnten Juni.',
                ),
              ],
              question: TextQuestion(
                id: 'h1',
                question: 'Flug nach Rom am ___ Juni',
                accepted: ['14.', '14', 'vierzehnten', '14. Juni'],
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hallo Dirk, hier Anja. Die Party ist nicht bei mir, sondern bei Steffi, in der Rosenstraße neunzehn.',
                ),
              ],
              question: TextQuestion(
                id: 'h2',
                question: 'Party bei Steffi: Rosenstraße ___',
                accepted: ['19', 'neunzehn', 'Rosenstraße 19'],
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hier ist die Volkshochschule. Der Yogakurs kostet jetzt fünfundachtzig Euro. Bitte bezahlen Sie bis Montag.',
                ),
              ],
              question: TextQuestion(
                id: 'h3',
                question: 'Preis für den Yogakurs: ___ Euro',
                accepted: ['85', 'fünfundachtzig', '85 Euro'],
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Praxis Doktor Engel, guten Morgen. Herr Tran, bitte kommen Sie morgen nüchtern, also ohne Frühstück. Trinken Sie nur Wasser.',
                ),
              ],
              question: TextQuestion(
                id: 'h4',
                question: 'Herr Tran darf morgen nur ___ trinken.',
                accepted: ['Wasser'],
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Hi, ich bin\'s, Noah. Ich warte nicht am Kino, da ist es zu voll. Ich stehe vor der Post, okay?',
                ),
              ],
              question: TextQuestion(
                id: 'h5',
                question: 'Noah wartet vor der ___.',
                accepted: ['Post'],
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction: 'استمع، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          maxPlays: 1,
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Achtung, Autofahrer: Auf der Bundesstraße drei bei Freiburg sind Kühe auf der Straße. Bitte fahren Sie vorsichtig.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h6',
                question: 'Was ist auf der Straße?',
                options: ['ein Unfall', 'Tiere', 'Schnee'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das Wetter: In der Nacht minus zwei Grad, morgen früh Nebel, am Mittag kommt die Sonne heraus.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h7',
                question: 'Wie ist das Wetter morgen Mittag?',
                options: ['regnerisch', 'neblig', 'sonnig'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Und jetzt unser Quiz: Rufen Sie an und gewinnen Sie eine Reise nach Prag für zwei Personen!',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h8',
                question: 'Was kann man gewinnen?',
                options: ['eine Reise', 'ein Auto', 'Konzertkarten'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute Abend im Programm: um zwanzig Uhr ein Krimi, danach um zweiundzwanzig Uhr Musik aus Brasilien.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h9',
                question: 'Was kommt um 22 Uhr?',
                options: ['Nachrichten', 'Musik', 'ein Krimi'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Zoo meldet: Das Elefantenbaby ist da! Ab Samstag dürfen die Besucher es sehen. Einen Namen hat es noch nicht.',
                ),
              ],
              question: ChoiceQuestion(
                id: 'h10',
                question: 'Was ist neu im Zoo?',
                options: [
                  'ein junges Tier',
                  'ein Restaurant',
                  'ein neuer Eingang',
                ],
                answer: 0,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 3',
          instruction: 'استمع، ثم اختر الحرف المناسب لكل سؤال. كل حرف يُستعمل مرّة واحدة على الأكثر.',
          maxPlays: 2,
          texts: [
            ReadingText(heading: 'a', body: 'am Fenster'),
            ReadingText(heading: 'b', body: 'in der Küche'),
            ReadingText(heading: 'c', body: 'im Keller'),
            ReadingText(heading: 'd', body: 'neben der Tür'),
            ReadingText(heading: 'e', body: 'im Schlafzimmer'),
            ReadingText(heading: 'f', body: 'unter dem Tisch'),
            ReadingText(heading: 'g', body: 'auf dem Balkon'),
          ],
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'So, alle Kartons sind oben. Wohin kommt das Sofa?',
                ),
                ListeningLine(
                  'Das Sofa stellen wir ans Fenster, da ist es schön hell.',
                  voice: 1,
                ),
                ListeningLine('Und der alte Schrank?'),
                ListeningLine(
                  'Der ist hässlich. Den bringen wir in den Keller.',
                  voice: 1,
                ),
                ListeningLine('Gut. Was machen wir mit dem Fernseher?'),
                ListeningLine(
                  'Den will ich im Schlafzimmer haben, nicht im Wohnzimmer.',
                  voice: 1,
                ),
                ListeningLine('Wenn du meinst. Und die Pflanzen?'),
                ListeningLine(
                  'Die brauchen Luft. Stell sie auf den Balkon.',
                  voice: 1,
                ),
                ListeningLine('Und das kleine Regal?'),
                ListeningLine(
                  'Direkt neben die Tür, für Schlüssel und Post.',
                  voice: 1,
                ),
              ],
              question: LetterQuestion(
                id: 'h11',
                question: 'das Sofa',
                letters: 'abcdefg',
                answer: 'a',
              ),
              more: [
                LetterQuestion(
                  id: 'h12',
                  question: 'der Schrank',
                  letters: 'abcdefg',
                  answer: 'c',
                ),
                LetterQuestion(
                  id: 'h13',
                  question: 'der Fernseher',
                  letters: 'abcdefg',
                  answer: 'e',
                ),
                LetterQuestion(
                  id: 'h14',
                  question: 'die Pflanzen',
                  letters: 'abcdefg',
                  answer: 'g',
                ),
                LetterQuestion(
                  id: 'h15',
                  question: 'das Regal',
                  letters: 'abcdefg',
                  answer: 'd',
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 30),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction: 'اقرأ النص، ثم اختر الإجابة الصحيحة: a أو b أو c.',
          texts: [
            ReadingText(
              heading: 'Stadtportal Neustadt – Inhalt',
              body: '1 Ämter und Termine: Ausweis, Anmeldung, Führerschein\n2 Familie: Kindergärten, Schulen, Spielplätze\n3 Arbeit: Stellen bei der Stadt, Ausbildung\n4 Freizeit: Schwimmbäder, Bibliothek, Vereine\n5 Verkehr: Busse, Parken, Radwege\n6 Umwelt: Müll, Wasser, Parks\n7 Notfall: Ärzte, Apotheken, Polizei',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'l1',
              question:
                  'Sie sind umgezogen und müssen Ihre neue Adresse melden.',
              options: ['Seite 2', 'Seite 5', 'Seite 1'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l2',
              question: 'Sie möchten wissen, wann der Müll abgeholt wird.',
              options: ['Seite 1', 'Seite 6', 'Seite 7'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'l3',
              question: 'Sie suchen am Sonntag eine offene Apotheke.',
              options: ['Seite 3', 'Seite 4', 'Seite 7'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'l4',
              question: 'Ihre Tochter möchte in einem Verein Handball spielen.',
              options: ['Seite 4', 'Seite 2', 'Seite 6'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'l5',
              question: 'Sie möchten bei der Stadt arbeiten.',
              options: ['Seite 1', 'Seite 3', 'Seite 4'],
              answer: 1,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ. هل الجملة صحيحة (Richtig) أم خاطئة (Falsch)؟',
          texts: [
            ReadingText(
              heading: 'Ein Dorf bekommt wieder einen Laden',
              body: 'Zehn Jahre lang gab es in Obermühl kein Geschäft. Wer Milch oder Brot brauchte, musste zwölf Kilometer fahren. Für alte Menschen ohne Auto war das ein großes Problem.\n\nDann hatte die Lehrerin Petra Sommer eine Idee: „Wir machen es selbst!“ Achtzig Familien haben je 200 Euro gegeben und zusammen das alte Schulhaus renoviert. Seit März ist der Dorfladen offen. Dort arbeiten zwei Angestellte, und viele Nachbarn helfen ohne Geld.\n\nEs gibt Lebensmittel, eine kleine Post und eine Ecke mit Kaffee. „Eigentlich kommen die Leute zum Reden“, lacht Petra Sommer. Billiger als im Supermarkt ist es nicht, aber das stört in Obermühl fast niemanden.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'l6',
              statement: 'In Obermühl gab es noch nie ein Geschäft.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l7',
              statement: 'Die Familien haben Geld für den Laden gegeben.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l8',
              statement: 'Der Laden ist in einem neuen Haus.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'l9',
              statement: 'Im Laden kann man auch Kaffee trinken.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'l10',
              statement:
                  'Die Sachen im Dorfladen sind billiger als im Supermarkt.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ المواقف والإعلانات. أيّ إعلان يناسب كل موقف؟ إذا لم تجد إعلاناً مناسباً، اختر X.',
          texts: [
            ReadingText(
              heading: 'a',
              body: 'Babysitterin mit Erfahrung hat abends Zeit. Tel. 0151 33',
            ),
            ReadingText(
              heading: 'b',
              body: 'Kinderfahrrad, rot, für 5- bis 7-Jährige, 60 €',
            ),
            ReadingText(
              heading: 'c',
              body: 'Restaurant Olive: Mittagsmenü 9,90 €, Montag bis Freitag',
            ),
            ReadingText(
              heading: 'd',
              body: 'Kellner gesucht, nur am Wochenende, auch Studenten',
            ),
            ReadingText(
              heading: 'e',
              body: 'Malkurs für Kinder, Dienstag 16 Uhr, Farben inklusive',
            ),
            ReadingText(
              heading: 'f',
              body: 'Elektriker Voltmann: Tag und Nacht, auch sonntags',
            ),
            ReadingText(
              heading: 'g',
              body: 'Ferienhaus an der Ostsee, 6 Personen, Hunde erlaubt',
            ),
            ReadingText(
              heading: 'h',
              body: 'Gebrauchte Waschmaschinen mit Garantie, wir liefern',
            ),
          ],
          questions: [
            LetterQuestion(
              id: 'l11',
              question: 'Sonntagabend: In Ihrer Wohnung gibt es plötzlich kein Licht.',
              letters: 'abcdefghx',
              answer: 'f',
            ),
            LetterQuestion(
              id: 'l12',
              question:
                  'Sie studieren und suchen einen Job für Samstag und Sonntag.',
              letters: 'abcdefghx',
              answer: 'd',
            ),
            LetterQuestion(
              id: 'l13',
              question:
                  'Sie möchten mit Ihrer Familie und Ihrem Hund ans Meer.',
              letters: 'abcdefghx',
              answer: 'g',
            ),
            LetterQuestion(
              id: 'l14',
              question: 'Sie möchten heute Abend im Restaurant essen. Es ist Samstag.',
              letters: 'abcdefghx',
              answer: 'x',
            ),
            LetterQuestion(
              id: 'l15',
              question: 'Ihre Waschmaschine ist kaputt. Eine neue ist Ihnen zu teuer.',
              letters: 'abcdefghx',
              answer: 'h',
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
          title: 'Teil 1',
          instruction:
              'اقرأ عن الشخص، ثم أكمل المعلومات الخمس الناقصة في الاستمارة.',
          prompt: 'Ihre Nachbarin Olga Sidorenko möchte ihren Sohn Artem im Sportverein anmelden. Artem ist am 3. April 2017 geboren und geht in die zweite Klasse. Er möchte Judo machen. Die Familie wohnt in 90402 Nürnberg, Kirchweg 8. Olgas Handynummer ist 0170 5566. Sie möchte jeden Monat bezahlen. Helfen Sie ihr mit dem Formular.',
          points: [],
          targetWords: 5,
          fields: [
            TextQuestion(
              id: 'f1',
              question: 'Vorname des Kindes',
              accepted: ['Artem'],
            ),
            TextQuestion(
              id: 'f2',
              question: 'Geburtsdatum des Kindes',
              accepted: [
                '3. April 2017',
                '3.4.2017',
                '03.04.2017',
                '3.4.17',
                '03.04.17',
              ],
            ),
            TextQuestion(
              id: 'f3',
              question: 'Ort',
              accepted: ['Nürnberg', '90402 Nürnberg'],
            ),
            TextQuestion(id: 'f4', question: 'Sportart', accepted: ['Judo']),
            TextQuestion(
              id: 'f5',
              question: 'Zahlung (jeden Monat / einmal im Jahr)',
              accepted: ['jeden Monat', 'monatlich'],
            ),
          ],
        ),
        WritingTask(
          id: 'w1',
          title: 'Teil 2',
          instruction:
              'اختر ثلاث نقاط من الأربع، واكتب جملة أو جملتين عن كل نقطة.',
          prompt: 'Ihre Freundin Carla möchte Sie im Juli eine Woche besuchen. Antworten Sie ihr.',
          points: [
            'Wann ist es am besten?',
            'Was können Sie zusammen machen?',
            'Was soll Carla mitbringen?',
            'Wie kommt sie zu Ihnen?',
          ],
          targetWords: 40,
          model: 'Liebe Carla,\n\nich freue mich sehr, dass du kommst! Am besten ist die zweite Woche im Juli, denn da habe ich Urlaub. Wir können an den See fahren und jeden Abend grillen. Bring bitte Badesachen und eine warme Jacke mit, abends ist es manchmal kühl.\n\nBis bald!\nDeine Rania',
        ),
      ],
    ),
    SpeakingSection(
      timeLimit: Duration(minutes: 15),
      tasks: [
        SpeakingTask(
          id: 's1',
          title: 'Teil 1: Sich vorstellen',
          instruction: 'قدّم نفسك. الكلمات في البطاقة تساعدك.',
          prompt: 'Stellen Sie sich vor.',
          points: [
            'Name',
            'Herkunft',
            'Familie',
            'Wohnen',
            'Arbeit oder Ausbildung',
            'Sprachen',
          ],
          phrases: [
            'Geboren bin ich in …',
            'Ich lebe seit … in …',
            'Früher habe ich …, jetzt …',
          ],
          model: [
            ListeningLine(
              'Ich möchte mich kurz vorstellen: Ich heiße Rania Chebbi. Geboren bin ich in Tunis, aber ich lebe seit einem Jahr in Bremen. Ich bin verheiratet und habe eine kleine Tochter. Wir wohnen in einer Dreizimmerwohnung mit Balkon. Früher habe ich in einer Apotheke gearbeitet, jetzt mache ich eine Ausbildung. Ich spreche Arabisch, Französisch und immer besser Deutsch.',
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
          title: 'Teil 2: Ein Alltagsgespräch führen',
          instruction: 'لكل كلمة في البطاقات، اطرح سؤالاً ثم أجب عنه، كأنّك تتحدّث مع شريك.',
          prompt: 'Sprechen Sie mit Ihrem Partner über das Thema „Einkaufen“.',
          points: ['Wo?', 'Wie oft?', 'Mit wem?', 'Was am liebsten?'],
          phrases: ['Wo kaufst du …?', 'Kaufst du auch online?', 'Und du?'],
          model: [
            ListeningLine('Wo kaufst du normalerweise ein?'),
            ListeningLine(
              'Im Supermarkt neben meiner Arbeit. Und du?',
              voice: 1,
            ),
            ListeningLine(
              'Ich gehe lieber auf den Markt, weil alles frisch ist. Wie oft gehst du einkaufen?',
            ),
            ListeningLine('Zweimal in der Woche, meistens allein.', voice: 1),
            ListeningLine('Kaufst du auch online?'),
            ListeningLine(
              'Ja, Kleidung. Aber oft passt sie nicht, und dann muss ich sie zurückschicken.',
              voice: 1,
            ),
            ListeningLine('Was kaufst du am liebsten?'),
            ListeningLine(
              'Bücher! Ich kann in einer Buchhandlung nie einfach vorbeigehen.',
              voice: 1,
            ),
          ],
          checklist: [
            'طرحتُ سؤالاً لكل بطاقة.',
            'الفعل في مكانه: أوّلاً في سؤال نعم/لا، وبعد أداة السؤال في غيره.',
            'أجبتُ عن كل سؤال بجملة كاملة.',
          ],
          answerTime: Duration(seconds: 120),
        ),
        SpeakingTask(
          id: 's3',
          title: 'Teil 3: Etwas aushandeln',
          instruction: 'خطّط مع شريكك. اقترح، وردّ على الاقتراح، ثم اتّفقا. تكلّم بالدورين إذا كنت وحدك.',
          prompt: 'Sie wollen zusammen eine Fahrradtour machen. Finden Sie einen Termin in der nächsten Woche. Sie können nur am Dienstagnachmittag, am Donnerstag und am Samstagvormittag.',
          points: ['Welcher Tag?', 'Wie lange?', 'Was mitnehmen?'],
          phrases: ['Am … habe ich frei.', 'Schade, da …', 'Einverstanden!'],
          model: [
            ListeningLine(
              'Wann machen wir die Fahrradtour? Am Dienstagnachmittag habe ich frei.',
            ),
            ListeningLine(
              'Schade, da muss ich arbeiten. Kannst du am Mittwoch?',
              voice: 1,
            ),
            ListeningLine('Leider nicht. Aber am Donnerstag den ganzen Tag.'),
            ListeningLine(
              'Am Donnerstag bin ich ab fünfzehn Uhr frei.',
              voice: 1,
            ),
            ListeningLine(
              'Das ist ein bisschen spät. Und am Samstagvormittag?',
            ),
            ListeningLine(
              'Ja, Samstag passt! Treffen wir uns um neun?',
              voice: 1,
            ),
            ListeningLine(
              'Einverstanden. Wir fahren zum See, das sind zwei Stunden.',
            ),
            ListeningLine(
              'Dann nehme ich Brote mit, und du bringst Wasser.',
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
