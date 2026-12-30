import 'dart:async';
import 'dart:math';

import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/journey.dart';
import '../../models/lesson.dart';
import '../../models/motivation.dart';
import '../../models/word.dart';
import '../../services/screen_guard.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/cheer.dart';
import '../../widgets/german_text.dart';
import '../../widgets/journey_art.dart';
import '../../widgets/reward_motion.dart';
import '../../widgets/skill_page.dart';
import '../../widgets/step_layout.dart';
import '../subscription/plus_gate.dart';
import '../../widgets/whole_words.dart';

/// «اربط الكلمات»: تمرين إضافي على كلمات الدرس، 5 كلمات في كل جولة. الكلمة
/// الألمانية ومعناها: ضغطة على كل وحدة. **بلا نتيجة**: لا نسبة ولا
/// دفتر أخطاء، وما يقفل ما يفتح شي. الجولات الكل: [Xp.wordMatch] مرّة وحدة
/// لكل درس.
class WordMatchScreen extends StatefulWidget {
  const WordMatchScreen({super.key, required this.lesson});

  final Lesson lesson;

  static const pairsPerRound = 5;

  /// أقصى عدد جولات في المرّة: التمرين قصير، والكلمات تتبدّل كل مرّة.
  static const maxRounds = 3;

  /// التستات تنجم تثبّتو.
  static Random Function() createRandom = Random.new;

  static Future<void> open(BuildContext context, Lesson lesson) async {
    if (!ensurePlus(context, lesson.levelCode)) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => WordMatchScreen(lesson: lesson)),
    );
  }

  @override
  State<WordMatchScreen> createState() => _WordMatchScreenState();
}

/// ضغطتين غالطين مع بعضهم: يبانو بالأحمر شوية ومن بعد يرجعو.
typedef _Miss = ({int word, int meaning});

class _WordMatchScreenState extends State<WordMatchScreen> {
  final _random = WordMatchScreen.createRandom();
  late List<List<Word>> _rounds;
  int _round = 0;

  /// ترتيب المعاني في الجولة (أرقام الكلمات).
  late List<int> _meanings;
  final _matched = <int>{};
  int? _word;
  int? _meaning;
  _Miss? _miss;
  Timer? _missTimer;

  /// اللي خذاه بالحق: 0 كي يعاود الدرس نفسو ولا وصل للحدّ اليومي.
  int _earnedXp = 0;

  static const _missTime = Duration(milliseconds: 700);

  bool get _finished => _round >= _rounds.length;
  List<Word> get _words => _rounds[_round];

  @override
  void initState() {
    super.initState();
    _start();
  }

  @override
  void dispose() {
    _missTimer?.cancel();
    super.dispose();
  }

  void _start() {
    final words = [...widget.lesson.words]..shuffle(_random);
    const size = WordMatchScreen.pairsPerRound;
    _rounds = [
      for (
        var i = 0;
        i + size <= words.length && i < size * WordMatchScreen.maxRounds;
        i += size
      )
        words.sublist(i, i + size),
    ];
    _round = 0;
    _deal();
  }

  void _deal() {
    _matched.clear();
    _word = _meaning = _miss = null;
    if (!_finished) {
      _meanings = [for (var i = 0; i < _words.length; i++) i]..shuffle(_random);
    }
  }

  void _pick({int? word, int? meaning}) {
    _missTimer?.cancel();
    setState(() {
      _miss = null;
      // ضغطة ثانية على نفس البطاقة تلغي الاختيار.
      if (word != null) _word = _word == word ? null : word;
      if (meaning != null) _meaning = _meaning == meaning ? null : meaning;
      final (w, m) = (_word, _meaning);
      if (w == null || m == null) return;
      _word = _meaning = null;
      if (w == m) {
        _matched.add(w);
        return;
      }
      _miss = (word: w, meaning: m);
      _missTimer = Timer(_missTime, () => setState(() => _miss = null));
    });
  }

