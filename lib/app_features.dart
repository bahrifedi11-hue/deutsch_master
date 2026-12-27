/// ميزات مكتوبة وما تتفتحش للطلبة بعد. المفتاح المطفي ما يورّي حتى حاجة:
/// لا بطاقة، لا زرّ، لا طلب للشبكة. التستات تنجم تشعلها (وترجّعها).
///
/// قبل ما نشعلو واحد: `docs/decisions_pending.md`.
abstract final class AppFeatures {
  /// تصحيح الجمل، تقييم النطق على الإنترنت، وشريك المحادثة. يحتاج الدوال
  /// في `functions/` منشورة (Blaze، المفاتيح، App Check).
  static bool ai = false;

  /// الاشتراك وشاشتو. مطفي = الطلبة الكل عندهم كل شي مجاناً. يحتاج متجر
  /// حقيقي بلاصة `NoSubscriptions` (`docs/subscription_plan.md`).
  static bool subscription = false;
}
