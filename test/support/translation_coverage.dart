// تغطية الترجمة: قدّاش من نص الطالب بلغة الشرح، لكل مستوى ولكل قسم، محسوبة
// من المحتوى نفسو (Course والقوائم) ومن الملفات (assets/content، ARB، iOS).
//
// يستعملها tool/translation_coverage_test.dart (التقرير) و
// test/translation_coverage_test.dart (ما ترجعش ناقصة).
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_localizer.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/content/content_walker.dart';
import 'package:deutsch_master/data/challenge_catalog.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/placement_bank.dart';
import 'package:deutsch_master/data/writing_catalog.dart';
import 'package:deutsch_master/l10n/generated/app_localizations.dart';
import 'package:deutsch_master/models/app_language.dart';
import 'package:deutsch_master/models/challenge.dart';
import 'package:deutsch_master/models/exam.dart';
import 'package:deutsch_master/models/exercise.dart';
import 'package:deutsch_master/models/placement.dart';

/// أقسام المحتوى اللي تتقسم على المستويات، بترتيب التقرير.
enum LevelPart {
  lessons('الدروس (الشرح والأمثلة)'),
  exercises('التمارين والدعم'),
  quizzes('اختبارات الدروس'),
  levelExams('الامتحانات الشاملة'),
  placement('اختبار تحديد المستوى'),
  goethe('امتحانات Goethe'),
  vocabulary('المفردات'),
  conversation('المحادثة'),
  reading('القراءة'),
  writing('الكتابة'),
  listening('الاستماع'),
  challenge('التحدّي'),
  battles('المعارك');

  const LevelPart(this.label);
  final String label;
}

/// نصوص التطبيق اللي موش مربوطة بمستوى (ARB وملفات النظام).
enum AppPart {
  notifications('الإشعارات والتذكيرات'),
  subscription('شاشة الاشتراك'),
  battles('شاشات المعارك'),
  challenge('شاشات التحدّي'),
  conversation('شاشات المحادثة'),
  reading('شاشات القراءة'),
  writing('شاشات الكتابة'),
  listening('شاشات الاستماع'),
  exams('شاشات الامتحانات'),
  placement('شاشات تحديد المستوى'),
  vocabulary('قوالب تمارين المفردات'),
  rest('بقيّة الواجهة'),
  native('نصوص النظام (iOS وشاشة البداية)');

  const AppPart(this.label);
  final String label;
}

/// كل نص مرّة وحدة: [total] نصوص، و[missing] الناقص لكل لغة.
class Coverage {
  int total = 0;
  final missing = {for (final l in AppLanguage.values) l: <String>[]};

  int done(AppLanguage l) => total - missing[l]!.length;

  void add(String key, bool Function(AppLanguage l) translated) {
    total++;
    for (final l in AppLanguage.values) {
      if (!translated(l)) missing[l]!.add(key);
    }
  }
}

final _arabicLetter = RegExp('[\u0600-\u06FF]');

/// نص للطالب بلغة [l]: موجود، وبلا حروف عربية ولا سهم عربي كان اللغة موش
/// العربية.
bool isInLanguage(AppLanguage l, String? text) =>
    text != null &&
    text.trim().isNotEmpty &&
    (l == AppLanguage.arabic || !isSourceText(text));

class TranslationCoverage {
  TranslationCoverage._();

  final byLevel = <String, Map<LevelPart, Coverage>>{};
  final app = {for (final p in AppPart.values) p: Coverage()};

  /// حقول بلا نص عربي: ألماني ولا معادلة («für + Akkusativ»)، نفسها في كل لغة.
  int neutral = 0;

  /// الامتحانات التدريبية الجاهزة بصيغة Goethe لكل مستوى.
  final goetheReady = <String, int>{};

  Iterable<(String, Coverage)> get all sync* {
    for (final MapEntry(key: level, value: parts) in byLevel.entries) {
      for (final MapEntry(key: part, value: c) in parts.entries) {
        yield ('$level · ${part.label}', c);
      }
    }
    for (final MapEntry(key: part, value: c) in app.entries) {
      yield (part.label, c);
    }
  }

