// سياسة الخصوصية: privacy_policy.md هو المصدر الوحيد في كل مجلّد، ومنو
// تتولّد صفحة الويب والنسخة النصية (Google Sites)، بالثلاث لغات.
import 'dart:convert';

/// نسخة الحسابات، والنسخة الأولى للمجرّبين (بلا حسابات).
const privacyFolders = ['docs/play_store', 'docs/play_store/first_version'];

String privacySource(String folder) => '$folder/privacy_policy.md';
String privacyHtml(String folder) => '$folder/privacy.html';
String privacyText(String folder) => '$folder/privacy_for_sites.txt';

const _languages = [('ar', 'العربية'), ('fr', 'Français'), ('en', 'English')];

/// نصّ كل لغة، بلا ملاحظات الفريق (الأسطر اللي تبدا بـ«>»).
List<List<String>> _parts(String markdown) => [
  for (final part in markdown.replaceAll('\r\n', '\n').split('\n---\n'))
    [
      for (final line in part.split('\n'))
        if (line.trim().isNotEmpty && !line.startsWith('>')) line.trim(),
    ],
];

/// عدد الأقسام والنقاط في كل لغة: لازم يكونو نفسهم.
List<(int, int)> privacyShape(String markdown) => [
  for (final lines in _parts(markdown))
    (
      lines.where((l) => l.startsWith('## ')).length,
      lines.where((l) => l.startsWith('- ')).length,
    ),
];

/// بريد التواصل المكتوب في نسخة موجودة: ما يضيعش كي نعاودو نولّدو.
String privacyContact(String text) =>
    RegExp(r'[\w.+-]+@[\w-]+\.[\w.]+').firstMatch(text)?.group(0) ?? '';

String buildPrivacyText(String markdown, {required String contact}) {
  final out = StringBuffer();
  for (final (i, lines) in _parts(markdown).indexed) {
    if (i > 0) out.write('\n────────────\n\n');
    for (final (n, line) in lines.indexed) {
      final item = line.startsWith('- ');
      if (n > 0 && !(item && lines[n - 1].startsWith('- '))) out.write('\n');
      final text = line
          .replaceFirst(RegExp('^(#+|-) '), item ? '• ' : '')
          .replaceAll('**', '');
      final last = n == lines.length - 1;
      out.writeln(last && contact.isNotEmpty ? _signed(text, contact) : text);
    }
  }
  return '$out';
}

String _signed(String text, String contact) =>
    text.contains(contact) ? text : '$text $contact';

String buildPrivacyHtml(String markdown) {
  final out = StringBuffer(_head);
  for (final (i, lines) in _parts(markdown).indexed) {
    final (code, _) = _languages[i];
    final dir = code == 'ar' ? 'rtl' : 'ltr';
    out.writeln('  <section id="$code" lang="$code" dir="$dir">');
    var list = false;
    for (final (n, line) in lines.indexed) {
      final item = line.startsWith('- ');
      if (item != list) out.writeln(item ? '    <ul>' : '    </ul>');
      list = item;
      final text = _inline(
        line.replaceFirst(RegExp('^(#+|-) '), ''),
        isolate: code == 'ar',
      );
      if (item) {
        out.writeln('      <li>$text</li>');
      } else if (line.startsWith('# ')) {
        out.writeln('    <h1>$text</h1>');
      } else if (line.startsWith('## ')) {
        out.writeln('    <h2>$text</h2>');
      } else if (n == 1) {
        final links = [
          for (final (other, name) in _languages)
            if (other != code) '<a href="#$other" lang="$other">$name</a>',
        ];
        out.writeln('    <p class="updated">$text · ${links.join(' · ')}</p>');
      } else {
        out.writeln('    <p>$text</p>');
      }
    }
    if (list) out.writeln('    </ul>');
    out.writeln('  </section>');
  }
  out.write('</main>\n</body>\n</html>\n');
  return '$out';
}

/// في العربي، الكلمات اللاتينية معزولة باش الترقيم ما يتقلبش.
String _inline(String text, {required bool isolate}) {
  final escaped = const HtmlEscape(HtmlEscapeMode.element)
      .convert(text)
      .replaceAllMapped(
        RegExp(r'\*\*(.+?)\*\*'),
        (m) => '<strong>${m[1]}</strong>',
      );
  if (!isolate) return escaped;
  return escaped.replaceAllMapped(
    RegExp(r'(<[^>]+>)|([A-Za-z][\w.@+-]*(?: [A-Za-z][\w.@+-]*)*)'),
    (m) => m[1] ?? '<span class="latin">${m[2]}</span>',
  );
}

const _head = '''
<!DOCTYPE html>
<!-- يتولّد من privacy_policy.md: flutter test tool/privacy_page_test.dart -->
<html lang="ar" dir="rtl">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>سياسة الخصوصية - Deutsch Master</title>
<style>
  body {
    margin: 0;
    background: #F7F7F7;
    color: #0B0B0B;
    font-family: Tajawal, "Segoe UI", Tahoma, Arial, sans-serif;
    line-height: 1.8;
  }
  main {
    max-width: 760px;
    margin: 0 auto;
    padding: 32px 20px 48px;
    background: #FFFFFF;
  }
  .flag { display: flex; height: 6px; }
  .flag span { flex: 1; }
  h1 { font-size: 1.6rem; margin: 0 0 4px; }
  h2 {
    font-size: 1.2rem;
    margin: 28px 0 8px;
    padding-inline-start: 10px;
    border-inline-start: 4px solid #DD0000;
  }
  a { color: #DD0000; }
  .updated { color: #6B6B6B; margin: 0 0 20px; }
  .latin { direction: ltr; unicode-bidi: isolate; }
  ul { padding-inline-start: 22px; }
  li { margin-bottom: 6px; }
  section + section {
    margin-top: 48px;
    padding-top: 24px;
    border-top: 1px solid #E5E5E5;
  }
</style>
</head>
<body>
<div class="flag" aria-hidden="true"><span style="background:#0B0B0B"></span><span style="background:#DD0000"></span><span style="background:#FFC400"></span></div>
<main>
''';
