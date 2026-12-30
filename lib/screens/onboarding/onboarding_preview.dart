import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show kReleaseMode;
import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/progress_store.dart';
import '../../l10n/l10n.dart';
import '../../models/progress_merge.dart';
import '../../services/preview_account.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../theme/app_colors.dart';

/// للمطوّر (debug): التطبيق من أوّلو كطالب جديد (المقدّمة، البداية، «عندي
/// حساب»، اختبار تحديد المستوى)، بتقدّم وحساب في الذاكرة برك. التقدّم
/// والحساب الحقيقيين ما يتمسّوش: هذا تطبيق كامل وحدو، ما يعرف عليهم شي.
/// يتسكّر وحدو كي توفى البداية (قبل التبويبات)، ولا بزرّ «خروج».
class OnboardingPreview extends StatefulWidget {
  const OnboardingPreview({super.key, required this.real});

  /// التقدّم الحقيقي: يتقرا برك (نسخة منو للدخول بـ«عندي حساب»).
  final ProgressController real;

  static Future<void> open(BuildContext context) async {
    if (kReleaseMode) return;
    final real = ProgressScope.of(context);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => OnboardingPreview(real: real)),
    );
  }

  @override
  State<OnboardingPreview> createState() => _OnboardingPreviewState();
}

class _OnboardingPreviewState extends State<OnboardingPreview> {
  final _navigator = GlobalKey<NavigatorState>();
  late final _progress = ProgressController(
    store: ProgressStore.memory(),
    clock: widget.real.clock,
  );
  late final _account = AccountController(
    PreviewAuth(),
    progress: _progress,
    backend: PreviewBackend({
      for (final part in SyncPart.values)
        part: jsonEncode(widget.real.store.exportPart(part)),
    }),
  );

  @override
  void dispose() {
    _account.dispose();
    _progress.dispose();
    super.dispose();
  }

  void _exit() {
    if (!mounted) return;
    final route = ModalRoute.of(context);
    if (route?.isCurrent ?? false) Navigator.of(context).pop();
  }

  /// زرّ الرجوع يرجع داخل التجربة الأوّل.
  Future<void> _back() async {
    final popped = await _navigator.currentState?.maybePop() ?? false;
    if (!popped) _exit();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) unawaited(_back());
      },
      child: Material(
        color: AppColors.black,
        child: Column(
          children: [
            SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsetsDirectional.only(start: 16, end: 4),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.devPreviewNote,
                        style: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: AppColors.rewardOnDark),
                      ),
                    ),
                    TextButton(
                      key: const ValueKey('preview-exit'),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.onDark,
                      ),
                      onPressed: _exit,
                      child: Text(l10n.devPreviewExit),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: DeutschMasterApp(
                  progress: _progress,
                  account: _account,
                  showSplash: true,
                  navigatorKey: _navigator,
                  onSetupDone: _exit,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
