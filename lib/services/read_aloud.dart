/// مقارنة اللي قالو الطالب (من التعرّف على الكلام) مع النص الأصلي: كل كلمة
/// في النص صحيحة، ولا غالطة (قال حاجة أخرى)، ولا ما قالهاش.
library;

enum ReadWordStatus {
  correct,
  wrong,
  missed,

  /// الطالب ما وصلهاش بعد (القراءة جملة بجملة): ما تتحسبش.
  pending,
}

/// كلمة من النص كيف تتعرض، مع حالتها. الرموز وحدها (`–`) ما تتحسبش.
class ReadWord {
  const ReadWord(this.text, this.status, {this.heard});

  /// الكلمة كيف هي في النص (بالترقيم).
  final String text;

  /// null للرموز اللي ما تتقراش.
  final ReadWordStatus? status;

  /// اللي سمعو التطبيق في بلاصتها كي تكون غالطة.
  final String? heard;

  bool get counts => status != null && status != ReadWordStatus.pending;
}

class ReadAloudResult {
  const ReadAloudResult({required this.words, required this.transcript});

  final List<ReadWord> words;

  /// اللي فهمو التطبيق من القراءة.
  final String transcript;

  int get total => words.where((w) => w.counts).length;

  int get correct =>
      words.where((w) => w.status == ReadWordStatus.correct).length;

  /// النسبة بالتقريب للأسفل، كيف بقية التطبيق.
  int get percent => total == 0 ? 0 : correct * 100 ~/ total;

  /// الكلمات الغالطة واللي ما تقالتش، بالترتيب.
  List<ReadWord> get mistakes => [
    for (final w in words)
      if (w.status == ReadWordStatus.wrong || w.status == ReadWordStatus.missed)
        w,
  ];
}

const _numbers = {
  'null': '0',
  'eins': '1',
  'zwei': '2',
  'drei': '3',
  'vier': '4',
  'fünf': '5',
  'sechs': '6',
  'sieben': '7',
  'acht': '8',
  'neun': '9',
  'zehn': '10',
  'elf': '11',
  'zwölf': '12',
  'dreizehn': '13',
  'vierzehn': '14',
  'fünfzehn': '15',
  'sechzehn': '16',
  'siebzehn': '17',
  'achtzehn': '18',
  'neunzehn': '19',
  'zwanzig': '20',
};

/// الكلمة للمقارنة: حروف صغيرة، بلا ترقيم، ß = ss، والأرقام الصغيرة
/// بالأرقام (التعرّف على الكلام يكتب مرّة «15» ومرّة «fünfzehn»).
String normalizeWord(String word) {
  final w = word
      .toLowerCase()
      .replaceAll('ß', 'ss')
      .replaceAll(RegExp(r'[^a-zäöü0-9]'), '');
  return _numbers[w] ?? w;
}

/// قريبة برشا (حرف واحد مختلف في كلمة طويلة): التعرّف على الكلام يغلط
/// أحياناً في النهايات، فما نحسبوهاش غلطة نطق.
bool _close(String a, String b) {
  if (a == b) return true;
  if (a.length < 6 || b.length < 6) return false;
  return _editDistance(a, b) <= 1;
}

int _editDistance(String a, String b) {
  var prev = List<int>.generate(b.length + 1, (j) => j);
  for (var i = 1; i <= a.length; i++) {
    final cur = List<int>.filled(b.length + 1, 0)..[0] = i;
    for (var j = 1; j <= b.length; j++) {
      final cost = a[i - 1] == b[j - 1] ? 0 : 1;
      cur[j] = [
        prev[j] + 1,
        cur[j - 1] + 1,
        prev[j - 1] + cost,
      ].reduce((x, y) => x < y ? x : y);
    }
    prev = cur;
  }
  return prev[b.length];
}

/// كلمات النص كيف تتعرض (مفصولة بالفراغات، بالترقيم).
List<String> readingTokens(String text) =>
    text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();

