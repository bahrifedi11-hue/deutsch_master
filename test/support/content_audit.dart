// فحص آلي لمحتوى المستويات: الهيكل، الترجمة، الجواب الواحد، التكرار،
// والألمانية (الأداة، الحروف الكبيرة). يرجّع كل اللي لقاه بلاصة ما يوقف في
// أوّل غلطة، باش `tool/content_audit_test.dart` يكتب `docs/content_audit.md`
// و`test/content_audit_test.dart` يتثبّت اللي ما فماش غلطة أكيدة.
import 'dart:io';
import 'dart:ui' show Locale;

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/content/content_walker.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/vocabulary_exercises.dart';
import 'package:deutsch_master/l10n/l10n.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/reading.dart';
import 'package:deutsch_master/models/word.dart';

/// غلطة أكيدة (التست يرسب) ولا حاجة يراجعها إنسان.
enum Severity { error, review }

class Finding {
  const Finding(this.severity, this.kind, this.place, this.message);

  final Severity severity;

  /// نوع المشكلة، مثلاً `article`.
  final String kind;

  /// معرّف الدرس ولا الامتحان ولا النص.
  final String place;
  final String message;

  @override
  String toString() => '$place [$kind] $message';
}

/// نص ألماني من المحتوى مع مفتاحو.
typedef GermanLine = ({String place, String key, String text, bool isWrong});

final arabicLetter = RegExp(r'[\u0600-\u06FF]');
final _marked = RegExp(r'\[\[(.+?)\]\]');
final _placeholder = RegExp(
  r'Traduction en cours|Translation in progress|قيد الترجمة|TODO|FIXME|XXX|'
  'lorem ipsum',
  caseSensitive: false,
);

