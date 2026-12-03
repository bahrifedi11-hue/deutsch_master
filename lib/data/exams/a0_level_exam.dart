import '../../models/exam.dart';

// معرّفات الدروس (نفس `Lesson.id`)، باش نقترحو مراجعة الدرس اللي غلط فيه
// الطالب. تست يتأكّد إنهم موجودين في A0.
const _alphabet = 'a0-01-alphabet';
const _greetings = 'a0-02-greetings';
const _introductions = 'a0-03-introductions';
const _numbers = 'a0-04-numbers';
const _colors = 'a0-05-colors';
const _days = 'a0-06-days-months';
const _family = 'a0-07-family';
const _pronouns = 'a0-08-pronouns';
const _seinHaben = 'a0-09-sein-haben';
const _wQuestions = 'a0-10-w-questions';

/// الامتحان الشامل 1 لمستوى A0. محتوى أصلي، والأسماء والأماكن خيالية.
const a0LevelExam = LevelExam(
  id: 'a0-level-exam',
  levelCode: 'A0',
  number: 1,
  sections: [
    // ── Grammatik & Wortschatz ──────────────────────────────────────────
    GrammarSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        QuestionPart(
          title: 'Teil 1 · Grammatik',
          instruction: 'اختر الكلمة المناسبة للفراغ.',
          questions: [
            ChoiceQuestion(
              id: 'g1',
              lessonId: _seinHaben,
              question: 'Ich ___ aus Tunesien.',
              options: ['bin', 'bist', 'ist'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g2',
              lessonId: _seinHaben,
              question: 'Du ___ zwei Brüder.',
              options: ['habe', 'hast', 'hat'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g3',
              lessonId: _pronouns,
              question: 'Wir ___ Deutsch.',
              options: ['lerne', 'lernst', 'lernen'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g4',
              lessonId: _family,
              question: 'Das ist ___ Mutter.',
              options: ['mein', 'meine', 'meinen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g5',
              lessonId: _wQuestions,
              question: '___ wohnst du? – In Bremen.',
              options: ['Wer', 'Wo', 'Wann'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g6',
              lessonId: _introductions,
              question: 'Wie ___ du? – Ich heiße Lina.',
              options: ['heiße', 'heißt', 'heißen'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g7',
              lessonId: _days,
              question: 'Mein Geburtstag ist ___ Mai.',
              options: ['am', 'im', 'um'],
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
              lessonId: _pronouns,
              question: 'Meine Schwester heißt Lina. ___ ist zwölf.',
              options: ['Er', 'Es', 'Sie'],
              answer: 2,
            ),
            ChoiceQuestion(
              id: 'g9',
              lessonId: _alphabet,
              question: 'Man liest ein …',
              options: ['Brot', 'Buch', 'Bett'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g10',
              lessonId: _colors,
              question: 'Die Banane ist …',
              options: ['blau', 'gelb', 'schwarz'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'g11',
              lessonId: _greetings,
              question: 'Es ist acht Uhr morgens. Sie sagen: …',
              options: ['Guten Morgen!', 'Gute Nacht!', 'Guten Abend!'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'g12',
              lessonId: _alphabet,
              question: 'B – U – C – H = …',
              options: ['Bach', 'Buch', 'Bauch'],
              answer: 1,
            ),
          ],
        ),
      ],
    ),

    // ── Lesen ───────────────────────────────────────────────────────────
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
                  'Hallo! Ich heiße Malik und ich bin neunzehn Jahre alt. Ich '
                  'komme aus Marokko, aber ich wohne jetzt in Leipzig. Ich habe '
                  'eine Schwester. Sie heißt Rania und sie ist zwölf. Meine '
                  'Lieblingsfarbe ist grün. Am Samstag spiele ich Fußball.',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r1',
              lessonId: _numbers,
              statement: 'Malik ist neunzehn Jahre alt.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r2',
              lessonId: _introductions,
              statement: 'Malik wohnt in Marokko.',
              answer: false,
            ),
            TrueFalseQuestion(
              id: 'r3',
              lessonId: _family,
              statement: 'Rania ist die Schwester von Malik.',
              answer: true,
            ),
            TrueFalseQuestion(
              id: 'r4',
              lessonId: _colors,
              statement: 'Maliks Lieblingsfarbe ist blau.',
              answer: false,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 2',
          instruction: 'اقرأ الإعلان واختر الإجابة الصحيحة.',
          texts: [
            ReadingText(
              heading: 'Sprachschule Sonnenhof',
              body:
                  'Deutschkurs für Anfänger\n'
                  'Montag und Mittwoch, 18 Uhr\n'
                  'Raum 14\n'
                  'Der Kurs beginnt im Oktober.',
            ),
          ],
          questions: [
            ChoiceQuestion(
              id: 'r5',
              lessonId: _days,
              question: 'Wann ist der Kurs?',
              options: ['am Montag und Mittwoch', 'am Samstag', 'am Sonntag'],
              answer: 0,
            ),
            ChoiceQuestion(
              id: 'r6',
              lessonId: _numbers,
              question: 'Wo ist der Kurs?',
              options: ['in Raum 4', 'in Raum 14', 'in Raum 40'],
              answer: 1,
            ),
            ChoiceQuestion(
              id: 'r7',
              lessonId: _wQuestions,
              question: 'Wann beginnt der Kurs?',
              options: ['im Mai', 'im August', 'im Oktober'],
              answer: 2,
            ),
          ],
        ),
        ReadingPart(
          title: 'Teil 3',
          instruction:
              'اقرأ الرسالة. هل الجملة صحيحة ([[Richtig]]) أم خاطئة '
              '([[Falsch]])؟',
          texts: [
            ReadingText(
              heading: 'Nachricht',
              body:
                  'Liebe Oma,\n'
                  'wie geht es dir? Mir geht es gut. '
                  'Bis Sonntag!\n'
                  'Deine Lina',
            ),
          ],
          questions: [
            TrueFalseQuestion(
              id: 'r8',
              lessonId: _greetings,
              statement: 'Lina fragt: Wie geht es dir?',
              answer: true,
            ),
          ],
        ),
      ],
    ),

    // ── Hören ───────────────────────────────────────────────────────────
    ListeningSection(
      timeLimit: Duration(minutes: 15),
      parts: [
        ListeningPart(
          title: 'Teil 1',
          instruction: 'استمع إلى الحوار القصير، ثم اختر الإجابة الصحيحة.',
          items: [
            ListeningItem(
              lines: [
                ListeningLine('Guten Tag! Wie heißen Sie?'),
                ListeningLine('Mein Name ist Peter Brandt.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h1',
                lessonId: _introductions,
                question: 'Wie heißt der Mann?',
                options: ['Peter Brandt', 'Paul Brandt', 'Peter Berger'],
                answer: 0,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wie alt bist du?'),
                ListeningLine('Ich bin fünfzehn.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h2',
                lessonId: _numbers,
                question: 'Wie alt ist die Person?',
                options: ['5', '15', '50'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Wo wohnst du?'),
                ListeningLine('Ich wohne in Bremen.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h3',
                lessonId: _wQuestions,
                question: 'Wo wohnt die Person?',
                options: ['in Bern', 'in Bremen', 'in Berlin'],
                answer: 1,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Welche Farbe hat dein Fahrrad?'),
                ListeningLine('Mein Fahrrad ist rot.', voice: 1),
              ],
              question: ChoiceQuestion(
                id: 'h4',
                lessonId: _colors,
                question: 'Welche Farbe hat das Fahrrad?',
                options: ['rot', 'grün', 'braun'],
                answer: 0,
              ),
            ),
          ],
        ),
        ListeningPart(
          title: 'Teil 2',
          instruction:
              'استمع، ثم اختر: هل الجملة صحيحة ([[Richtig]]) أم خاطئة '
              '([[Falsch]])؟',
          items: [
            ListeningItem(
              lines: [
                ListeningLine(
                  'Heute ist Dienstag. Der Arzt hat heute keine Zeit. '
                  'Kommen Sie bitte am Donnerstag.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h5',
                lessonId: _days,
                statement: 'Der Arzt hat am Dienstag Zeit.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Das ist meine Familie: mein Vater, meine Mutter und mein '
                  'Bruder Sami.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h6',
                lessonId: _family,
                statement: 'Sami ist der Bruder.',
                answer: true,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine(
                  'Wir sind heute in Hamburg. Morgen sind wir in Köln.',
                ),
              ],
              question: TrueFalseQuestion(
                id: 'h7',
                lessonId: _seinHaben,
                statement: 'Heute sind sie in Köln.',
                answer: false,
              ),
            ),
            ListeningItem(
              lines: [
                ListeningLine('Guten Abend, Frau Roth! Wie geht es Ihnen?'),
                ListeningLine('Danke, sehr gut!', voice: 1),
              ],
              question: TrueFalseQuestion(
                id: 'h8',
                lessonId: _greetings,
                statement: 'Es ist Morgen.',
                answer: false,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
