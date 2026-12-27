enum PlanPeriod { monthly, yearly }

/// عرض من المتجر. السعر يجي من المتجر بعملة الطالب ديما: ما يتكتبش في
/// التطبيق.
class PlanOffer {
  const PlanOffer({
    required this.id,
    required this.period,
    required this.price,
    required this.priceMicros,
  });

  final String id;
  final PlanPeriod period;

  /// كيف يتعرض («12,99 €»).
  final String price;

  /// بالملايين (12.99 = 12990000)، باش نحسبو التوفير برك.
  final int priceMicros;
}

/// قدّاش يوفّر السنوي على 12 شهر، بالمئة (للأسفل)، ولا null كان ما فماش.
int? yearlySaving(List<PlanOffer> offers) {
  PlanOffer? of(PlanPeriod p) => offers.where((o) => o.period == p).firstOrNull;
  final month = of(PlanPeriod.monthly)?.priceMicros ?? 0;
  final year = of(PlanPeriod.yearly)?.priceMicros ?? 0;
  if (month <= 0 || year <= 0) return null;
  final percent = 100 - (year * 100 / (month * 12)).ceil();
  return percent > 0 ? percent : null;
}

enum PurchaseOutcome {
  done,

  /// الطالب سكّر نافذة المتجر: ما نقولو شي.
  cancelled,

  /// الدفع مازال ما تأكّدش (بطاقة تستنّى).
  pending,
  failed,
}

/// متجر الاشتراك. ما فماش تنفيذ حقيقي بعد (Google Play ولا RevenueCat):
/// `docs/subscription_plan.md`. في التستات نسخة مزيّفة.
abstract interface class SubscriptionService {
  /// يتبعث كي يتبدّل الاشتراك (تجديد، انتهاء، شراء على هاتف آخر).
  Stream<bool> get changes;

  /// لازم يجاوب من الذاكرة كي ما فماش إنترنت: false يسكّر المستويات من A1
  /// على طالب خلّص.
  Future<bool> isActive();

  /// فارغة كان المتجر ما يخدمش.
  Future<List<PlanOffer>> offers();

  Future<PurchaseOutcome> buy(PlanOffer offer);

  /// «استرجاع اشتراكي». يرجّع true كان لقى اشتراك خدّام.
  Future<bool> restore();
}

/// بلا متجر: ما فماش عروض، وما يتشرى شي.
class NoSubscriptions implements SubscriptionService {
  const NoSubscriptions();

  @override
  Stream<bool> get changes => const Stream.empty();
  @override
  Future<bool> isActive() async => false;
  @override
  Future<List<PlanOffer>> offers() async => const [];
  @override
  Future<PurchaseOutcome> buy(PlanOffer offer) async => PurchaseOutcome.failed;
  @override
  Future<bool> restore() async => false;
}