/// يمرّ على كل النصوص الألمانية متاع [level]. `isWrong`: خيار غالط (ينجم
/// يكون فيه ألماني غالط بالعاني)، فما يدخلش في فحص اللغة.
List<GermanLine> germanLines(LevelDefinition level) {
  final out = <GermanLine>[];
  void add(String place, String key, String text, {bool wrong = false}) =>
      out.add((place: place, key: key, text: text, isWrong: wrong));

  void exercise(String place, String key, Exercise e) {
    void options(String answer, List<String> distractors) {
      if (!isSourceText(answer)) add(place, '$key/answer', answer);
      for (final (i, d) in distractors.indexed) {
        if (!isSourceText(d)) {
          add(place, '$key/distractors/$i', d, wrong: true);
        }
      }
    }

    switch (e) {
      case MultipleChoiceExercise():
        // «أي جملة خاطئة؟»: الجملة المعروضة ولا الجواب غالط بالعاني.
        final aboutMistake = RegExp('خاطئ|خطأ|غير صحيح|الخطأ')
            .hasMatch(e.prompt);
        if (e.german case final g?) {
          add(place, '$key/german', g, wrong: aboutMistake);
        }
        if (aboutMistake) {
          add(place, '$key/answer', e.answer, wrong: true);
        } else {
          options(e.answer, e.distractors);
        }
      case FillBlankExercise():
        add(
          place,
          '$key/sentence',
          e.sentence.replaceAll(FillBlankExercise.blank, e.answer),
        );
        options(e.answer, e.distractors);
      case WordOrderExercise():
        add(place, '$key/sentence', e.sentence);
      case TypingExercise():
        add(place, '$key/answer', e.answer);
      case ListeningExercise():
        add(place, '$key/audio', e.audio);
        options(e.answer, e.distractors);
    }
  }

  for (final l in level.lessons) {
    for (final (i, s) in l.sections.indexed) {
      for (final (j, p) in s.phrases.indexed) {
        add(l.id, 'sections/$i/phrases/$j', p.german);
      }
    }
    for (final (i, p) in l.examples.indexed) {
      add(l.id, 'examples/$i', p.german);
    }
    for (final (name, items) in [
      ('exercises', l.exercises),
      ('quiz', l.quiz),
      ('support', l.support),
    ]) {
      for (final (i, e) in items.indexed) {
        exercise(l.id, '$name/$i', e);
      }
    }
    for (final w in l.words) {
      add(l.id, 'word/${w.key}', w.display);
      if (w.pluralDisplay case final p?) {
        add(l.id, 'word/${w.key}/plural', p);
      }
      add(l.id, 'word/${w.key}/example', w.example);
    }
  }
  for (final e in level.levelExams) {
    void question(ExamQuestion q) {
      switch (q) {
        case ChoiceQuestion():
          final about = RegExp('خاطئ|falsch').hasMatch(q.question);
          final text = q.options[q.answer];
          add(
            e.id,
            '${q.id}/question',
            isSourceText(q.question)
                ? _marked.allMatches(q.question).map((m) => m[1]).join(' ')
                : q.question.replaceAll(RegExp('_{2,}'), text),
            wrong: about,
          );
          for (final (i, o) in q.options.indexed) {
            if (!isSourceText(o)) {
              add(e.id, '${q.id}/$i', o, wrong: about || i != q.answer);
            }
          }
        case TrueFalseQuestion():
          if (!isSourceText(q.statement)) {
            add(e.id, '${q.id}/statement', q.statement);
          }
        case LetterQuestion() || TextQuestion():
          break;
      }
    }

    for (final s in e.sections) {
      switch (s) {
        case GrammarSection(:final parts):
          for (final p in parts) {
            p.questions.forEach(question);
          }
        case ReadingSection(:final parts):
          for (final (i, p) in parts.indexed) {
            for (final (j, t) in p.texts.indexed) {
              add(e.id, 'reading/$i/$j', '${t.heading ?? ''}\n${t.body}');
            }
            p.questions.forEach(question);
          }
        case ListeningSection(:final parts):
          for (final (i, p) in parts.indexed) {
            for (final (j, item) in p.items.indexed) {
              add(
                e.id,
                'listening/$i/$j',
                item.lines.map((l) => l.text).join('\n'),
              );
              question(item.question);
            }
          }
        case WritingSection() || SpeakingSection():
          break;
      }
    }
  }
  for (final r in level.readings) {
    add(r.id, 'title', r.title);
    add(r.id, 'text', r.text);
    for (final (i, q) in r.questions.indexed) {
      switch (q) {
        case ReadingChoice():
          add(r.id, '$i/question', q.question);
          for (final (j, o) in q.options.indexed) {
            add(r.id, '$i/options/$j', o, wrong: j != q.answer);
          }
        case ReadingTrueFalse():
          add(r.id, '$i/statement', q.statement);
      }
    }
  }
  return out;
}

ContentTranslations readTranslations(AppLanguage lang) =>
    ContentTranslations.parse([
      for (final f in Directory(
        ContentTranslations.folder(lang.code),
      ).listSync().whereType<File>())
        if (f.path.endsWith('.json')) f.readAsStringSync(),
    ]);

/// الهيكل: كل درس فيه الشرح، الأمثلة، التمارين، الاختبار، الدعم والكلمات.
List<Finding> auditStructure(LevelDefinition level) {
  final out = <Finding>[];
  final wordCount = level.code == 'B1' ? 18 : 15;
  for (final l in level.lessons) {
    void check(bool ok, String message) {
      if (!ok) out.add(Finding(Severity.error, 'structure', l.id, message));
    }

    check(l.sections.isNotEmpty, 'بلا شرح');
    check(l.examples.length >= 3, 'أمثلة: ${l.examples.length}');
    check(l.exercises.length == 5, 'تمارين: ${l.exercises.length}');
    check(l.quiz.length == 5, 'اختبار: ${l.quiz.length}');
    check(l.support.length == 15, 'دعم: ${l.support.length}');
    check(l.words.length == wordCount, 'كلمات: ${l.words.length}');
    for (final (i, s) in l.sections.indexed) {
      check(s.title.trim().isNotEmpty, 'sections/$i بلا عنوان');
      check(s.body.trim().isNotEmpty, 'sections/$i بلا نص');
    }
    for (final (i, e) in [...l.exercises, ...l.support].indexed) {
      check((e.explanation ?? '').trim().isNotEmpty, 'تمرين $i بلا تفسير');
    }
  }
  return out;
}