  void _next() {
    if (_round == _rounds.length - 1) {
      final progress = ProgressScope.of(context);
      final before = progress.xpToday;
      // الـ XP يتزاد في الحين، والحفظ وراه.
      progress.completeWordMatch(widget.lesson).ignore();
      _earnedXp = progress.xpToday - before;
    }
    setState(() {
      _round++;
      _deal();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final done = _finished ? 0 : _matched.length;
    return SecureScreen(
      child: Scaffold(
        appBar: SkillAppBar(
          title: Text(l10n.wordMatchTitle),
          closeTooltip: l10n.close,
          levelCode: widget.lesson.levelCode,
          progress:
              (_round * WordMatchScreen.pairsPerRound + done) /
              (_rounds.length * WordMatchScreen.pairsPerRound),
        ),
        body: JourneyBackdrop(
          levelCode: widget.lesson.levelCode,
          child: _finished ? _end(context) : _board(context),
        ),
      ),
    );
  }

  Widget _board(BuildContext context) {
    final l10n = context.l10n;
    final complete = _matched.length == _words.length;
    return StepLayout(
      key: ValueKey('match-round-$_round'),
      header: l10n.wordMatchRound(_round + 1, _rounds.length),
      bottom: StepButton(
        key: const ValueKey('match-next'),
        label: _round == _rounds.length - 1 ? l10n.finish : l10n.next,
        onPressed: complete ? _next : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.wordMatchPrompt,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 16),
          for (var row = 0; row < _words.length; row++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: IntrinsicHeight(
                child: Row(
                  // الألماني على اليسار ديما، والمعنى على اليمين.
                  textDirection: TextDirection.ltr,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _MatchCard(
                        key: ValueKey('match-word-$row'),
                        text: _words[row].display,
                        german: true,
                        state: _state(row, _word, _miss?.word),
                        onTap: () => _pick(word: row),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _MatchCard(
                        key: ValueKey('match-meaning-${_meanings[row]}'),
                        text: _words[_meanings[row]].meaning,
                        german: false,
                        state: _state(_meanings[row], _meaning, _miss?.meaning),
                        onTap: () => _pick(meaning: _meanings[row]),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  _MatchState _state(int i, int? selected, int? missed) => _matched.contains(i)
      ? _MatchState.matched
      : missed == i
      ? _MatchState.wrong
      : selected == i
      ? _MatchState.selected
      : _MatchState.idle;

  Widget _end(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return StepLayout(
      header: l10n.wordMatchTitle,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          StepButton(
            label: l10n.backToLesson,
            onPressed: () => Navigator.of(context).pop(),
          ),
          TextButton(
            key: const ValueKey('match-again'),
            onPressed: () => setState(_start),
            child: Text(l10n.wordMatchAgain),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 24),
          const IconBubble(
            icon: Icons.check,
            background: AppColors.gold,
            foreground: AppColors.black,
            size: 88,
          ),
          const SizedBox(height: 20),
          Text(
            l10n.wordMatchDone(
              l10n.countWordsOblique(
                _rounds.length * WordMatchScreen.pairsPerRound,
              ),
            ),
            key: const ValueKey('match-done'),
            textAlign: TextAlign.center,
            style: textTheme.titleLarge,
          ),
          if (_earnedXp > 0) ...[
            const SizedBox(height: 12),
            EarnedXp(
              key: const ValueKey('match-xp'),
              xp: _earnedXp,
              style: textTheme.headlineSmall?.copyWith(
                color: AppColors.reward,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const SizedBox(height: 16),
          CheerBanner(
            levelCode: widget.lesson.levelCode,
            kind: CheerKind.exercise,
            seed: CheerBanner.seedOf(widget.lesson.id),
          ),
        ],
      ),
    );
  }
}

enum _MatchState { idle, selected, matched, wrong }

class _MatchCard extends StatelessWidget {
  const _MatchCard({
    super.key,
    required this.text,
    required this.german,
    required this.state,
    required this.onTap,
  });

  final String text;
  final bool german;
  final _MatchState state;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (Color fill, Color border, IconData? icon) = switch (state) {
      _MatchState.idle => (AppColors.surface, AppColors.divider, null),
      _MatchState.selected => (
        AppColors.selectedSoft,
        AppColors.selected,
        null,
      ),
      _MatchState.matched => (
        AppColors.correctSoft,
        AppColors.correctBorder,
        Icons.check_circle,
      ),
      _MatchState.wrong => (AppColors.wrongSoft, AppColors.wrong, Icons.cancel),
    };
    final style = Theme.of(context).textTheme.titleMedium;
    return Semantics(
      selected: state == _MatchState.selected,
      child: Material(
        color: fill,
        animationDuration: AppMotion.of(context, AppMotion.fast),
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.tileAll,
          side: BorderSide(
            color: border,
            width: state == _MatchState.idle ? 1.5 : 2,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: state == _MatchState.matched ? null : onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 60),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              child: Row(
                children: [
                  Expanded(
                    child: german
                        ? GermanText(
                            text,
                            style: style,
                            textAlign: TextAlign.center,
                          )
                        : WholeWords(
                            child: Text(
                              text,
                              style: style,
                              textAlign: TextAlign.center,
                            ),
                          ),
                  ),
                  if (icon != null) ...[
                    const SizedBox(width: 6),
                    Icon(
                      icon,
                      size: 20,
                      color: state == _MatchState.matched
                          ? AppColors.correct
                          : AppColors.wrong,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
