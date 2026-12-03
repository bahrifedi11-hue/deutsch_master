import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 10 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam10 = LevelExam(
  id: 'a0-level-exam-10',
  levelCode: 'A0',
  number: 10,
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
              question: 'Ich bin, du bist, er ist: Das ist das Verb …',
              options: ['haben', 'sein', 'heißen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: 'Das Kind ___ Angst.',
              options: ['ist', 'habe', 'hat'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Meine Freunde ___ nach Wien.',
              options: ['fahren', 'fährt', 'fahre'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question:
                  'Ist das ___ Hund, Sami? – Nein, das ist nicht mein Hund.',
              options: ['deine', 'dein', 'deinen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ Farbe hat dein Koffer?',
              options: ['Wer', 'Wie', 'Welche'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Wir ___ aus Syrien.',
              options: ['kommen', 'kommt', 'kommst'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Im ___ ist es kalt, und es gibt Schnee.',
              options: ['Sommer', 'Winter', 'Frühling'],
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
              question: 'dreizehn + sieben = …',
              options: ['zwölf', 'siebzehn', 'zwanzig'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Das Meer ist …',
              options: ['blau', 'gelb', 'rosa'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.alphabet,
              question: 'B – A – L – L = …',
              options: ['Bild', 'Bell', 'Ball'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.greetings,
              question: 'Sie sehen den Gast heute noch einmal. Sie sagen: …',
              options: ['Bis später!', 'Hallo!', 'Guten Morgen!'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.wQuestions,
              question: 'Der Bahnhof ist nicht weit, er ist …',
              options: ['spät', 'nah', 'rechts'],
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
                  'Familie Benali macht Ferien am Meer. Sie wohnen in einem '
                  'kleinen Haus mit Garten. Das Wetter ist schön: viel '
                  'Sonne und keine Wolken. Der Vater liest, die Mutter '
                  'schwimmt und die Kinder spielen Ball. Die Ferien sind im '
                  'August.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.colors,
              statement: 'Es gibt viele Wolken.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.days,
              statement: 'Die Ferien sind im August.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.alphabet,
              statement: 'Das Haus ist groß.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.pronouns,
              statement: 'Die Kinder spielen Ball.',
              answer: true,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Hotel Seeblick',
              body:
                  'Zimmer frei!\nZimmer für eine Person: 40 Euro\nZimmer '
                  'für zwei Personen: 70 Euro\nFrühstück: 8 – 10 Uhr',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.numbers,
              question: 'Wann gibt es Frühstück?',
              options: [
                'von 8 bis 10 Uhr',
                'von 10 bis 12 Uhr',
                'von 18 bis 20 Uhr',
              ],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.wQuestions,
              question: 'Wie viel kostet ein Zimmer für eine Person?',
              options: ['70 Euro', '40 Euro', '14 Euro'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.seinHaben,
              question: 'Hat das Hotel freie Zimmer?',
              options: [
                'Nein, es hat keine Zimmer.',
                'Das steht nicht im Text.',
                'Ja, es hat freie Zimmer.',
              ],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction: 'اقرأ الرسالة. هل الجملة صحيحة ([[Richtig]]) أم خاطئة ([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Postkarte',
              body:
                  'Liebe Grüße vom Meer!\nHier ist es sehr schön. Wir sind '
                  'glücklich. Bis bald!\nEure Samira',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.greetings,
              statement: 'Samira schickt Grüße.',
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
                ListeningLine('Freut mich! Ich bin Jonas. Und wie heißt du?'),
                ListeningLine('Ich heiße Amal. Freut mich auch!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.introductions,
                question: 'Wie heißt die Frau?',
                options: ['Amal', 'Anna', 'Amira'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie viel kostet die Fahrt?'),
                ListeningLine('Sieben Euro, bitte.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Was kostet die Fahrt?',
                options: ['17 Euro', '7 Euro', '70 Euro'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wohin fährst du in den Ferien?'),
                ListeningLine('Nach Ägypten, in meine Heimat.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.wQuestions,
                question: 'Wohin fährt die Person?',
                options: ['nach Österreich', 'nach Tunesien', 'nach Ägypten'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wann fährst du?'),
                ListeningLine('Am Mittwoch.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.days,
                question: 'Wann fährt die Person?',
                options: ['am Mittwoch', 'am Montag', 'am Freitag'],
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
                  'Mein Enkel kommt mit. Er ist acht Jahre alt. Meine '
                  'Enkelin bleibt zu Hause.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.family,
                statement: 'Der Enkel kommt mit.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Mein Koffer ist rosa.')],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.colors,
                statement: 'Der Koffer ist lila.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich habe meinen Schlüssel nicht! Wo ist er?'),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.seinHaben,
                statement: 'Die Person hat den Schlüssel.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Wir schlafen heute im Zug.')],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.pronouns,
                statement: 'Sie schlafen im Hotel.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