/// الترجمة: كل نص موجود، موش فارغ، موش «Traduction en cours»، وبلغتو.
List<Finding> auditTranslations(
  LevelDefinition level,
  AppLanguage lang,
  ContentTranslations translations,
  ContentTranslations other,
) {
  final out = <Finding>[];
  String place(String key) => key.startsWith('word/') ? '' : key.split('/')[0];
  final wordLesson = {
    for (final l in level.lessons)
      for (final w in l.words) 'word/${w.key}/': l.id,
  };
  // كلمات ما تجيش كان في لغة وحدة من الزوز.
  final foreign = lang == AppLanguage.french
      ? RegExp(r'\b(the|and|with|this|that|which|verb is|of the)\b')
      : RegExp(r'\b(le|les|des|une|est|avec|dans|pour|qui|du)\b');
  courseStrings([level]).forEach((key, source) {
    final where = key.startsWith('word/')
        ? wordLesson.entries.firstWhere((e) => key.startsWith(e.key)).value
        : place(key);
    void add(Severity s, String kind, String message) =>
        out.add(Finding(s, kind, where, '${lang.code} `$key`: $message'));

    if (_placeholder.hasMatch(source)) {
      add(Severity.error, 'placeholder', source);
    }
    final text = translations.lookup(key, source);
    if (text == null || text.trim().isEmpty) {
      add(Severity.error, 'missing', 'ترجمة ناقصة ولا قديمة');
      return;
    }
    if (_placeholder.hasMatch(text)) add(Severity.error, 'placeholder', text);
    final full = text;
    final plain = text.replaceAll(_marked, ' ');
    if (arabicLetter.hasMatch(plain)) add(Severity.error, 'arabic-left', text);
    if (RegExp(r' {2}|\s$|^\s').hasMatch(text)) {
      add(Severity.error, 'spaces', '«$text»');
    }
    for (final (a, b) in [('(', ')'), ('«', '»'), ('“', '”'), ('[[', ']]')]) {
      // الألماني عندو «„…“»، فالعلامات تتحسب في النص خارج [[ ]] برك.
      final text = a == '[[' ? full : plain;
      if (a.allMatches(text).length != b.allMatches(text).length) {
        add(Severity.error, 'brackets', '$a$b في «$text»');
      }
    }
    if (RegExp(
      r'(?<![\p{L}\p{M}’-])(\p{L}{2,}) \1(?![\p{L}\p{M}’-])',
      unicode: true,
    ).hasMatch(plain)) {
      add(Severity.review, 'doubled-word', text);
    }
    if (foreign.hasMatch(plain.replaceAll(RegExp('[«“"][^»”"]*[»”"]'), ' '))) {
      add(Severity.review, 'other-language', text);
    }
    final missing = {for (final m in _marked.allMatches(source)) m[1]!}
        .difference({for (final m in _marked.allMatches(text)) m[1]!});
    if (missing.isNotEmpty) {
      add(Severity.review, 'german-dropped', 'ناقص $missing: «$text»');
    }
    // الجمل الطويلة برك: كلمة وحدة تنجم تكون نفسها في اللغتين.
    if (text.split(' ').length > 4 && text == other.lookup(key, source)) {
      add(Severity.review, 'same-as-other-language', text);
    }
  });
  return out;
}

