import 'package:material_ui/material_ui.dart';

/// ألوان Deutsch Master: أسود + أحمر ألماني + ذهبي + أبيض (`docs/design/brief.md`).
///
/// ما فماش أخضر ولا أزرق ولا فيروزي ولا بنفسجي. الشاشات تستعمل الأسماء
/// الدلالية (تحت)، موش اللوحة مباشرة كان ما لزمش.
abstract final class AppColors {
  // ── اللوحة الرسمية ──
  static const red = Color(0xFFD71920);
  static const black = Color(0xFF171717);

  /// الذهبي الرسمي: على الخلفيات السوداء وفي التعبئة (شارات، أيقونات).
  static const gold = Color(0xFFFFC928);

  /// ذهبي أغمق للنص والأيقونات على الأبيض (تباين 5:1 مع الأبيض).
  static const goldDeep = Color(0xFF8A6A00);
  static const white = Color(0xFFFFFFFF);
  static const lightGray = Color(0xFFF5F5F5);
  static const neutralGray = Color(0xFFE5E5E5);

  /// رمادي النص: أغمق شوية من `#777777` متاع الوثيقة باش التباين مع
  /// الأبيض يوصل 4.7:1 (المطلوب 4.5:1).
  static const textGray = Color(0xFF737373);

  /// خلفية حمراء فاتحة (النجاح والإكمال، حسب الوثيقة).
  static const redSoft = Color(0xFFFCE8E9);

  /// خلفية ذهبية فاتحة (القراءة، الشارات، الجواب الصحيح).
  static const goldSoft = Color(0xFFFFF6D9);

  // ── الأسماء الدلالية ──
  static const primary = red;
  static const primarySoft = redSoft;
  static const background = white;
  static const surface = white;
  static const textPrimary = black;
  static const textSecondary = textGray;
  static const divider = neutralGray;

  /// المقفول وغير المتاح: رمادي محايد.
  static const locked = textGray;
  static const lockedSurface = lightGray;

  /// المكتمل والتقدّم (درس كمل، نص نجح، شريط التقدّم): أحمر مع ✓.
  static const done = red;
  static const doneSoft = redSoft;

  /// الجواب الصحيح في التمارين والاختبارات: ذهبي مع ✓.
  static const correct = goldDeep;
  static const correctSoft = goldSoft;
  static const correctBorder = gold;

  /// الجواب الغالط: أحمر مع ✗.
  static const wrong = red;
  static const wrongSoft = redSoft;

  /// الاختيار قبل التصحيح: أسود (موش أحمر، باش ما يتلخبطش مع الغالط).
  static const selected = black;
  static const selectedSoft = lightGray;

  /// الذهبي للـ XP والمكافآت والإنجازات: على الأبيض [goldDeep]، على
  /// الأسود [gold].
  static const reward = goldDeep;
  static const rewardOnDark = gold;

  /// البطاقات المميّزة السوداء ونصوصها.
  static const darkCard = black;
  static const onDark = white;
  static const onDarkMuted = Color(0xB3FFFFFF);
  static const onDarkFaint = Color(0x33FFFFFF);
  static const onPrimary = white;

  /// ظلّ البطاقات الخفيف.
  static const shadow = Color(0x14000000);
  static const shadowStrong = Color(0x29000000);
  static const transparent = Color(0x00000000);
}