  static TranslationCoverage compute() {
    final out = TranslationCoverage._();
    final translations = {
      for (final l in AppLanguage.values)
        if (l != AppLanguage.arabic) l: _readFolder(l),
    };

    Coverage cell(String level, LevelPart part) =>
        (out.byLevel[level] ??= {})[part] ??= Coverage();

    /// يمرّ على [visit] ويحطّ كل نص في الخانة اللي يعطيها [part] من مفتاحو.
    void walk(
      String level,
      LevelPart Function(String key) part,
      void Function(ContentWalker w) visit,
    ) => visit(
      ContentWalker((key, text) {
        cell(level, part(key)).add(
          key,
          (l) => isInLanguage(
            l,
            l == AppLanguage.arabic ? text : translations[l]!.lookup(key, text),
          ),
        );
        return text;
      }, onSkipped: (_, _) => out.neutral++),
    );

    LevelPart lessonPart(String key) {
      if (key.startsWith('word/')) return LevelPart.vocabulary;
      return switch (key.split('/')[1]) {
        'exercises' || 'support' => LevelPart.exercises,
        'quiz' => LevelPart.quizzes,
        _ => LevelPart.lessons,
      };
    }

    for (final level in Course.levels) {
      final code = level.code;
      walk(code, (_) => LevelPart.lessons, (w) {
        w.text('level/$code/title', level.title);
        w.text('level/$code/description', level.description);
      });
      walk(code, lessonPart, (w) => level.lessons.forEach(w.lesson));
      walk(
        code,
        (_) => LevelPart.levelExams,
        (w) => level.levelExams.forEach(w.levelExam),
      );
      walk(
        code,
        (_) => LevelPart.reading,
        (w) => level.readings.forEach(w.reading),
      );
      final goethe = [
        for (final e in ExamCatalog.all)
          if (e.levelCode == code && e.format == ExamFormat.goethe) e,
      ];
      out.goetheReady[code] = goethe.length;
      walk(code, (_) => LevelPart.goethe, (w) => goethe.forEach(w.exam));
      walk(code, (_) => LevelPart.writing, (w) {
        for (final p in WritingCatalog.all.where((p) => p.levelCode == code)) {
          w.writingPart(p, units: [for (final u in p.units) w.writingUnit(u)]);
        }
      });
      walk(
        code,
        (_) => LevelPart.listening,
        (w) => ListeningCatalog.all
            .where((u) => u.levelCode == code)
            .forEach(w.listeningUnit),
      );
    }
    // الموضوع القديم فيه A1–B2 مع بعضهم: عنوانو يتحسب في أوّل مستوى فيه.
    for (final t in ConversationCatalog.all) {
      walk(
        t.units.first.levelCode,
        (_) => LevelPart.conversation,
        (w) => w.text('${t.id}/title', t.title),
      );
      final byKey = <String, String>{
        for (final u in t.units)
          '${t.id}/${u.levelCode.toLowerCase()}/': u.levelCode,
      };
      final strings = <String, String>{};
      ContentWalker((k, v) => strings[k] = v).conversation(t);
      for (final MapEntry(:key, :value) in strings.entries) {
        for (final MapEntry(key: prefix, value: code) in byKey.entries) {
          if (!key.startsWith(prefix)) continue;
          walk(code, (_) => LevelPart.conversation, (w) => w.text(key, value));
        }
      }
    }

    // تحديد المستوى والتحدّي يتولّدو: نقيسو الأسئلة النهائية كيف يشوفها
    // الطالب، بعد الترجمة، موش الملفات.
    final l10n = {
      for (final l in AppLanguage.values) l: lookupAppLocalizations(l.locale),
    };
    final levels = {
      for (final l in AppLanguage.values)
        l: l == AppLanguage.arabic
            ? Course.levels
            : ContentLocalizer(translations[l]!).localize(Course.levels).levels,
    };
    final banks = {
      for (final l in AppLanguage.values)
        l: {
          for (final item in placementBank(l10n[l]!, levels[l]!))
            item.id: _placementTexts(item),
        },
    };
    for (final item in placementBank(l10n[AppLanguage.arabic]!)) {
      _generated(cell(item.levelCode, LevelPart.placement), item.id, {
        for (final l in AppLanguage.values) l: banks[l]![item.id]!,
      });
    }
    for (final set in ChallengeCatalog.all) {
      final questions = {
        for (final l in AppLanguage.values)
          l: ChallengeCatalog.questions(set, levels[l]!, l10n[l]!),
      };
      for (var i = 0; i < questions[AppLanguage.arabic]!.length; i++) {
        final texts = {
          for (final l in AppLanguage.values)
            l: _challengeTexts(questions[l]![i]),
        };
        final key = '${set.id}/${questions[AppLanguage.arabic]![i].key}';
        // المعارك تلعب نفس المجموعات.
        for (final part in [LevelPart.challenge, LevelPart.battles]) {
          _generated(cell(set.levelCode, part), key, texts);
        }
      }
    }

    out
      .._addArb()
      .._addNative();
    return out;
  }