/// روابط وكلمات تنجم تتبادل في نفس البلاصة.
const _synonyms = [
  {'weil', 'da', 'zumal'},
  {'obwohl', 'obgleich', 'obschon', 'wenngleich', 'auch wenn', 'selbst wenn'},
  {'trotzdem', 'dennoch', 'allerdings', 'gleichwohl', 'jedoch', 'aber'},
  {'deshalb', 'deswegen', 'daher', 'darum', 'folglich', 'somit', 'also'},
  {'wenn', 'falls', 'sofern', 'sobald', 'sooft'},
  {'bevor', 'ehe'},
  {'während', 'wohingegen', 'solange'},
  {'seit', 'seitdem'},
  {'wegen', 'aufgrund', 'infolge', 'angesichts', 'dank'},
  {'trotz', 'ungeachtet'},
  {'sodass', 'weshalb', 'weswegen'},
  {'als ob', 'als wenn'},
  {'laut', 'nach', 'gemäß', 'zufolge'},
  {'hingegen', 'dagegen', 'jedoch', 'aber'},
  {'außerdem', 'ferner', 'zudem', 'darüber hinaus'},
  {'ziemlich', 'recht', 'sehr', 'ganz'},
  {'vielleicht', 'wohl', 'vermutlich', 'wahrscheinlich'},
  {'mal', 'doch', 'eben', 'halt', 'ja', 'einfach'},
  {'an', 'auf', 'bei'},
  {'kann', 'darf', 'könnte', 'dürfte'},
  {'muss', 'soll', 'müsste', 'sollte'},
  {'nur', 'bloß', 'lediglich'},
];

/// يقعد يفرّق بين «Der» و«Die» في أوّل الجملة (`TypingExercise.normalize`
/// ينحّي الأداة).
String _norm(String s) => s
    .toLowerCase()
    .replaceAll(RegExp('[,.!?„“]'), '')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

