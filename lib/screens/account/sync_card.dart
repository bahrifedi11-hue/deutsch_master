import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../state/sync_controller.dart';
import '../../theme/app_colors.dart';
import '../../widgets/app_card.dart';

/// سطر حالة المزامنة، بأيقونة.
class SyncStatusLine extends StatelessWidget {
  const SyncStatusLine({super.key, required this.sync, this.full = false});

  final SyncController sync;

  /// في شاشة الحساب: النص الكامل كي التقدّم متاع حساب آخر.
  final bool full;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: sync,
    builder: (context, _) {
      final l10n = context.l10n;
      final (icon, color, text) = switch (sync.status) {
        SyncStatus.off || SyncStatus.syncing => (
          Icons.cloud_sync_outlined,
          AppColors.locked,
          l10n.syncSaving,
        ),
        SyncStatus.synced => (
          Icons.cloud_done_outlined,
          AppColors.done,
          l10n.syncSaved,
        ),
        SyncStatus.waiting => (
          Icons.cloud_off_outlined,
          AppColors.locked,
          l10n.syncWaiting,
        ),
        SyncStatus.failed => (
          Icons.sync_problem_outlined,
          AppColors.locked,
          l10n.syncFailed,
        ),
        SyncStatus.updateNeeded => (
          Icons.system_update_outlined,
          AppColors.reward,
          l10n.syncUpdateNeeded,
        ),
        SyncStatus.otherAccount => (
          Icons.people_outline,
          AppColors.reward,
          full ? l10n.syncOther : l10n.syncOtherShort,
        ),
      };
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              key: const ValueKey('sync-status'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      );
    },
  );
}

/// في شاشة الحساب: حالة الحفظ، «احفظ الآن»، والاختيار كي التقدّم على الهاتف
/// متاع حساب آخر.
class SyncCard extends StatefulWidget {
  const SyncCard({super.key, required this.sync});

  final SyncController sync;

  @override
  State<SyncCard> createState() => _SyncCardState();
}

class _SyncCardState extends State<SyncCard> {
  bool _busy = false;
  bool _replaceFailed = false;

  Future<void> _run(Future<void> Function() action) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _replaceFailed = false;
    });
    await action();
    if (mounted) setState(() => _busy = false);
  }

  Future<void> _replace() async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        scrollable: true,
        title: Text(l10n.syncReplaceTitle),
        content: Text(l10n.syncReplaceBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            key: const ValueKey('sync-replace-confirm'),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.syncReplaceConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _run(() async {
      final ok = await widget.sync.useAccountProgress();
      if (mounted) _replaceFailed = !ok;
    });
  }

  @override
  Widget build(BuildContext context) {
    final sync = widget.sync;
    return ListenableBuilder(
      listenable: sync,
      builder: (context, _) {
        final l10n = context.l10n;
        final other = sync.status == SyncStatus.otherAccount;
        final busy = _busy || sync.status == SyncStatus.syncing;
        return AppCard(
          key: const ValueKey('sync-card'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              CardTitle(icon: Icons.cloud_outlined, title: l10n.syncTitle),
              const SizedBox(height: 10),
              SyncStatusLine(sync: sync, full: true),
              const SizedBox(height: 12),
              if (other) ...[
                OutlinedButton(
                  key: const ValueKey('sync-add'),
                  onPressed: busy ? null : () => _run(sync.addPhoneProgress),
                  child: Text(l10n.syncOtherAdd, textAlign: TextAlign.center),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  key: const ValueKey('sync-replace'),
                  onPressed: busy ? null : _replace,
                  child: Text(
                    l10n.syncOtherReplace,
                    textAlign: TextAlign.center,
                  ),
                ),
                if (_replaceFailed) ...[
                  const SizedBox(height: 8),
                  Text(
                    l10n.syncReplaceFailed,
                    key: const ValueKey('sync-replace-failed'),
                  ),
                ],
              ] else if (sync.status != SyncStatus.updateNeeded)
                OutlinedButton(
                  key: const ValueKey('sync-now'),
                  onPressed: busy ? null : () => _run(sync.sync),
                  child: Text(l10n.syncNow, textAlign: TextAlign.center),
                ),
            ],
          ),
        );
      },
    );
  }
}
