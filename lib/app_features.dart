import 'services/ai_backend.dart';

/// ميزات مكتوبة وما تتفتحش للطلبة بعد. المفتاح المطفي ما يورّي حتى حاجة:
/// لا بطاقة، لا زرّ، لا طلب للشبكة. التستات تنجم تشعلها (وترجّعها).
///
/// قبل ما نشعلو واحد: `docs/decisions_pending.md`.
abstract final class AppFeatures {
  /// تصحيح الجمل، تقييم النطق على الإنترنت، وشريك المحادثة. يحتاج الدوال
  /// في `functions/` منشورة (Blaze، المفاتيح، App Check).
  static bool ai = false;

  /// شنوّة يظهر كي [ai] مشعول. نبداو بالتصحيح وحدو (الجمل ونصوص الكتابة)؛ النطق بعد تجربة الـ50
  /// تسجيل. الخادم عندو مفاتيحو وحدو (`config/ai`).
  static Set<AiFeature> aiFeatures = {AiFeature.sentence, AiFeature.writing};

  /// الاشتراك وشاشتو. مطفي = الطلبة الكل عندهم كل شي مجاناً. مشعول =
  /// A0 مجاني، ومن A1 لـC1 والذكاء الاصطناعي بالاشتراك. يحتاج متجر
  /// حقيقي بلاصة `NoSubscriptions` (`docs/subscription_plan.md`).
  static bool subscription = false;
}