/// جواب صحيح واحد في كل سؤال، بالعربية وبعد الترجمة.
List<Finding> auditAnswers(
  LevelDefinition level, {
  String language = 'ar',
  Set<String> knownSentences = const {},
}) {
  final out = <Finding>[];
  void options(
    String place,
    String key,
    String answer,
    List<String> distractors, {
    String? german,
  }) {
    void add(Severity s, String kind, String m) =>
        out.add(Finding(s, kind, place, '$language `$key`: $m'));
    final all = [answer, ...distractors];
    if (all.any((o) => o.trim().isEmpty)) {
      add(Severity.error, 'empty-option', '$all');
    }
    if (distractors.length < 2) {
      add(Severity.error, 'few-options', '$all');
    }
    if (all.map((o) => o.trim()).toSet().length != all.length) {
      add(Severity.error, 'same-option', '$all');
    } else if (all
            .map((o) => o.toLowerCase().replaceAll(RegExp(r'[.!?,]'), ''))
            .toSet()
            .length !=
        all.length) {
      // «Sie» و«sie»: ينجم يكون هذا هو السؤال، يتراجع.
      add(Severity.review, 'nearly-same-option', '$all');
    }
  }

  void exercise(String place, String key, Exercise e) {
    void add(Severity s, String kind, String m) =>
        out.add(Finding(s, kind, place, '$language `$key`: $m'));
    switch (e) {
      case MultipleChoiceExercise():
        if (e.prompt.trim().isEmpty) add(Severity.error, 'empty', 'بلا سؤال');
        options(place, key, e.answer, e.distractors);
      case FillBlankExercise():
        options(place, key, e.answer, e.distractors);
        // مرادف الجواب بين الخيارات الغالطة: ينجم يكون صحيح زادة.
        for (final group in _synonyms) {
          final a = e.answer.toLowerCase();
          final same = e.distractors.where(
            (d) => group.contains(d.toLowerCase()),
          );
          if (group.contains(a) && same.isNotEmpty) {
            add(
              Severity.review,
              'synonym-option',
              '«${e.answer}» و«${same.join('، ')}»: ${e.sentence}',
            );
          }
        }
        for (final d in e.distractors) {
          final s = _norm(e.sentence.replaceAll(FillBlankExercise.blank, d));
          if (knownSentences.contains(s)) {
            add(
              Severity.review,
              'second-answer',
              '«$d» تعطي جملة موجودة صحيحة في الكورس: ${e.sentence}',
            );
          }
        }
      case WordOrderExercise():
        if (e.words.length < 3) add(Severity.error, 'short', e.sentence);
        final bag = [...e.words]..sort();
        for (final a in e.alsoCorrect) {
          final other = a.split(' ')..sort();
          if (a == e.sentence || '$bag' != '$other') {
            add(Severity.error, 'other-order', 'موش نفس الكلمات: $a');
          }
        }
        if (e.words.any((w) => w.isEmpty)) {
          add(Severity.error, 'spaces', '«${e.sentence}»');
        }
      case TypingExercise():
        if (e.answer.trim().isEmpty) add(Severity.error, 'empty', 'بلا جواب');
      case ListeningExercise():
        options(place, key, e.answer, e.distractors);
        if (e.distractors.any((d) => _norm(d) == _norm(e.audio))) {
          add(Severity.error, 'second-answer', 'خيار غالط هو المسموع');
        }
    }
  }

  final l10n = lookupAppLocalizations(Locale(language));
  for (final l in level.lessons) {
    for (final (name, items) in [
      ('exercises', l.exercises),
      ('quiz', l.quiz),
      ('support', l.support),
      // المولّدة من الكلمات.
      ('vocabulary-practice', VocabularyExercises.practice(l, l10n)),
      ('vocabulary-quiz', VocabularyExercises.quiz(l, 0, l10n)),
    ]) {
      for (final (i, e) in items.indexed) {
        exercise(l.id, '$name/$i', e);
      }
    }
  }
  void examQuestion(String place, ExamQuestion q) {
    if (q is! ChoiceQuestion) return;
    if (q.answer < 0 || q.answer >= q.options.length) {
      out.add(Finding(Severity.error, 'no-answer', place, q.id));
      return;
    }
    options(place, q.id, q.options[q.answer], [
      for (final (i, o) in q.options.indexed)
        if (i != q.answer) o,
    ]);
  }

  for (final e in level.levelExams) {
    for (final s in e.sections) {
      for (final q in s.questions) {
        examQuestion(e.id, q);
      }
    }
  }
  for (final r in level.readings) {
    for (final (i, q) in r.questions.indexed) {
      if (q is! ReadingChoice) continue;
      if (q.answer < 0 || q.answer >= q.options.length) {
        out.add(Finding(Severity.error, 'no-answer', r.id, '$i'));
        continue;
      }
      options(r.id, '$i', q.options[q.answer], [
        for (final (j, o) in q.options.indexed)
          if (j != q.answer) o,
      ]);
    }
  }
  return out;
}

/// كلمتين في نفس الدرس بمعنى متقارب: سؤال «ما معنى…؟» ينجم يكون فيه جوابين.
List<Finding> auditMeanings(LevelDefinition level, String language) {
  final out = <Finding>[];
  Set<String> parts(String s) => {
    for (final p
        in s
            .toLowerCase()
            // «(homme)» و«(رسمي)»: توضيح، موش معنى.
            .replaceAll(RegExp(r'\([^)]*\)'), '')
            .split(RegExp('[,،;؛/]')))
      if (p.trim().length > 2) p.trim(),
  };
  for (final l in level.lessons) {
    for (var i = 0; i < l.words.length; i++) {
      for (var j = i + 1; j < l.words.length; j++) {
        final (a, b) = (l.words[i], l.words[j]);
        // المذكّر والمؤنّث: الأداة تفرّق.
        if (a.isNoun && b.isNoun && a.article != b.article) continue;
        final common = parts(a.meaning).intersection(parts(b.meaning));
        if (common.isEmpty) continue;
        out.add(
          Finding(
            Severity.review,
            'close-meaning',
            l.id,
            '$language `${a.key}` (${a.meaning}) / `${b.key}` (${b.meaning})',
          ),
        );
      }
    }
  }
  return out;
}

