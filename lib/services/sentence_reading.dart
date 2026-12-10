/// القراءة بالصوت جملة بجملة: الجملة الحالية تتلوّن، وكي تتسمع نتعدّاو
/// وحدنا للجملة الجاية. كل جلسة تتحاذى مع النص الكل اللي باقي (موش مع
/// الجملة الحالية برك)، فالطالب اللي قرا قدّام تتحسبلو كلماتو في جملها.
/// كي يوقف التسجيل وسط جملة، نكمّلو من أوّل كلمة ما تسمعتش، والكلمات اللي
/// ما وصلهاش الطالب ما تتحسبش.
///
/// الكلمات في أوّل جلسة اللي ما تسمعتش (الميكروفون مازال يتعاود يبدا)
/// ما تتحسبش ناقصة: الطالب يعاودها مرّة قبل النتيجة.
library;

import 'read_aloud.dart';

/// جملة من النص: الكلمات من [start] لـ[end] (موش داخلة) في [readingTokens].
class ReadingSentence {
  const ReadingSentence(this.start, this.end);

  final int start;
  final int end;

  bool contains(int token) => token >= start && token < end;

  @override
  String toString() => 'ReadingSentence($start, $end)';
}

const _months = {
  'januar', 'februar', 'märz', 'april', 'mai', 'juni', 'juli', 'august', //
  'september', 'oktober', 'november', 'dezember',
};

/// اختصارات تخلص بنقطة وموش آخر جملة («Frau Dr. Wolf»).
const _abbreviations = {
  'dr.', 'nr.', 'prof.', 'st.', 'hr.', 'fr.', 'z.', 'u.', 'd.', 'bzw.', //
  'ca.', 'vgl.', 'evtl.', 'ggf.',
};

final _sentenceEnd = RegExp('[.!?…]["“”„»«’\')]*\$');
final _ordinal = RegExp(r'^\d+\.$');
final _lowerStart = RegExp('^[„“"«»–(]*[a-zäöüß]');

/// أوّل كلمة تتقرا من [from] (من غير الشرطات وحدها).
String _nextReadable(List<String> tokens, int from) {
  for (var i = from; i < tokens.length; i++) {
    if (normalizeWord(tokens[i]).isNotEmpty) return tokens[i];
  }
  return '';
}

/// يقسم [tokens] لجمل: الجملة تخلص بـ . ! ? … (ولا بعدهم علامة تنصيص)
/// كي اللي بعدها تبدا بحرف كبير، موش بعد اختصار ولا بعد تاريخ
/// («3. März»). جملة ما فيهاش حتى كلمة تتقرا تتلصق باللي قبلها.
List<ReadingSentence> splitSentences(List<String> tokens) {
  final sentences = <ReadingSentence>[];
  var start = 0;
  for (var i = 0; i < tokens.length; i++) {
    final t = tokens[i];
    final last = i == tokens.length - 1;
    final ends =
        last ||
        (_sentenceEnd.hasMatch(t) &&
            !_abbreviations.contains(t.toLowerCase()) &&
            // الجملة الجاية تبدا بحرف كبير («dauern … oder» موش آخر جملة).
            !_lowerStart.hasMatch(_nextReadable(tokens, i + 1)) &&
            !(_ordinal.hasMatch(t) &&
                _months.contains(normalizeWord(tokens[i + 1]))));
    if (!ends) continue;
    final readable = tokens
        .sublist(start, i + 1)
        .any((w) => normalizeWord(w).isNotEmpty);
    if (!readable && sentences.isNotEmpty) {
      sentences[sentences.length - 1] = ReadingSentence(
        sentences.last.start,
        i + 1,
      );
    } else {
      sentences.add(ReadingSentence(start, i + 1));
    }
    start = i + 1;
  }
  return sentences;
}

/// حالة القراءة بالصوت متاع نص كامل.
class SentenceReading {
  SentenceReading(this.text) : tokens = readingTokens(text) {
    keys = tokens.map(normalizeWord).toList();
    sentences = splitSentences(tokens);
    _status = [
      for (final k in keys) k.isEmpty ? null : ReadWordStatus.pending,
    ];
    _heard = List.filled(tokens.length, null);
    _base = _readableFrom(0);
    _first = _base;
  }

  /// أقصى عدد كلمات في أوّل جلسة يعاودهم الطالب: أكثر من هكا موش تأخير
  /// الميكروفون، الطالب فوّت الكلمات.
  static const maxRetryWords = 5;

  /// كلمات بعد الكلمات اللي يعاودها، تتحاذى معاها كي يعاود يقرا الجملة.
  static const _retryContext = 6;

