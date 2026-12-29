// مراجعة العربية: كل نص يشوفو الطالب لازم يكون بالفصحى البسيطة، بلا دارجة.
//
// يستعملها tool/arabic_review_test.dart (التقرير) و
// test/arabic_review_test.dart (ما ترجعش الدارجة).
import 'dart:convert';
import 'dart:io';

import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/data/conversation_catalog.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:deutsch_master/data/exams/exam_catalog.dart';
import 'package:deutsch_master/data/listening_catalog.dart';
import 'package:deutsch_master/data/writing_catalog.dart';

/// كلمات دارجة ما عندهاش معنى في الفصحى. تتقارن بلا تشكيل، ومعاها السوابق
/// (و، ف، ب، ل، ك، ال). الكلمات اللي عندها معنى فصيح («حاجة»، «كمان») موش هنا.
final dialectWords = {
  // تونس
  ...'باش برشا توا توه شنوة شنوا شنية شنيا فماش ثمة ماهوش ماهيش موش مش مانيش '
          'يزي  كيفاش علاش وقتاش قداش باهي باهية وين منين اللي إللي متاع '
          'متاعو متاعها متاعك متاعي هاذا هاذي هاذاك هاذيك هذاكا هكا هكاك هكة '
          'زادة زعلان زعلانة كنبة أحلى نهارو بلاصة بلاصتو ينجم تنجم  ننجم ينجمو غدوة لهنا هوني غادي '
          'شوية زوز كيما  عندو عندهاش عندوش فيهش معاه معاها معاهم بيه بيها '
          'ليه ليها ياخو ياخذ تاخذ ناخذ خذا خذاو يلزمو كملت تتنحى يتنحى حويج '
          'حوايج فيسع بالحق لوطا بكري ماكش ماكانش كانش  هاهو راهو راك '
          'نورمال  صحيت قراية  برا جاوب شوف   خلي حط '
          'نحكيو نقراو نكتبو نعملو يعملو يكتبو يقولو يمشيو  يلقاو كهو '
          'مريقل  كرهبة تفرهيد'
      .split(' '),
  // الجزائر والمغرب
  ...'بزاف واش دابا ديال ديالك كاين كاينة ماكاينش مزيان بصح راه غادية علاه'
      .split(' '),
  // مصر
  ...'عايز عاوز عايزة عاوزة مفيش مافيش ازاي إزاي كده كدا النهارده النهاردة '
          'دلوقتي بتاع بتاعك بتاعة احنا إحنا انتي إنتي انتو إنتو ايه إيه أيوه '
          'ايوه عشان علشان بعدين بكره'
      .split(' '),
  // الشام والخليج
  ...'شو ليش هلق هلأ هيك منيح كتير بدي بدك بدو بدنا لسا لسه هون هاي شلون ايش '
          ' أيش وايد  ابي أبغى ابغى'
      .split(' '),
}..remove('');

/// تراكيب دارجة موش كلمة وحدة.
final dialectPatterns = {
  // النفي «ما … ش»: ما فماش، ما يعرفش.
  // (الأفعال اللي آخرها ش أصلي: «ما نتناقش»، ما تتحسبش.)
  'ما …ش': RegExp(
    '(?<![\u0621-\u064A])ما (?!\\S*(?:ناقش|عيش|عاش|عش|دهش|فتش|خدش|غش|عطش))'
    '[\u0621-\u064A]+ش(?![\u0621-\u064A])',
  ),
  // «برك الماء» و«منذ ذلك الحين» فصيحة.
  'برك': RegExp('(?<![\u0621-\u064A])برك(?![\u0621-\u064A]| الماء| ماء)'),
  'الحين': RegExp('(?<!ذلك )(?<![\u0621-\u064A])الحين(?![\u0621-\u064A])'),
  'يعطيك الصحة': RegExp('يعطيك (الصح|العافي)'),
  'فمّا': RegExp('(?<![\u0621-\u064A])فمّا'),
  'على خاطر': RegExp('على خاطر'),
};

final _marks = RegExp('[\u064B-\u0652\u0670\u0640]');
final _run = RegExp('[\u0621-\u064A]+');

/// كلمات النص العربية، بلا تشكيل.
Iterable<String> arabicWords(String text) =>
    _run.allMatches(text.replaceAll(_marks, '')).map((m) => m[0]!);

/// الكلمات الدارجة في [text]، فارغة كان النص بالفصحى.
List<String> dialectIn(String text) => [
  for (final w in arabicWords(text))
    if (_isDialect(w)) w,
  for (final MapEntry(key: name, value: pattern) in dialectPatterns.entries)
    if (pattern.hasMatch(text.replaceAll(_marks, '')) || pattern.hasMatch(text))
      name,
];

bool _isDialect(String word) {
  if (dialectWords.contains(word)) return true;
  // سابقة وحدة ولا أكثر، والباقي دارجة.
  for (final prefix in ['و', 'ف', 'ال', 'وال', 'لل']) {
    if (word.startsWith(prefix) &&
        dialectWords.contains(word.substring(prefix.length))) {
      return true;
    }
  }
  return false;
}

/// كتابة نطق («إيش» = ich، «إيه» = الحرف E): أصوات ألمانية بحروف عربية،
/// موش كلام عربي.
bool isPronunciation(String key, String text) =>
    key.endsWith('/hint') || (key.startsWith('a0-01-') && text.length <= 5);