/// التكرار: نفس السؤال مرّتين في الدرس (غلطة)، ولا في درسين (مراجعة).
List<Finding> auditDuplicates(List<LevelDefinition> levels) {
  final out = <Finding>[];
  final seen = <String, (String, String)>{};
  final examples = <String, (String, String)>{};
  for (final level in levels) {
    for (final l in level.lessons) {
      for (final (name, items) in [
        ('exercises', l.exercises),
        ('quiz', l.quiz),
        ('support', l.support),
      ]) {
        for (final (i, e) in items.indexed) {
          final key = '$name/$i';
          final id = switch (e) {
            MultipleChoiceExercise() =>
              'mc|${e.prompt}|${e.german}|${e.answer}',
            FillBlankExercise() => 'fill|${e.sentence}|${e.answer}',
            WordOrderExercise() => 'order|${e.sentence}',
            TypingExercise() => 'type|${e.prompt}|${e.answer}',
            ListeningExercise() => 'listen|${e.audio}',
          };
          final before = seen[id];
          if (before != null) {
            out.add(
              Finding(
                before.$1 == l.id ? Severity.error : Severity.review,
                'duplicate-exercise',
                l.id,
                '`$key` = ${before.$1} `${before.$2}`: $id',
              ),
            );
          }
          seen[id] ??= (l.id, key);
        }
      }
      final titles = <String>{};
      for (final s in l.sections) {
        if (!titles.add(s.title)) {
          out.add(Finding(Severity.review, 'duplicate-section', l.id, s.title));
        }
      }
      for (final w in l.words) {
        final before = examples[w.example];
        if (before != null) {
          out.add(
            Finding(
              Severity.review,
              'duplicate-example',
              l.id,
              '${w.key} و${before.$2} (${before.$1}): ${w.example}',
            ),
          );
        }
        examples[w.example] ??= (l.id, w.key);
      }
    }
  }
  return out;
}

// ── الألمانية ───────────────────────────────────────────────────────────

final _token = RegExp(r'[A-Za-zÄÖÜäöüß]+(?:-[A-Za-zÄÖÜäöüß]+)*');

/// النهايات اللي تحدّد الجنس (قاعدة، والاستثناءات في [_suffixExceptions]).
const _suffixGender = {
  'ung': Article.die,
  'heit': Article.die,
  'keit': Article.die,
  'schaft': Article.die,
  'tion': Article.die,
  'sion': Article.die,
  'tät': Article.die,
  'enz': Article.die,
  'chen': Article.das,
  'lein': Article.das,
  'ismus': Article.der,
  'ling': Article.der,
};
const _suffixExceptions = {
  'Kuchen',
  'Rachen',
  'Knochen',
  'Drachen',
  'Sprung',
  'Schwung',
  'Recycling',
};

/// كلمات المستوى: الحرف الكبير، الأداة، الجمع، وحروف غريبة.
List<Finding> auditWords(LevelDefinition level) {
  final out = <Finding>[];
  final allowed = RegExp(r"^[A-Za-zÄÖÜäöüß0-9 ,.…()/!?'’\-]+$");
  for (final l in level.lessons) {
    for (final w in l.words) {
      void add(Severity s, String kind, String m) =>
          out.add(Finding(s, kind, l.id, '`${w.key}`: $m'));
      if (!allowed.hasMatch(w.german)) {
        add(Severity.error, 'letters', 'حرف غريب في ${w.german}');
      }
      if (w.german != w.german.trim() || w.german.contains('  ')) {
        add(Severity.error, 'spaces', 'فراغ زايد');
      }
      final capital = RegExp('^[A-ZÄÖÜ]');
      if (w.isNoun) {
        if (!capital.hasMatch(w.german)) {
          add(Severity.error, 'capital', 'اسم بحرف صغير');
        }
        if (w.plural case final p? when !capital.hasMatch(p)) {
          add(Severity.error, 'capital', 'الجمع بحرف صغير: $p');
        }
        final last = w.german.split(RegExp(r'[ -]')).last;
        for (final MapEntry(key: suffix, value: gender)
            in _suffixGender.entries) {
          if (!w.pluralOnly &&
              last.toLowerCase().endsWith(suffix) &&
              last.length > suffix.length + 2 &&
              !_suffixExceptions.any(
                (x) => last.toLowerCase().endsWith(x.toLowerCase()),
              ) &&
              w.article != gender) {
            add(
              Severity.error,
              'article',
              'النهاية -$suffix تاخو ${gender.name}',
            );
          }
        }
        if (RegExp('^(der|die|das) ').hasMatch(w.german)) {
          add(Severity.error, 'article', 'الأداة مكتوبة مرّتين');
        }
      } else if (RegExp('^(der|die|das|ein|eine) [A-ZÄÖÜ]')
          .hasMatch(w.german)) {
        add(Severity.review, 'article', 'اسم مكتوب بلا Word.noun');
      } else if (!w.german.contains(' ') && capital.hasMatch(w.german)) {
        add(Severity.review, 'capital', 'كلمة موش اسم بحرف كبير');
      }
      if (!_exampleUses(w)) {
        add(Severity.review, 'example', 'المثال ما فيهش الكلمة: ${w.example}');
      }
    }
  }
  return out;
}

