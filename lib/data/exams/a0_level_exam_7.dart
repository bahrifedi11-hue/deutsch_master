import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 7 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam7 = LevelExam(
  id: 'a0-level-exam-7',
  levelCode: 'A0',
  number: 7,
  sections: [
    GrammarSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: A0Lesson.seinHaben,
              question: 'Das Krankenhaus ___ nah.',
              options: ['hat', 'ist', 'sind'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Wir ___ keine Angst.',
              options: ['hat', 'sind', 'haben'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Wohin ___ du? – Nach Hause.',
              options: ['fährst', 'fahre', 'fahrt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Sind das ___ Großeltern, Lea?',
              options: ['dein', 'deine', 'deinen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ ist der Bahnhof? – Geradeaus.',
              options: ['Wann', 'Wer', 'Wo'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Woher ___ Sie? – Aus der Schweiz.',
              options: ['kommen', 'kommst', 'kommt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Der erste Tag der Woche ist …',
              options: ['Sonntag', 'Montag', 'Freitag'],
              answer: 1,
            ),
          ],
        ),
        QuestionPart(
          title: 'Teil 2 · Wortschatz',
          instruction: 'اختر الإجابة الصحيحة.',
          questions: [
            ChoiceQuestion(
              id: 'g8',
              lessonId: A0Lesson.numbers,
              question: '0 = …',
              options: ['nein', 'nichts', 'null'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Die Nacht ist dunkel, der Tag ist …',
              options: ['hell', 'bunt', 'braun'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'Ein Auto fährt auf der …',
              options: ['Schule', 'Zeitung', 'Straße'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question:
                  'Sie gehen in ein Geschäft. Es ist zwölf Uhr. Sie sagen: '
                  '…',
              options: ['Guten Tag!', 'Gute Nacht!', 'Bis später!'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.wQuestions,
              question: 'Das Gegenteil von „links“ ist …',
              options: ['geradeaus', 'rechts', 'nah'],
              answer: 1,
            ),
          ],
        ),
      ],
    ),
    ReadingSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ReadingPart(
          title: 'Teil 1',
          instruction:
              'اقرأ النص. هل الجمل صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              body:
                  'Ich bin neu in Neustadt. Meine Wohnung ist in der '
                  'Bahnhofstraße. Der Bahnhof ist nah, aber der Supermarkt '
                  'ist weit. Die Apotheke ist links und die Bank ist '
                  'rechts. Die Leute hier sind nett. Ich fahre jeden Tag '
                  'mit dem Bus zur Arbeit.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.wQuestions,
              statement: 'Der Supermarkt ist nah.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.wQuestions,
              statement: 'Die Bank ist rechts.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.alphabet,
              statement: 'Die Person ist neu in der Stadt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.pronouns,
              statement: 'Die Person fährt mit dem Zug zur Arbeit.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Arztpraxis Dr. Lindner',
              body:
                  'Montag, Dienstag und Donnerstag: 8 – 12 Uhr\nMittwoch: '
                  '14 – 18 Uhr\nTelefon: 0171 1309',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'Wann hat Dr. Lindner am Nachmittag Sprechstunde?',
              options: ['am Mittwoch', 'am Montag', 'am Freitag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.seinHaben,
              question: 'Was ist Dr. Lindner?',
              options: ['Lehrer', 'Arzt', 'Student'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.numbers,
              question: 'Wie ist die Telefonnummer?',
              options: ['0171 1390', '0117 1309', '0171 1309'],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht',
              body:
                  'Hallo Jonas,\nich warte am Bahnhof. Wo bist '
                  'du?\nTschüss!\nNadia',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.greetings,
              statement: 'Nadia schreibt am Ende „Guten Tag“.',
              answer: false,
            ),
          ],
        ),
      ],
    ),
    ListeningSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع إلى الحوار القصير، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Entschuldigung, wo ist die Toilette?'),
                ListeningLine('Hier rechts.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.wQuestions,
                question: 'Wo ist die Toilette?',
                options: ['rechts', 'links', 'geradeaus'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welcher Bus fährt zum Krankenhaus?'),
                ListeningLine('Der Bus Nummer dreizehn.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Welcher Bus fährt zum Krankenhaus?',
                options: ['3', '13', '30'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was studierst du?'),
                ListeningLine('Ich studiere Medizin in Wien.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.introductions,
                question: 'Wo studiert die Person?',
                options: ['in Bern', 'in Bonn', 'in Wien'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Auf Wiedersehen, Frau Doktor!'),
                ListeningLine('Auf Wiedersehen!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.greetings,
                question: 'Was sagen die Personen?',
                options: ['Auf Wiedersehen!', 'Guten Morgen!', 'Willkommen!'],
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
              lines: [ListeningLine('Gestern war Sonntag. Heute ist Montag.')],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.days,
                statement: 'Heute ist Sonntag.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Ich bin mit meinem Sohn und meiner Tochter in der Stadt.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.family,
                statement: 'Die Person ist mit zwei Kindern in der Stadt.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Die Apotheke hat eine grüne Tür.')],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.colors,
                statement: 'Die Tür ist rot.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wir gehen zu Fuß. Der Weg ist nicht weit.'),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.pronouns,
                statement: 'Sie gehen zu Fuß.',
                answer: true,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
