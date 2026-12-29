/// القراءة بالصوت جملة بجملة: الجملة الحالية تتلوّن، والكلام يتقارن معاها
/// برك (موش مع الجمل الجاية). نتعدّاو للجملة الجاية كي الحالية تنجح
/// ([SentenceReading.passPercent] من كلماتها صحيحة)، ولا كي الطالب يتخطّاها
/// ([SentenceReading.skipSentence]: تتحسب غالطة). الجملة اللي ما نجحتش
/// يعاودها من أوّلها. الجمل اللي ما وصلهاش الطالب ما تتحسبش.
///
/// كي يوقف التسجيل وسط جملة، نكمّلو من أوّل كلمة ما تسمعتش. الكلمات في أوّل
/// جلسة اللي ما تسمعتش (الميكروفون مازال يتعاود يبدا) ما تتحسبش ناقصة:
/// الطالب يعاودها مرّة قبل ما الجملة تتحسب.
library;

import '../models/reading.dart';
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

/// جملة ما نجحتش: رقمها والنسبة.
class SentenceFailure {
  const SentenceFailure(this.sentence, this.percent);

  final int sentence;
  final int percent;
}

/// حالة القراءة بالصوت متاع نص كامل.
class SentenceReading {
  SentenceReading(this.text, {this.passPercent = readAloudSentencePassPercent})
    : tokens = readingTokens(text) {
    keys = tokens.map(normalizeWord).toList();
    sentences = splitSentences(tokens);
    _status = [for (final k in keys) k.isEmpty ? null : ReadWordStatus.pending];
    _heard = List.filled(tokens.length, null);
    _resumeAt = sentences.isEmpty ? 0 : _sentenceStart(0);
  }

  /// أقصى عدد كلمات في أوّل جلسة يعاودهم الطالب: أكثر من هكا موش تأخير
  /// الميكروفون، الطالب فوّت الكلمات.
  static const maxRetryWords = 5;

  /// كلمات بعد الكلمات اللي يعاودها، تتحاذى معاها كي يعاود يقرا الجملة.
  static const _retryContext = 6;

  /// كلام أقلّ من هكا بلا حتى كلمة صحيحة ينجم يكون ضجيج.
  static const _minWrongWords = 2;

  final String text;
  final List<String> tokens;

  /// النسبة اللي تنجح بيها الجملة.
  final int passPercent;
  late final List<String> keys;
  late final List<ReadingSentence> sentences;

  late final List<ReadWordStatus?> _status;
  late final List<String?> _heard;

  int _current = 0;

  /// أوّل كلمة تتقرا ما وصلهاش الطالب في الجملة الحالية (آخر الجملة كي
  /// وصل للآخر).
  late int _resumeAt;

  /// كلمات من الجملة الحالية ما تسمعتش في أوّل جلسة: يعاودهم قبل النتيجة.
  final Set<int> _retry = {};

  /// الكلمات اللي يعاودهم توّا (فارغة: القراءة العادية).
  List<int> _retryGroup = const [];

  /// قال حاجة بعد ما بدا يعاود المجموعة (الفرصة تستعملت).
  bool _retryHeard = false;

  /// الجملة الحالية ما نجحتش في آخر محاولة، وكلماتها كيف تسمعت.
  SentenceFailure? _failure;
  Map<int, (ReadWordStatus, String?)> _failedWords = {};

  /// الجمل اللي تخطّاها.
  final Set<int> _skipped = {};

  /// الجلسة الحالية: كل اللي تسمع فيها، وقدّاش منو تستعمل قبل.
  String _sessionText = '';
  int _sessionOffset = 0;
  int _sessionWords = 0;

  /// باقي الجلسة ما يتحسبش (الجملة ما نجحتش: يعاودها في جلسة جديدة).
  bool _ignoreSession = false;
  final List<String> _transcripts = [];

  /// نتيجة الجلسة الحالية في الجملة الحالية (موش ثابتة: التعرّف يبدّل)،
  /// والكلمات في أوّلها اللي ما تسمعتش.
  Map<int, (ReadWordStatus, String?)> _live = {};
  Set<int> _liveLeading = {};

  int _readableFrom(int from) {
    var i = from;
    while (i < tokens.length && keys[i].isEmpty) {
      i++;
    }
    return i;
  }

  int _sentenceStart(int s) => _readableFrom(sentences[s].start);

  /// كلمات الجملة [s] اللي تتقرا.
  List<int> _readable(int s) => [
    for (var i = sentences[s].start; i < sentences[s].end; i++)
      if (keys[i].isNotEmpty) i,
  ];

  /// الطالب يعاود الكلمات اللي ما تسمعتش في أوّل الجملة.
  bool get retrying => _retryGroup.isNotEmpty;

  /// الكلمات اللي يعاودها توّا (أرقامها في [tokens]).
  List<int> get retryWords => _retryGroup;

  bool get done => _current >= sentences.length;

  /// رقم الجملة الحالية (من 0).
  int get current => _current;

  ReadingSentence? get currentSentence => done ? null : sentences[_current];