String _fold(String s) => s
    .toLowerCase()
    .replaceAll('ä', 'a')
    .replaceAll('ö', 'o')
    .replaceAll('ü', 'u')
    .replaceAll('ß', 'ss');

final _separable = RegExp(
  '^(ab|an|auf|aus|bei|ein|her|hin|mit|nach|um|vor|zu|zusammen|be|er)'
  '(?=[a-z]{4})',
);

/// المثال فيه الكلمة (ولا جذرها: الأفعال تتصرّف).
bool _exampleUses(Word w) {
  final text = _fold(w.example).replaceAll(RegExp('[^a-z ]'), ' ');
  final parts = _fold(w.german)
      .replaceAll(RegExp('[^a-z ]'), ' ')
      .split(' ')
      .where((p) => p.length > 3)
      .toList();
  if (parts.isEmpty) return true;
  return parts.any((p) {
    // «abstürzen» ← «abgestürzt»، «stürzt … ab».
    final bare = w.isNoun ? p : p.replaceFirst(_separable, '');
    final stem = bare.replaceFirst(RegExp(r'(en|ern|eln|n|e)$'), '');
    // الأفعال القوية تبدّل الحركة: الحروف الأولى برك.
    final onset = RegExp('^[^aeiou]*').stringMatch(stem) ?? '';
    final root = stem.substring(0, stem.length < 5 ? stem.length : 4);
    return text.contains(root) ||
        !w.isNoun &&
            onset.isNotEmpty &&
            RegExp('(^| |ge|zu|be|er|ver)$onset[aeiou]').hasMatch(text);
  });
}

/// الاسم ← الأدوات اللي يعرفها الكورس (مفرد)، وصيغ الجمع.
class NounTable {
  NounTable(List<LevelDefinition> levels) {
    for (final level in levels) {
      for (final l in level.lessons) {
        for (final w in l.words) {
          if (!w.isNoun || w.german.contains(' ')) continue;
          if (w.pluralOnly) {
            plurals.add(w.german);
            continue;
          }
          (genders[w.german] ??= {}).add(w.article!);
          if (w.feminineToo) genders[w.german]!.add(Article.die);
          if (w.plural case final p?) {
            plurals.add(p);
            if (!p.endsWith('n') && !p.endsWith('s')) plurals.add('${p}n');
          }
        }
      }
    }
  }

  final genders = <String, Set<Article>>{};
  final plurals = <String>{};
}

/// الأدوات المقبولة لكل جنس في المفرد.
const _determiners = {
  Article.der: {'der', 'den', 'dem', 'des', 'ein', 'einen', 'einem', 'eines'},
  Article.die: {'die', 'der', 'eine', 'einer'},
  Article.das: {'das', 'dem', 'des', 'ein', 'einem', 'eines'},
};
const _contractions = {
  'zum': {Article.der, Article.das},
  'zur': {Article.die},
  'im': {Article.der, Article.das},
  'am': {Article.der, Article.das},
  'beim': {Article.der, Article.das},
  'vom': {Article.der, Article.das},
  'ins': {Article.das},
  'ans': {Article.das},
};

