import 'dart:async';

import 'package:flutter/widgets.dart';

import '../services/subscription_service.dart';

/// اشتراك الطالب. يتعمل برك كي `AppFeatures.subscription` مشعول؛ بلاه كل
/// شي مجاني ([SubscriptionScope.hasPlus]).
///
/// هذا للعرض: حدود الذكاء الاصطناعي يلزم الخادم هو اللي يتثبّت من الاشتراك.
class SubscriptionController extends ChangeNotifier {
  SubscriptionController(this._service) {
    _changes = _service.changes.listen(_set);
    unawaited(refresh());
  }

  final SubscriptionService _service;
  late final StreamSubscription<bool> _changes;
  bool _disposed = false;

  bool get active => _active;
  bool _active = false;

  /// null = مازالت تتحمّل؛ فارغة = المتجر ما جاوبش.
  List<PlanOffer>? get offers => _offers;
  List<PlanOffer>? _offers;

  bool get busy => _busy;
  bool _busy = false;

  Future<void> refresh() async {
    try {
      _set(await _service.isActive());
    } on Exception catch (e) {
      // المتجر ما جاوبش: الحالة المعروفة تقعد كيما هي.
      debugPrint('Subscription: ${e.runtimeType}');
    }
  }

  Future<void> loadOffers() async {
    _offers = null;
    _notify();
    try {
      _offers = await _service.offers();
    } on Exception catch (e) {
      debugPrint('Subscription: ${e.runtimeType}');
      _offers = const [];
    }
    _notify();
  }

  Future<PurchaseOutcome> buy(PlanOffer offer) => _exclusive(() async {
    final outcome = await _service.buy(offer);
    if (outcome == PurchaseOutcome.done) _set(true);
    return outcome;
  }, PurchaseOutcome.failed);

  Future<bool> restore() => _exclusive(() async {
    final found = await _service.restore();
    if (found) _set(true);
    return found;
  }, false);

  /// عملية وحدة في نفس الوقت: ضغطتين ما يشريوش مرّتين.
  Future<T> _exclusive<T>(Future<T> Function() run, T failed) async {
    if (_busy) return failed;
    _busy = true;
    _notify();
    try {
      return await run();
    } on Exception catch (e) {
      debugPrint('Subscription: ${e.runtimeType}');
      return failed;
    } finally {
      _busy = false;
      _notify();
    }
  }

  void _set(bool active) {
    _active = active;
    _notify();
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_changes.cancel());
    super.dispose();
  }
}

class SubscriptionScope extends InheritedNotifier<SubscriptionController> {
  const SubscriptionScope({
    super.key,
    required SubscriptionController? controller,
    required super.child,
  }) : super(notifier: controller);

  /// null = الاشتراك مطفي: ما يظهر شي.
  static SubscriptionController? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SubscriptionScope>()?.notifier;

  /// الطالب عندو كل شي؟ بلا اشتراك في النسخة هذي: إيه، للكل.
  static bool hasPlus(BuildContext context) => maybeOf(context)?.active ?? true;

  /// المستويات المجانية؛ الباقي (والذكاء الاصطناعي) بالاشتراك.
  static const freeLevels = {'A0'};

  static bool isLevelOpen(BuildContext context, String levelCode) =>
      freeLevels.contains(levelCode) || hasPlus(context);
}
