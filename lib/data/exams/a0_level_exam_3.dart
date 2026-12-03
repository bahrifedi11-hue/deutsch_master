import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 3 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam3 = LevelExam(
  id: 'a0-level-exam-3',
  levelCode: 'A0',
  number: 3,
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
              question: 'Er ___ eine Katze.',
              options: ['hat', 'habt', 'haben'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Du ___ sehr nett.',
              options: ['bin', 'bist', 'seid'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Lisa und Jan ___ Fußball.',
              options: ['spielt', 'spielst', 'spielen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: '___ Eltern wohnen in Graz.',
              options: ['Meine', 'Mein', 'Meinen'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ kommst du? – Aus Tunesien.',
              options: ['Wohin', 'Woher', 'Wann'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Sie ___ Englisch und Arabisch. Sie ist Lehrerin.',
              options: ['sprechen', 'sprichst', 'spricht'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Im ___ ist es warm.',
              options: ['Sommer', 'Winter', 'Januar'],
              answer: 0,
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
              question: '17 = …',
              options: ['siebzig', 'siebzehn', 'sieben'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Schnee ist …',
              options: ['schwarz', 'grün', 'weiß'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'Das Gegenteil von „klein“ ist …',
              options: ['groß', 'neu', 'lang'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Jemand sagt: „Danke!“ Sie antworten: …',
              options: ['Tschüss!', 'Bitte!', 'Gute Nacht!'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.alphabet,
              question: 'F – I – S – C – H = …',
              options: ['Tisch', 'frisch', 'Fisch'],
              answer: 2,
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
                  'Ich heiße Nora. Meine Adresse ist Rosenstraße 8 in '
                  'Hannover. Meine Wohnung ist groß und hell. Sie hat drei '
                  'Zimmer und einen Garten mit einem Baum. Ich wohne '
                  'zusammen mit meinem Mann Ben und unserem Hund Max. Am '
                  'Wochenende kochen wir zusammen.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.seinHaben,
              statement: 'Die Wohnung hat drei Zimmer.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.colors,
              statement: 'Die Wohnung ist dunkel.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.family,
              statement: 'Nora ist verheiratet.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.days,
              statement: 'Nora und Ben kochen am Montag zusammen.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Stadtbibliothek Nordstadt',
              body:
                  'Montag bis Donnerstag: 10 – 18 Uhr\nFreitag: 10 – 14 '
                  'Uhr\nSamstag und Sonntag: geschlossen\nBücher, Zeitungen '
                  'und Filme',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'Wann ist die Bibliothek geschlossen?',
              options: ['am Freitag', 'am Montag', 'am Wochenende'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.numbers,
              question: 'Bis wann ist die Bibliothek am Freitag offen?',
              options: ['bis 14 Uhr', 'bis 18 Uhr', 'bis 10 Uhr'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.alphabet,
              question: 'Was gibt es in der Bibliothek?',
              options: ['Brot und Milch', 'Bücher und Zeitungen', 'Fahrräder'],
              answer: 1,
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
                  'Lieber Herr Schulz,\nentschuldigen Sie, ich komme heute '
                  'später. Mein Bus ist nicht da.\nViele Grüße\nAmira '
                  'Haddad',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.wQuestions,
              statement: 'Amira kommt später. Warum? Ihr Bus ist nicht da.',
              answer: true,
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
                ListeningLine('Woher kommen Sie?'),
                ListeningLine('Ich komme aus der Schweiz.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.introductions,
                question: 'Woher kommt die Frau?',
                options: ['aus Schweden', 'aus Syrien', 'aus der Schweiz'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was kostet die Tasche?'),
                ListeningLine('Sechzehn Euro.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Was kostet die Tasche?',
                options: ['16 Euro', '6 Euro', '60 Euro'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Gute Nacht, Mama!'),
                ListeningLine('Gute Nacht, schlaf gut!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.greetings,
                question: 'Wann sprechen die Personen?',
                options: ['am Morgen', 'in der Nacht', 'am Mittag'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welche Farbe hat deine Tasche?'),
                ListeningLine('Sie ist braun.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.colors,
                question: 'Welche Farbe hat die Tasche?',
                options: ['blau', 'grau', 'braun'],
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
                ListeningLine('Mein Bruder und ich spielen am Sonntag Tennis.'),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.pronouns,
                statement: 'Sie spielen Fußball.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist mein Onkel Rafik. Er ist der Bruder von meiner '
                  'Mutter.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.family,
                statement: 'Rafik ist der Bruder der Mutter.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich bin heute nicht glücklich. Ich bin krank.'),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.seinHaben,
                statement: 'Die Person ist krank.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Der Kurs beginnt im März, am Montag um neun Uhr.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.days,
                statement: 'Der Kurs beginnt im Dezember.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
