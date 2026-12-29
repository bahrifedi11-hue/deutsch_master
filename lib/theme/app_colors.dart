import 'package:material_ui/material_ui.dart';

/// ألوان Deutsch Master: أسود + أحمر + أصفر العلم الألماني + أبيض.
///
/// ما فماش أخضر ولا أزرق ولا فيروزي ولا بنفسجي. الشاشات تستعمل الأسماء
/// الدلالية (تحت)، موش اللوحة مباشرة كان ما لزمش. التباين يتثبّت في
/// `test/design_tokens_test.dart`.
abstract final class AppColors {
  // ── اللوحة الرسمية ──
  static const red = Color(0xFFDD0000);
  static const black = Color(0xFF0B0B0B);

  /// أصفر العلم: على الخلفيات السوداء وفي التعبئة (شارات، أيقونات). ما
  /// يتقراش ككتيبة على الأبيض: استعمل [goldDeep].
  static const gold = Color(0xFFFFC400);

  /// ذهبي أغمق للنص والأيقونات على الأبيض.
  static const goldDeep = Color(0xFF856400);
  static const white = Color(0xFFFFFFFF);
  static const lightGray = Color(0xFFF7F7F7);
  static const neutralGray = Color(0xFFE4E4E4);
  static const textGray = Color(0xFF666666);

  /// خلفية حمراء فاتحة (النجاح والإكمال).
  static const redSoft = Color(0xFFFFF0F0);

  /// خلفية ذهبية فاتحة (القراءة، الشارات، الجواب الصحيح).
  static const goldSoft = Color(0xFFFFF7DB);

  /// أسود أفتح شوية: طبقة فوق البطاقات السوداء.
  static const blackRaised = Color(0xFF1E1E1E);

  // ── الأسماء الدلالية ──
  static const primary = red;
  static const primarySoft = redSoft;

  /// خلفية الصفحة: رمادي فاتح، والبطاقات البيضاء تبان فوقها.
  static const background = lightGray;
  static const surface = white;
  static const textPrimary = black;
  static const textSecondary = textGray;
  static const divider = neutralGray;

  /// المقفول وغير المتاح: رمادي محايد.
  static const locked = textGray;
  static const lockedSurface = Color(0xFFEFEFEF);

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

  /// الاختيار قبل التصحيح: أسود، باش ما يتلخبطش مع الغالط.
  static const selected = black;
  static const selectedSoft = Color(0xFFF1F1F1);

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
  static const shadow = Color(0x12000000);
  static const shadowStrong = Color(0x29000000);
  static const transparent = Color(0x00000000);
}

/// ألوان مشاهد الرحلة كخلفية: كل لون في `assets/journey/` ونسختو الفاتحة.
/// لازم كتيبة الصفحة (الحمراء والرمادية) تتقرا فوق كل وحدة.
abstract final class AppJourneyColors {
  static final faded = {
    AppColors.black: const Color(0xFFFFF1C7),
    AppColors.blackRaised: const Color(0xFFF0F0F0),
    AppColors.red: const Color(0xFFFFEDED),
    AppColors.gold: const Color(0xFFFFF6DA),
    AppColors.white: AppColors.white,
    AppColors.neutralGray: const Color(0xFFF0F0F0),
  };
}

/// ألوان الوضع الليلي: **محضّرة برك**، ما تتستعمل في حتى شاشة. بنفس
/// الأسماء الدلالية متاع [AppColors]، باش التحويل من بعد يكون تبديل أسماء.
abstract final class AppDarkColors {
  static const primary = Color(0xFFE53935);

  /// الأحمر كنص ولا أيقونة على الخلفيات السوداء.
  static const primaryText = Color(0xFFFF6B66);
  static const primarySoft = Color(0xFF3A1212);
  static const background = Color(0xFF0B0B0B);
  static const surface = Color(0xFF1A1A1A);
  static const surfaceRaised = Color(0xFF262626);
  static const textPrimary = Color(0xFFF7F7F7);
  static const textSecondary = Color(0xFFB0B0B0);
  static const divider = Color(0xFF333333);
  static const locked = Color(0xFF9A9A9A);
  static const lockedSurface = Color(0xFF141414);
  static const correct = Color(0xFFFFC400);
  static const correctSoft = Color(0xFF332A08);
  static const wrong = primaryText;
  static const wrongSoft = primarySoft;
  static const selected = Color(0xFFF7F7F7);
  static const selectedSoft = Color(0xFF2E2E2E);
  static const reward = Color(0xFFFFC400);
  static const onPrimary = Color(0xFFFFFFFF);
}
