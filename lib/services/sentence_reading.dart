/// القراءة بالصوت جملة بجملة: الجملة الحالية تتلوّن، وكي تتسمع كاملة
/// نتعدّاو وحدنا للجملة الجاية. كي يوقف التسجيل وسط جملة، نكمّلو من أوّل
/// كلمة ما تسمعتش، والكلمات اللي ما وصلهاش الطالب ما تتحسبش.
library;

import 'read_aloud.dart';

/// جملة من النص: الكلمات من [start] لـ[end] (موش داخلة) في [readingTokens].
class ReadingSentence {
  const ReadingSentence(this.start, this.end);

  final int start;
  final int end;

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
    _resumeAt = sentences.isEmpty ? 0 : sentences.first.start;
  }

  final String text;
  final List<String> tokens;
  late final List<String> keys;
  late final List<ReadingSentence> sentences;

  late final List<ReadWordStatus?> _status;
  late final List<String?> _heard;
  int _current = 0;
  late int _resumeAt;

  /// الجلسة الحالية: كل اللي تسمع فيها، وقدّاش منو تستعمل في جمل قبل.
  String _sessionText = '';
  int _sessionOffset = 0;
  final List<String> _transcripts = [];

  /// نتيجة الجملة الحالية في الجلسة هاذي (موش ثابتة: التعرّف يبدّل).
  Map<int, (ReadWordStatus, String?)> _live = {};

  /// رقم الجملة الحالية (من 0).
  int get current => _current;

  bool get done => _current >= sentences.length;

  ReadingSentence? get currentSentence => done ? null : sentences[_current];

  /// أوّل كلمة ما تسمعتش في الجملة الحالية (رقمها في [tokens]).
  int get resumeAt => _resumeAt;

  /// الكلمة اللي يكمّل منها الطالب.
  String? get resumeWord => done ? null : tokens[_resumeAt];

  /// الطالب في أوّل جملة (موش في وسطها).
  bool get atSentenceStart => !done && _resumeAt == sentences[_current].start;

  /// الطالب قرا حاجة (تتحسب).
  bool get started =>
      _current > 0 ||
      _live.isNotEmpty ||
      _status.any((s) => s != null && s != ReadWordStatus.pending);

  /// [sessionText]: كل اللي تفهم في الجلسة الحالية (يكبر وهو يقرا).
  void hear(String sessionText) {
    _sessionText = sessionText;
    final said = spokenWords(sessionText);
    _live = {};
    while (!done) {
      final s = sentences[_current];
      final target = [
        for (var i = _resumeAt; i < s.end; i++)
          if (keys[i].isNotEmpty) i,
      ];
      final rest = _sessionOffset < said.length
          ? said.sublist(_sessionOffset)
          : const <String>[];
      final a = alignWords(
        [for (final i in target) keys[i]],
        rest,
        prefix: true,
      );
      // آخر كلمة وصلها (تقابلت مع كلمة مسموعة): اللي بعدها ما وصلهاش.
      var reached = -1;
      for (var k = 0; k < target.length; k++) {
        if (a.status[k] != ReadWordStatus.missed) reached = k;
      }
      final live = <int, (ReadWordStatus, String?)>{
        for (var k = 0; k < target.length; k++)
          target[k]: k <= reached
              ? (a.status[k], a.heard[k])
              : (ReadWordStatus.pending, null),
      };
      // الجملة كملت: وصل لآخر كلمة، وهي صحيحة ولا كمّل يقرا بعدها (التعرّف
      // موش باش يبدّلها).
      final complete =
          target.isEmpty ||
          (reached == target.length - 1 &&
              (a.status.last == ReadWordStatus.correct ||
                  rest.length - a.used >= 2));
      if (!complete) {
        _live = live;
        return;
      }
      _commit(live);
      _sessionOffset += a.used;
      _advance();
    }
  }

  /// الجلسة توفات (سكت، ولا التسجيل وقف): الكلمات اللي وصلها تتثبّت،
  /// والجلسة الجاية تبدا من أوّل كلمة ما تسمعتش.
  void endSession() {
    if (_sessionText.trim().isNotEmpty) _transcripts.add(_sessionText.trim());
    _sessionText = '';
    _sessionOffset = 0;
    final live = _live;
    _live = {};
    if (done) return;
    final reached = {
      for (final e in live.entries)
        if (e.value.$1 != ReadWordStatus.pending) e.key: e.value,
    };
    if (reached.isEmpty) return;
    _commit(reached);
    final s = sentences[_current];
    for (var i = _resumeAt; i < s.end; i++) {
      if (_status[i] == ReadWordStatus.pending) {
        _resumeAt = i;
        return;
      }
    }
    _advance();
  }

  void _commit(Map<int, (ReadWordStatus, String?)> words) {
    words.forEach((i, w) {
      _status[i] = w.$1;
      _heard[i] = w.$2;
    });
  }

  void _advance() {
    _current++;
    if (!done) _resumeAt = sentences[_current].start;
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