/// الكلمات المسموعة للمقارنة ([normalizeWord])، من غير الفارغة.
List<String> spokenWords(String spoken) =>
    readingTokens(spoken).map(normalizeWord).where((w) => w.isNotEmpty).toList();

/// محاذاة كلمات من النص ([WordAlignment.status] لكل وحدة) مع المسموع.
class WordAlignment {
  const WordAlignment(this.status, this.heard, this.used);

  /// correct ولا wrong (تقابلت مع كلمة مسموعة) ولا missed.
  final List<ReadWordStatus> status;

  /// المسموع في بلاصة الكلمة الغالطة.
  final List<String?> heard;

  /// قدّاش كلمة مسموعة (من الأوّل) تستعملت في المحاذاة.
  final int used;
}

/// يحاذي [target] (كلمات مسوّاة) مع [said] بأقل عدد تعديلات. كي يكون
/// [prefix]، [said] تنجم تكمّل بكلام بعد [target] (الجملة الجاية): الكلمات
/// المسموعة في الآخر ما تتحسبش زايدة.
WordAlignment alignWords(
  List<String> target,
  List<String> said, {
  bool prefix = false,
}) {
  final n = target.length;
  final m = said.length;
  // cost[i][j]: أقل تكلفة لمحاذاة أول i كلمة من النص مع أول j كلمة مسموعة.
  final cost = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
  for (var i = 0; i <= n; i++) {
    cost[i][0] = i;
  }
  for (var j = 0; j <= m; j++) {
    cost[0][j] = j;
  }
  for (var i = 1; i <= n; i++) {
    for (var j = 1; j <= m; j++) {
      final match = _close(target[i - 1], said[j - 1]);
      cost[i][j] = [
        cost[i - 1][j - 1] + (match ? 0 : 1),
        cost[i - 1][j] + 1, // كلمة ما تقالتش
        cost[i][j - 1] + 1, // كلمة زايدة
      ].reduce((x, y) => x < y ? x : y);
    }
  }

  // في [prefix]: أحسن طول من المسموع؛ كي يتساواو، الأطول (كلمة غالطة في
  // آخر الجملة تتحسب غالطة، موش «ما تقالتش» وكلمة زايدة).
  var end = m;
  if (prefix) {
    for (var j = m - 1; j >= 0; j--) {
      if (cost[n][j] < cost[n][end]) end = j;
    }
  }

  final status = List.filled(n, ReadWordStatus.missed);
  final heard = List<String?>.filled(n, null);
  var i = n;
  var j = end;
  while (i > 0) {
    if (j > 0) {
      final match = _close(target[i - 1], said[j - 1]);
      if (cost[i][j] == cost[i - 1][j - 1] + (match ? 0 : 1)) {
        status[i - 1] = match ? ReadWordStatus.correct : ReadWordStatus.wrong;
        if (!match) heard[i - 1] = said[j - 1];
        i--;
        j--;
        continue;
      }
      if (cost[i][j] == cost[i][j - 1] + 1) {
        j--;
        continue;
      }
    }
    status[i - 1] = ReadWordStatus.missed;
    i--;
  }
  return WordAlignment(status, heard, end);
}

/// يقارن [spoken] مع [target] كلمة بكلمة (محاذاة بأقل عدد تعديلات).
ReadAloudResult compareReading(String target, String spoken) {
  final shown = readingTokens(target);
  final keys = shown.map(normalizeWord).toList();
  final scored = [
    for (var i = 0; i < shown.length; i++)
      if (keys[i].isNotEmpty) i,
  ];
  final a = alignWords([for (final i in scored) keys[i]], spokenWords(spoken));
  final status = <int, ReadWordStatus>{};
  final heard = <int, String?>{};
  for (var k = 0; k < scored.length; k++) {
    status[scored[k]] = a.status[k];
    heard[scored[k]] = a.heard[k];
  }
  return ReadAloudResult(
    transcript: spoken.trim(),
    words: [
      for (var k = 0; k < shown.length; k++)
        ReadWord(shown[k], status[k], heard: heard[k]),
    ],
  );
}
