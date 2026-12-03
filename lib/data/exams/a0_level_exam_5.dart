import '../../models/exam.dart';
import 'a0_lesson_ids.dart';

/// الامتحان الشامل 5 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam5 = LevelExam(
  id: 'a0-level-exam-5',
  levelCode: 'A0',
  number: 5,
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
              question: 'Ihr ___ heute sehr glücklich.',
              options: ['sind', 'bist', 'seid'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: A0Lesson.seinHaben,
              question: '___ Sie eine Frage?',
              options: ['Haben', 'Hat', 'Habt'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: A0Lesson.pronouns,
              question: 'Ich ___ gern.',
              options: ['singt', 'singe', 'singen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: A0Lesson.family,
              question: 'Wo wohnt ___ Bruder, Jana?',
              options: ['deine', 'deinen', 'dein'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: A0Lesson.wQuestions,
              question: '___ beginnt der Kurs? – Um neun Uhr.',
              options: ['Wann', 'Wer', 'Woher'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: A0Lesson.introductions,
              question: 'Wie heißen Sie? – Ich ___ Petra Lang.',
              options: ['heißt', 'heiße', 'heißen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: A0Lesson.days,
              question: 'Heute ist Mittwoch. Morgen ist …',
              options: ['Dienstag', 'Freitag', 'Donnerstag'],
              answer: 2,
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
              question: '20 = …',
              options: ['zwanzig', 'zwölf', 'zweizehn'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: A0Lesson.colors,
              question: 'Gras ist …',
              options: ['grau', 'grün', 'rosa'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: A0Lesson.greetings,
              question: 'Jemand fragt: „Wie geht\'s?“ Sie antworten: …',
              options: ['Ich heiße Ali.', 'Gut, danke!', 'Aus Marokko.'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: A0Lesson.alphabet,
              question: 'S – T – U – H – L = …',
              options: ['Stahl', 'Stall', 'Stuhl'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: A0Lesson.wQuestions,
              question: 'Das ist nicht richtig. Das ist …',
              options: ['falsch', 'links', 'spät'],
              answer: 0,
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
                  'Der Deutschkurs von Frau Albers hat zwölf Studenten. Sie '
                  'kommen aus vielen Ländern: aus Ägypten, Syrien, Marokko '
                  'und Frankreich. Der Kurs ist am Dienstag und am '
                  'Donnerstag. Die Studenten lesen, schreiben und sprechen '
                  'viel. Frau Albers ist sehr nett.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: A0Lesson.numbers,
              statement: 'Der Kurs hat zwanzig Studenten.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: A0Lesson.introductions,
              statement: 'Alle Studenten kommen aus einem Land.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: A0Lesson.days,
              statement: 'Der Kurs ist am Dienstag.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: A0Lesson.seinHaben,
              statement: 'Frau Albers ist nicht nett.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ النص واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Sprachschule Lindental – neue Kurse',
              body:
                  'Deutsch A0: ab Februar, Montag 17 Uhr\nEnglisch: ab '
                  'September, Freitag 19 Uhr\nPreis: 80 Euro im Monat',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: A0Lesson.days,
              question: 'Wann beginnt der Deutschkurs?',
              options: ['im September', 'im Februar', 'im Mai'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: A0Lesson.days,
              question: 'An welchem Tag ist der Englischkurs?',
              options: ['am Montag', 'am Mittwoch', 'am Freitag'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: A0Lesson.introductions,
              question: 'Welche Sprachen gibt es?',
              options: [
                'Deutsch und Englisch',
                'Deutsch und Arabisch',
                'Französisch',
              ],
              answer: 0,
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
                  'Hallo Herr Wolf,\nich bin krank. Mein Kopf tut weh. Ich '
                  'komme heute nicht in den Kurs.\nViele Grüße\nOmar',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: A0Lesson.seinHaben,
              statement: 'Omar ist heute im Kurs.',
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
                ListeningLine('Warum kommst du so spät?'),
                ListeningLine('Der Bus kommt nicht.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: A0Lesson.wQuestions,
                question: 'Warum kommt die Person spät?',
                options: [
                  'Sie ist krank.',
                  'Der Bus kommt nicht.',
                  'Sie hat keine Zeit.',
                ],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [ListeningLine('Lest bitte Seite vierzehn.')],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: A0Lesson.numbers,
                question: 'Welche Seite?',
                options: ['4', '40', '14'],
                answer: 2,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Was schreibst du?'),
                ListeningLine(
                  'Ich schreibe eine Nachricht an meine Lehrerin.',
                  voice: 1,
                ),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: A0Lesson.pronouns,
                question: 'Was macht die Person?',
                options: ['Sie schreibt.', 'Sie liest.', 'Sie kocht.'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Herzlich willkommen im Kurs!'),
                ListeningLine('Danke schön!', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: A0Lesson.greetings,
                question: 'Was sagt die Lehrerin?',
                options: ['Gute Nacht!', 'Willkommen!', 'Auf Wiedersehen!'],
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
                  'Ich heiße Mia. Ich habe zwei Brüder und keine Schwester.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: A0Lesson.family,
                statement: 'Mia hat eine Schwester.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Mein Stift ist blau, aber dein Stift ist grün.'),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: A0Lesson.colors,
                statement: 'Beide Stifte sind blau.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Ich schreibe meinen Namen: S – A – L – M – A.'),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: A0Lesson.alphabet,
                statement: 'Der Name ist Salma.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Die Studenten fragen, und die Lehrerin antwortet. Jetzt '
                  'verstehen alle.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: A0Lesson.pronouns,
                statement: 'Die Lehrerin fragt.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