/// النصوص الألمانية: أداة ما تجيش مع الاسم اللي بعدها مباشرة، واسم من
/// الكورس مكتوب بحرف صغير بعد أداة.
List<Finding> auditGermanTexts(LevelDefinition level, NounTable nouns) {
  final out = <Finding>[];
  final all = {
    for (final a in _determiners.values) ...a,
    ..._contractions.keys,
  };
  final lower = {
    for (final n in [...nouns.genders.keys, ...nouns.plurals])
      n.toLowerCase(): n,
  };
  for (final line in germanLines(level)) {
    if (line.isWrong) continue;
    void add(Severity s, String kind, String m) =>
        out.add(Finding(s, kind, line.place, '`${line.key}`: $m'));
    final text = line.text;
    if (RegExp(' {2}').hasMatch(text)) add(Severity.error, 'spaces', text);
    if (RegExp(r' [,.!?;:](?! ?\S*\))|,(?=[A-Za-zÄÖÜäöü])').hasMatch(text) &&
        !text.contains('…')) {
      add(Severity.review, 'punctuation', text);
    }
    final tokens = _token.allMatches(text).toList();
    for (var i = 0; i + 1 < tokens.length; i++) {
      final det = tokens[i][0]!.toLowerCase();
      final next = tokens[i + 1][0]!;
      if (!all.contains(det)) continue;
      if (text.substring(tokens[i].end, tokens[i + 1].start) != ' ') continue;
      final known = nouns.genders[next];
      if (known != null) {
        final ok =
            known.any(
              (g) =>
                  (_determiners[g]!.contains(det)) ||
                  (_contractions[det]?.contains(g) ?? false),
            ) ||
            nouns.plurals.contains(next) && {'die', 'der', 'den'}.contains(det);
        if (!ok) {
          add(Severity.review, 'article-in-text', '«$det $next»: $text');
        }
      } else if (lower[next] case final noun? when next == next.toLowerCase()) {
        // «die essen»، «das ist»: فعل ولا صفة تشبه الاسم.
        final after = i + 2 < tokens.length ? tokens[i + 2][0]! : '';
        if (!RegExp('^[A-ZÄÖÜ]').hasMatch(after)) {
          add(
            Severity.review,
            'capital-in-text',
            '«$det $next» ($noun): $text',
          );
        }
      }
    }
  }
  return out;
}

/// الجمل الألمانية الصحيحة الكل في الكورس، مبسّطة، باش نشوفو كان خيار غالط
/// يعطي جملة صحيحة.
Set<String> knownSentences(List<LevelDefinition> levels) => {
  for (final level in levels)
    for (final line in germanLines(level))
      if (!line.isWrong) _norm(line.text),
};

/// الفحوصات الكل لمستوى واحد بالثلاث لغات (التكرار بين المستويات في
/// [auditDuplicates]).
List<Finding> auditLevel(
  LevelDefinition level, {
  required ContentTranslations french,
  required ContentTranslations english,
  required NounTable nouns,
  required Set<String> known,
}) => [
  ...auditStructure(level),
  ...auditAnswers(level, knownSentences: known),
  ...auditMeanings(level, 'ar'),
  for (final (language, own, other) in [
    (AppLanguage.french, french, english),
    (AppLanguage.english, english, french),
  ]) ...[
    ...auditTranslations(level, language, own, other),
    for (final translated in [
      ContentWalker((k, v) => own.lookup(k, v) ?? v).level(level),
    ]) ...[
      ...auditAnswers(translated, language: language.code),
      ...auditMeanings(translated, language.code),
    ],
  ],
  ...auditWords(level),
  ...auditGermanTexts(level, nouns),
];