/// النصوص اللي فيها دارجة: المصدر ← (المفتاح ← الكلمات).
Map<String, Map<String, List<String>>> findDialect(
  Map<String, Map<String, String>> texts,
) => {
  for (final MapEntry(key: source, value: entries) in texts.entries)
    source: {
      for (final MapEntry(:key, value: text) in entries.entries)
        if (!isPronunciation(key, text) && dialectIn(text).isNotEmpty)
          key: dialectIn(text),
    },
};

/// النصوص العربية الكل، مقسومة بالمصدر: المصدر ← (المفتاح ← النص).
Map<String, Map<String, String>> arabicTexts() {
  final content = courseStrings(
    Course.levels,
    practiceExams: ExamCatalog.all,
    conversations: ConversationCatalog.all,
    writing: WritingCatalog.all,
    listening: ListeningCatalog.all,
  );
  final out = <String, Map<String, String>>{};
  void add(String source, String key, String text) =>
      (out[source] ??= {})[key] = text;

  for (final MapEntry(:key, value: text) in content.entries) {
    add(_contentSource(key), key, text);
  }
  final arb = (jsonDecode(
    File('lib/l10n/arb/app_ar.arb').readAsStringSync(),
  ) as Map).cast<String, Object?>();
  for (final MapEntry(:key, value: text) in arb.entries) {
    if (key.startsWith('@') || text is! String) continue;
    add(_uiSource(key), key, text);
  }
  // نصوص عربية مكتوبة في الكود مباشرة (برّا المحتوى وARB).
  for (final f in Directory('lib').listSync(recursive: true)) {
    final path = f.path.replaceAll(r'\', '/');
    if (f is! File || !path.endsWith('.dart')) continue;
    if (path.contains('/l10n/generated/')) continue;
    if (_contentDirs.any(path.startsWith)) continue;
    for (final (i, line) in f.readAsLinesSync().indexed) {
      if (line.trimLeft().startsWith('//')) continue;
      for (final m in _literal.allMatches(line)) {
        if (_run.hasMatch(m[0]!)) add('نصوص في الكود', '$path:${i + 1}', m[0]!);
      }
    }
  }
  // ملفات النظام وبطاقة المتجر.
  for (final (source, dir) in [
    ('ملفات النظام (Android وiOS)', 'android/app/src'),
    ('ملفات النظام (Android وiOS)', 'ios/Runner'),
    ('رسائل الخادم', 'functions/src'),
    ('بطاقة المتجر والخصوصية', 'docs/play_store'),
  ]) {
    for (final f in Directory(dir).listSync(recursive: true)) {
      if (f is! File || !_textFile.hasMatch(f.path)) continue;
      final code =
          f.path.endsWith('.ts') ||
          f.path.endsWith('.kt') ||
          f.path.endsWith('.swift');
      final text = f.readAsStringSync().replaceAll(_comments, '');
      for (final (i, line) in text.split('\n').indexed) {
        if (code && line.trimLeft().startsWith(RegExp(r'//|\*|/\*'))) continue;
        final shown = code ? line.split(' // ').first : line;
        if (_run.hasMatch(shown)) {
          add(source, '${f.path.replaceAll(r'\', '/')}:${i + 1}', shown.trim());
        }
      }
    }
  }
  return out;
}

final _comments = RegExp(r'<!--[\s\S]*?-->');
final _textFile = RegExp(r'\.(xml|plist|strings|kt|swift|ts|md|html|txt)$');
final _literal = RegExp('"(?:[^"\\\\\n]|\\\\.)*"|\'(?:[^\'\\\\\n]|\\\\.)*\'');

/// يتجمعو من `courseStrings` (`test/content_strings_test.dart` يتثبّت).
const _contentDirs = [
  'lib/data/lessons/',
  'lib/data/words/',
  'lib/data/readings/',
  'lib/data/exams/',
  'lib/data/conversations/',
  'lib/data/writing/',
  'lib/data/listening/',
  'lib/data/course.dart',
];

String _contentSource(String key) {
  if (key.startsWith('word/')) return 'المفردات (المعنى والمثال)';
  if (key.startsWith('conv-')) return 'المحادثة';
  if (key.startsWith('hoeren-')) return 'الاستماع';
  if (key.startsWith('schreiben-')) return 'الكتابة';
  if (key.contains('-exam') || key.startsWith('goethe-')) return 'الامتحانات';
  if (key.contains('-reading-')) return 'القراءة';
  if (key.startsWith('level/')) return 'أسماء المستويات';
  if (key.endsWith('/explanation')) return 'تفاسير التمارين والاختبارات';
  if (RegExp('/(exercises|quiz|support)/').hasMatch(key)) {
    return 'أسئلة التمارين والاختبارات';
  }
  return 'شرح الدروس وأمثلتها';
}

String _uiSource(String key) {
  if (key.startsWith('dev')) return 'شاشات المطوّر';
  if (key.startsWith('cheer')) return 'جمل التشجيع';
  if (key.startsWith('journey')) return 'الرحلة والاحتفال';
  if (RegExp('^(reminder|notification)').hasMatch(key)) {
    return 'الإشعارات والتذكيرات';
  }
  return 'الواجهة والرسائل';
}