  final String text;
  final List<String> tokens;
  late final List<String> keys;
  late final List<ReadingSentence> sentences;

  late final List<ReadWordStatus?> _status;
  late final List<String?> _heard;

  /// أوّل كلمة تتقرا ما وصلهاش الطالب ([tokens].length كي وصل للآخر).
  late int _base;
  late final int _first;

  /// كلمات ما تسمعتش في أوّل جلسة: يعاودهم في الآخر.
  final Set<int> _retry = {};

  /// الكلمات اللي يعاودهم توّا (فارغة: القراءة العادية).
  List<int> _retryGroup = const [];

  /// قال حاجة بعد ما بدا يعاود المجموعة (الفرصة تستعملت).
  bool _retryHeard = false;

  /// الجلسة الحالية: كل اللي تسمع فيها، وقدّاش منو تستعمل قبل.
  String _sessionText = '';
  int _sessionOffset = 0;
  final List<String> _transcripts = [];

  /// نتيجة الجلسة الحالية (موش ثابتة: التعرّف يبدّل)، والكلمات في أوّلها
  /// اللي ما تسمعتش.
  Map<int, (ReadWordStatus, String?)> _live = {};
  Set<int> _liveLeading = {};

  int _readableFrom(int from) {
    var i = from;
    while (i < tokens.length && keys[i].isEmpty) {
      i++;
    }
    return i;
  }

  int _sentenceOf(int token) {
    for (var s = 0; s < sentences.length; s++) {
      if (sentences[s].contains(token)) return s;
    }
    return sentences.length - 1;
  }

  /// الطالب يعاود الكلمات اللي ما تسمعتش في أوّل الجمل.
  bool get retrying => _retryGroup.isNotEmpty;

  /// الكلمات اللي يعاودها توّا (أرقامها في [tokens]).
  List<int> get retryWords => _retryGroup;

  bool get done => _base >= tokens.length && _retry.isEmpty && !retrying;

  /// وين وصل الطالب: أوّل كلمة ما تسمعتش.
  int get _position {
    if (retrying) return _retryGroup.first;
    for (var i = _base; i < tokens.length; i++) {
      // الكلمات اللي يعاودها في الآخر: الطالب فاتها.
      if (keys[i].isEmpty || _liveLeading.contains(i)) continue;
      final live = _live[i];
      if (live == null || live.$1 == ReadWordStatus.pending) return i;
    }
    return tokens.length;
  }

  /// رقم الجملة الحالية (من 0).
  int get current {
    if (done) return sentences.length;
    final p = _position;
    return p >= tokens.length ? sentences.length - 1 : _sentenceOf(p);
  }

  ReadingSentence? get currentSentence => done ? null : sentences[current];

  /// أوّل كلمة ما تسمعتش (رقمها في [tokens]).
  int get resumeAt => retrying ? _retryGroup.first : _base;

  /// الكلمة اللي يكمّل منها الطالب.
  String? get resumeWord =>
      done || resumeAt >= tokens.length ? null : tokens[resumeAt];

  /// الطالب في أوّل جملة (موش في وسطها).
  bool get atSentenceStart =>
      !done &&
      (retrying ||
          _base >= tokens.length ||
          _readableFrom(sentences[_sentenceOf(_base)].start) == _base);

  /// الطالب قرا حاجة (تتحسب).
  bool get started =>
      _base > _first ||
      _live.values.any((w) => w.$1 != ReadWordStatus.pending) ||
      _retry.isNotEmpty ||
      _status.any((s) => s != null && s != ReadWordStatus.pending);

  /// [sessionText]: كل اللي تفهم في الجلسة الحالية (يكبر وهو يقرا).
  void hear(String sessionText) {
    _sessionText = sessionText;
    final said = spokenWords(sessionText);
    _live = {};
    _liveLeading = {};
    while (!done) {
      final rest = _sessionOffset < said.length
          ? said.sublist(_sessionOffset)
          : const <String>[];
      final finished = retrying ? _hearRetry(rest) : _hearMain(rest);
      if (!finished) return;
      _sessionOffset = said.length;
    }
  }