  /// الكلام اللي باقي في الجلسة الحالية ما يتحسبش (الجملة ما نجحتش، ولا
  /// الطالب يعاود كلمات): لازم جلسة جديدة.
  bool get needsNewSession => _ignoreSession;

  /// الجملة الحالية ما نجحتش في آخر محاولة: يعاودها ولا يتخطّاها.
  SentenceFailure? get failure => _failure;

  /// الجمل اللي تخطّاها الطالب.
  Set<int> get skipped => _skipped;

  /// أوّل كلمة ما تسمعتش (رقمها في [tokens]).
  int get resumeAt => retrying ? _retryGroup.first : _resumeAt;

  /// الكلمة اللي يكمّل منها الطالب.
  String? get resumeWord =>
      done || resumeAt >= tokens.length ? null : tokens[resumeAt];

  /// الطالب في أوّل جملة (موش في وسطها).
  bool get atSentenceStart =>
      !done && (retrying || _resumeAt == _sentenceStart(_current));

  /// الطالب قرا حاجة (تتحسب).
  bool get started =>
      _current > 0 ||
      _failure != null ||
      _retry.isNotEmpty ||
      _live.values.any((w) => w.$1 != ReadWordStatus.pending) ||
      _status.any((s) => s != null && s != ReadWordStatus.pending);

  /// [sessionText]: كل اللي تفهم في الجلسة الحالية (يكبر وهو يقرا).
  void hear(String sessionText) {
    _sessionText = sessionText;
    final said = spokenWords(sessionText);
    _sessionWords = said.length;
    _live = {};
    _liveLeading = {};
    while (!done && !_ignoreSession) {
      final rest = _sessionOffset < said.length
          ? said.sublist(_sessionOffset)
          : const <String>[];
      if (rest.isNotEmpty) _clearFailure();
      final finished = retrying ? _hearRetry(rest) : _hearMain(rest);
      if (!finished) return;
    }
  }

  /// يقارن [rest] مع اللي باقي من الجملة الحالية. true كي الجملة توفات
  /// (نجحت، ولا ما نجحتش، ولا بدا يعاود الكلمات الضايعة).
  bool _hearMain(List<String> rest) {
    final s = sentences[_current];
    final target = [
      for (var i = _resumeAt; i < s.end; i++)
        if (keys[i].isNotEmpty) i,
    ];
    if (target.isEmpty) {
      _endOfSentence();
      return true;
    }
    final a = alignReached([for (final i in target) keys[i]], rest);
    _live = {
      for (var k = 0; k < target.length; k++)
        target[k]: (a.status[k], a.heard[k]),
    };
    // الكلمات في أوّل الجلسة اللي ما تسمعتش قبل أوّل كلمة مسموعة.
    final leading = <int>{};
    if (_sessionOffset == 0) {
      for (var k = 0; k < a.reached; k++) {
        if (a.status[k] != ReadWordStatus.missed) break;
        leading.add(target[k]);
      }
    }
    final reachedAny = a.status
        .take(a.reached)
        .any((s) => s != ReadWordStatus.missed);
    _liveLeading = reachedAny && leading.length <= maxRetryWords ? leading : {};
    for (final i in _liveLeading) {
      _live[i] = (ReadWordStatus.pending, null);
    }
    if (!_complete(a, target.length, rest.length)) return false;
    _sessionOffset += a.used;
    _commitMain();
    return true;
  }

  /// وصل لآخر [n] كلمة، وآخر كلمة صحيحة (التعرّف موش باش يبدّلها) ولا
  /// كمّل يقرا بعدها.
  bool _complete(ReachAlignment a, int n, int said) =>
      a.reached == n &&
      (a.status.last == ReadWordStatus.correct || said - a.used >= 2);

  /// يعاود كلمات ما تسمعتش. true كي كمّل المجموعة.
  bool _hearRetry(List<String> rest) {
    if (rest.isNotEmpty) _retryHeard = true;
    final group = _retryGroup;
    final end = sentences[_current].end;
    final context = <int>[];
    for (
      var i = group.last + 1;
      i < end && context.length < _retryContext;
      i++
    ) {
      if (keys[i].isNotEmpty) context.add(i);
    }
    final target = [...group, ...context];
    final a = alignReached([for (final i in target) keys[i]], rest);
    _live = {
      for (var k = 0; k < group.length; k++)
        group[k]: (a.status[k], a.heard[k]),
    };
    if (!_complete(a, target.length, rest.length)) return false;
    _sessionOffset += a.used;
    _commitRetry();
    return true;
  }

