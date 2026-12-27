// كل تفسير يشرح القاعدة: ما يقولش «عبارة جاهزة» ولا «احفظها كما هي»، في
// الثلاث لغات. ونفس الشي في شرح الدروس.
import 'package:deutsch_master/content/content_strings.dart';
import 'package:deutsch_master/content/content_translations.dart';
import 'package:deutsch_master/data/course.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';

/// «جاهز» ولا «ثابت» مع اسم يصف العبارة نفسها.
final _readyMade = {
  'ar': RegExp(
    '(عبار|تعبير|تعابير|سؤال|أسئلة|جمل|صيغة|زوج|ثنائي|صفة)'
    r'[\u0600-\u06FF ]{0,25}(جاهز|ثابت)|احفظ(ها|ه|وها)? كما',
  ),
  'fr': RegExp(
    'toute?s? (faite|prête)|figée?|'
    '(expression|question|phrase|formule|paire|adjectif)s? fixe|'
    '(expression|paire)s? telles? quelles?',
    caseSensitive: false,
  ),
  'en': RegExp(
    'ready-made|(fixed|set) '
    '(phrase|expression|pair|question|sentence|adjective)|'
    'learn (it|them|the pair) as',
    caseSensitive: false,
  ),
};

/// شرح الدروس: الوصف «جاهز» برك (عنوان «تعابير ثابتة» معناه قواعد الاستثناء).
final _readyMadeSection = {
  'ar': RegExp('جاهز'),
  'fr': RegExp('toute?s? (faite|prête)', caseSensitive: false),
  'en': RegExp('ready-made', caseSensitive: false),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final source = courseStrings(Course.levels);

  test('الفحص يمسك العبارات الممنوعة', () {
    expect('[[im Bad]] (عبارة جاهزة).', matches(_readyMade['ar']!));
    expect('التعبير الثابت: [[zur Folge haben]].', matches(_readyMade['ar']!));
    expect('Une expression toute faite.', matches(_readyMade['fr']!));
    expect('A fixed phrase: [[auf dem Land]].', matches(_readyMade['en']!));
  });

  for (final lang in ['ar', 'fr', 'en']) {
    test('$lang: حتى تفسير ما يقول «عبارة جاهزة»', () async {
      final translations = lang == 'ar'
          ? null
          : await ContentTranslations.load(rootBundle, lang);
      var explanations = 0;
      final bad = <String>[];
      for (final MapEntry(:key, value: arabic) in source.entries) {
        final isExplanation = key.endsWith('/explanation');
        final isSection = key.contains('/sections/');
        if (!isExplanation && !isSection) continue;
        final text = translations == null
            ? arabic
            : translations.lookup(key, arabic);
        if (text == null) continue;
        if (isExplanation) explanations++;
        final banned = (isExplanation ? _readyMade : _readyMadeSection)[lang]!;
        if (banned.hasMatch(text)) bad.add('$key: $text');
      }
      expect(explanations, greaterThan(4000));
      expect(bad, isEmpty, reason: bad.join('\n'));
    });
  }
}
