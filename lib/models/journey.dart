/// «الرحلة إلى ألمانيا»: كل مستوى مرحلة منها. الأسماء في `labels.dart`
/// (`l10n.journeyStage`)، والمشاهد في `assets/journey/`.
enum JourneyStage {
  /// الدار، الباسبور، والشنطة.
  dream('A0'),

  /// المطار، الطيّارة، والوصول لفرانكفورت.
  travel('A1'),

  /// الدار الجديدة، السوبرماركت، والقطار.
  firstDays('A2'),

  /// المقابلة والتكوين المهني.
  work('B1'),

  /// الجامعة والأصحاب.
  university('B2'),

  /// بوّابة براندنبورغ.
  arrival('C1');

  const JourneyStage(this.levelCode);

  final String levelCode;

  /// رقم المرحلة، من 1.
  int get number => index + 1;

  String get asset => 'assets/journey/${levelCode.toLowerCase()}.svg';

  /// المرحلة اللي بعدها، ولا null في آخر الرحلة.
  JourneyStage? get next =>
      index + 1 < values.length ? values[index + 1] : null;

  static JourneyStage of(String levelCode) =>
      values.firstWhere((s) => s.levelCode == levelCode, orElse: () => dream);
}

/// وقت التشجيع. [count]: قدّاش من جملة مكتوبة لكل مرحلة (`cheer…` في ARB).
enum CheerKind {
  lesson(7),
  exercise(7),
  streak(3),
  exam(4);

  const CheerKind(this.count);

  final int count;
}