  /// الجلسة توفات (سكت، ولا التسجيل وقف): الكلمات اللي وصلها تتثبّت،
  /// والجلسة الجاية تبدا من أوّل كلمة ما تسمعتش.
  void endSession() {
    final heardSomething = _sessionText.trim().isNotEmpty;
    final said = _sessionWords - _sessionOffset;
    if (heardSomething) _transcripts.add(_sessionText.trim());
    _sessionText = '';
    _sessionOffset = 0;
    _sessionWords = 0;
    final ignored = _ignoreSession;
    _ignoreSession = false;
    if (done || ignored) {
      _live = {};
      _liveLeading = {};
      return;
    }
    if (retrying) {
      // فرصة وحدة: اللي ما قالهاش تتحسب ناقصة. الجلسة اللي ما قال فيها حتى
      // شي للمجموعة هاذي ما تحسبش.
      if (_retryHeard) _commitRetry();
    } else {
      final before = _resumeAt;
      _commitMain();
      // سكت والجملة غالطة: نقولوها توّا، موش «تابع» من وسطها.
      final sentence = !done && !retrying && _failure == null;
      if (sentence &&
          said >= _minWrongWords &&
          (_resumeAt == before || !_canStillPass)) {
        _scoreSentence();
      }
    }
    _live = {};
    _liveLeading = {};
    // الجملة توفات مع آخر الجلسة: الجلسة الجاية جديدة، موش متجاهلة.
    _ignoreSession = false;
  }

  /// يتخطّى الجملة الحالية: كلماتها تتحسب غالطة، والكلام اللي تسمع لحدّ
  /// توّا في الجلسة ما يتحسبش للجملة الجاية.
  void skipSentence() {
    if (done) return;
    for (final i in _readable(_current)) {
      _status[i] = ReadWordStatus.missed;
      _heard[i] = null;
    }
    _skipped.add(_current);
    _sessionOffset = _sessionWords;
    _ignoreSession = false;
    _live = {};
    _liveLeading = {};
    _advance();
  }

  void _commitMain() {
    final reached = {
      for (final e in _live.entries)
        if (e.value.$1 != ReadWordStatus.pending ||
            _liveLeading.contains(e.key))
          e.key: e.value,
    };
    _live = {};
    if (reached.isEmpty) return;
    var last = _resumeAt;
    reached.forEach((i, w) {
      if (_liveLeading.contains(i)) {
        _retry.add(i);
      } else {
        _status[i] = w.$1;
        _heard[i] = w.$2;
      }
      if (i > last) last = i;
    });
    _liveLeading = {};
    _resumeAt = _readableFrom(last + 1);
    final end = sentences[_current].end;
    if (_resumeAt >= end) {
      _resumeAt = end;
      _endOfSentence();
    }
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
    _endOfSentence();
  }

  /// الطالب وصل لآخر الجملة: يعاود الكلمات الضايعة، ولا الجملة تتحسب.
  void _endOfSentence() {
    _retryHeard = false;
    if (_retry.isNotEmpty) {
      final sorted = _retry.toList()..sort();
      final group = [sorted.first];
      for (final i in sorted.skip(1)) {
        if (_readableFrom(group.last + 1) != i) break;
        group.add(i);
      }
      _retryGroup = group;
      // يعاودهم في جلسة جديدة: الكلام اللي بعد في الجلسة هاذي موش ليهم.
      _ignoreSession = true;
      return;
    }
    _retryGroup = const [];
    _scoreSentence();
  }

  /// الجملة الحالية مازالت تنجم تنجح كان الباقي الكل يتقرا صحيح.
  bool get _canStillPass {
    final words = _readable(_current);
    final possible = words
        .where(
          (i) =>
              _status[i] == ReadWordStatus.correct ||
              _status[i] == ReadWordStatus.pending,
        )
        .length;
    return possible * 100 >= passPercent * words.length;
  }

  /// يحسب الجملة الحالية: تنجح ونتعدّاو، ولا [failure] ويعاودها.
  void _scoreSentence() {
    final words = _readable(_current);
    final correct = words
        .where((i) => _status[i] == ReadWordStatus.correct)
        .length;
    final percent = words.isEmpty ? 100 : correct * 100 ~/ words.length;
    if (percent >= passPercent) {
      _advance();
      return;
    }
    // ما نجحتش: يعاودها من أوّلها في جلسة جديدة. كلماتها تقعد ظاهرة كيف
    // تسمعت لحدّ ما يبدا يعاود.
    _failure = SentenceFailure(_current, percent);
    _failedWords = {for (final i in words) i: (_status[i]!, _heard[i])};
    for (final i in words) {
      _status[i] = ReadWordStatus.pending;
      _heard[i] = null;
    }
    _resumeAt = _sentenceStart(_current);
    _ignoreSession = true;
  }

  void _clearFailure() {
    _failure = null;
    _failedWords = {};
  }

  void _advance() {
    _clearFailure();
    _retry.clear();
    _retryGroup = const [];
    _retryHeard = false;
    _current++;
    if (!done) _resumeAt = _sentenceStart(_current);
  }

  (ReadWordStatus?, String?) _word(int i) {
    final live = _live[i];
    if (live != null && live.$1 != ReadWordStatus.pending) return live;
    final status = _status[i];
    if (status != null && status != ReadWordStatus.pending) {
      return (status, _heard[i]);
    }
    return _failedWords[i] ?? live ?? (status, _heard[i]);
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
        ReadWord(tokens[i], _word(i).$1, heard: _word(i).$2),
    ],
  );
}