  /// القراءة العادية: المسموع مع النص الكل اللي باقي. true كي وصل للآخر.
  bool _hearMain(List<String> rest) {
    final target = [
      for (var i = _base; i < tokens.length; i++)
        if (keys[i].isNotEmpty) i,
    ];
    if (target.isEmpty) {
      _nextRetryGroup();
      return true;
    }
    final a = alignReached([for (final i in target) keys[i]], rest);
    _live = {
      for (var k = 0; k < target.length; k++)
        target[k]: (a.status[k], a.heard[k]),
    };
    // الكلمات في أوّل الجلسة اللي ما تسمعتش قبل أوّل كلمة مسموعة.
    final leading = <int>{};
    for (var k = 0; k < a.reached; k++) {
      if (a.status[k] != ReadWordStatus.missed) break;
      leading.add(target[k]);
    }
    final reachedAny = a.status.take(a.reached).any(
      (s) => s != ReadWordStatus.missed,
    );
    _liveLeading = reachedAny && leading.length <= maxRetryWords
        ? leading
        : {};
    for (final i in _liveLeading) {
      _live[i] = (ReadWordStatus.pending, null);
    }
    // وصل لآخر النص وآخر كلمة صحيحة (التعرّف موش باش يبدّلها).
    final finished =
        a.reached == target.length && a.status.last == ReadWordStatus.correct;
    if (finished) _commitMain();
    return finished;
  }

  /// يعاود كلمات ما تسمعتش. true كي كمّل المجموعة.
  bool _hearRetry(List<String> rest) {
    if (rest.isNotEmpty) _retryHeard = true;
    final group = _retryGroup;
    final context = <int>[];
    for (
      var i = group.last + 1;
      i < tokens.length && context.length < _retryContext;
      i++
    ) {
      if (keys[i].isNotEmpty) context.add(i);
    }
    final target = [...group, ...context];
    final a = alignReached([for (final i in target) keys[i]], rest);
    _live = {
      for (var k = 0; k < group.length; k++) group[k]: (a.status[k], a.heard[k]),
    };
    // المجموعة كملت: آخر كلمة منها صحيحة، ولا قرا بعدها.
    final finished =
        a.reached > group.length ||
        (a.reached == group.length &&
            a.status[group.length - 1] == ReadWordStatus.correct);
    if (finished) _commitRetry();
    return finished;
  }

  /// الجلسة توفات (سكت، ولا التسجيل وقف): الكلمات اللي وصلها تتثبّت،
  /// والجلسة الجاية تبدا من أوّل كلمة ما تسمعتش.
  void endSession() {
    final heardSomething = _sessionText.trim().isNotEmpty;
    if (heardSomething) _transcripts.add(_sessionText.trim());
    _sessionText = '';
    _sessionOffset = 0;
    if (done) return;
    if (retrying) {
      // فرصة وحدة: اللي ما قالهاش تتحسب ناقصة. الجلسة اللي ما قال فيها حتى
      // شي للمجموعة هاذي ما تحسبش.
      if (_retryHeard) _commitRetry();
    } else {
      _commitMain();
    }
    _live = {};
    _liveLeading = {};
  }

  void _commitMain() {
    final reached = {
      for (final e in _live.entries)
        if (e.value.$1 != ReadWordStatus.pending || _liveLeading.contains(e.key))
          e.key: e.value,
    };
    if (reached.isEmpty) return;
    var last = _base;
    reached.forEach((i, w) {
      if (_liveLeading.contains(i)) {
        _retry.add(i);
      } else {
        _status[i] = w.$1;
        _heard[i] = w.$2;
      }
      if (i > last) last = i;
    });
    _base = _readableFrom(last + 1);
    _live = {};
    _liveLeading = {};
    if (_base >= tokens.length) _nextRetryGroup();
  }

  void _commitRetry() {
    for (final i in _retryGroup) {
      final w = _live[i];
      final status = w == null || w.$1 == ReadWordStatus.pending
          ? ReadWordStatus.missed
          : w.$1;
      _status[i] = status;
      _heard[i] = w?.$2;
      _retry.remove(i);
    }
    _live = {};
    _nextRetryGroup();
  }

  /// أوّل مجموعة كلمات متتالية من [_retry].
  void _nextRetryGroup() {
    _retryHeard = false;
    if (_retry.isEmpty) {
      _retryGroup = const [];
      return;
    }
    final sorted = _retry.toList()..sort();
    final group = [sorted.first];
    for (final i in sorted.skip(1)) {
      if (_readableFrom(group.last + 1) != i) break;
      group.add(i);
    }
    _retryGroup = group;
  }

  /// النتيجة حتى توّا. النسبة النهائية كي [done]: قبل، الكلمات اللي ما
  /// وصلهاش ([ReadWordStatus.pending]) ما تتحسبش.
  ReadAloudResult get result => ReadAloudResult(
    transcript: [
      ..._transcripts,
      if (_sessionText.trim().isNotEmpty) _sessionText.trim(),
    ].join(' '),
    words: [
      for (var i = 0; i < tokens.length; i++)
        ReadWord(
          tokens[i],
          _live[i]?.$1 ?? _status[i],
          heard: _live[i]?.$2 ?? _heard[i],
        ),
    ],
  );
}