  void _addArb() {
    final arb = {
      for (final l in AppLanguage.values)
        l: (jsonDecode(
          File('lib/l10n/arb/app_${l.code}.arb').readAsStringSync(),
        ) as Map).cast<String, Object?>(),
    };
    for (final key in arb[AppLanguage.arabic]!.keys) {
      if (key.startsWith('@')) continue;
      app[_arbPart(key)]!.add(
        key,
        (l) => isInLanguage(l, arb[l]![key] as String?),
      );
    }
  }

  void _addNative() {
    final cell = app[AppPart.native]!;
    final strings = {
      for (final l in AppLanguage.values)
        l: {
          for (final m in RegExp(
            r'"(\w+)" = "(.+)";',
          ).allMatches(_read('ios/Runner/${l.code}.lproj/InfoPlist.strings')))
            m[1]!: m[2]!,
        },
    };
    // كل إذن مكتوب في Info.plist لازم يكون بكل لغة.
    for (final m in RegExp(
      r'<key>(\w+UsageDescription)</key>',
    ).allMatches(_read('ios/Runner/Info.plist'))) {
      cell.add('iOS ${m[1]}', (l) => isInLanguage(l, strings[l]![m[1]]));
    }
    final swift = _read('ios/Runner/AppDelegate.swift');
    cell.add(
      'iOS ScreenRecordingText',
      (l) => l == AppLanguage.arabic
          ? _arabicLetter.hasMatch(swift)
          : swift.contains('case "${l.code}"'),
    );
    // صورة شاشة البداية وحدة لكل اللغات: لازم تكون بلا نص عربي.
    final splash = RegExp(r"const levelsParts = \[\('(.+?)'")
        .firstMatch(_read('tool/brand_assets_test.dart'))![1]!;
    cell.add('شاشة البداية: «$splash»', (l) => isInLanguage(l, splash));
  }

  static String _read(String path) {
    final f = File(path);
    return f.existsSync() ? f.readAsStringSync() : '';
  }
}

ContentTranslations _readFolder(AppLanguage l) => ContentTranslations.parse([
  for (final f in Directory(
    ContentTranslations.folder(l.code),
  ).listSync().whereType<File>())
    if (f.path.endsWith('.json')) f.readAsStringSync(),
]);

/// نصوص سؤال مولّد: كل حقل فيه عربي في الأصل لازم يكون مترجم في كل لغة.
void _generated(
  Coverage cell,
  String key,
  Map<AppLanguage, Map<String, String>> texts,
) {
  for (final MapEntry(key: field, value: text)
      in texts[AppLanguage.arabic]!.entries) {
    if (!isSourceText(text)) continue;
    cell.add('$key/$field', (l) => isInLanguage(l, texts[l]![field]));
  }
}

Map<String, String> _placementTexts(PlacementItem i) => {
  'instruction': i.instruction,
  'prompt': i.prompt,
  for (final (n, o) in i.options.indexed) 'options/$n': o,
};

Map<String, String> _challengeTexts(ChallengeQuestion q) => {
  ...switch (q.exercise) {
    MultipleChoiceExercise(:final prompt) => {'prompt': prompt},
    FillBlankExercise(:final translation) => {'translation': translation},
    _ => const <String, String>{},
  },
  'explanation': ?q.exercise.explanation,
  for (final (n, o) in q.options.indexed) 'options/$n': o,
};

AppPart _arbPart(String key) {
  const prefixes = {
    AppPart.notifications: ['reminder', 'notifications', 'waiting'],
    AppPart.subscription: ['plus'],
    AppPart.battles: ['battle'],
    AppPart.challenge: ['challenge'],
    AppPart.conversation: ['conversation'],
    AppPart.reading: ['reading', 'readAloud'],
    AppPart.writing: ['writing'],
    AppPart.listening: ['listening'],
    AppPart.exams: ['exam', 'practice', 'levelExam', 'guidance', 'section'],
    AppPart.placement: ['placement'],
    AppPart.vocabulary: ['vocab'],
  };
  for (final MapEntry(key: part, value: starts) in prefixes.entries) {
    if (starts.any(key.startsWith)) return part;
  }
  return AppPart.rest;
}
