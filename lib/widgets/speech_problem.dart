import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../services/speech_recognizer.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'german_text.dart';

final _google = GermanText.isolate('Google');
final _deutsch = GermanText.isolate('Deutsch');
final _play = GermanText.isolate('Play');

/// شنوّة يعمل الطالب كي التعرّف على الكلام ما يخدمش، حسب السبب.
String speechProblemText(AppLocalizations l10n, SpeechStatus status) =>
    switch (status) {
      SpeechStatus.noPermission => l10n.speechNoPermission,
      SpeechStatus.noService => l10n.speechNoService(_google, _play),
      SpeechStatus.noGerman => l10n.speechNoGerman(_google, _deutsch),
      SpeechStatus.noResponse => l10n.speechServiceNoResponse(_google),
      SpeechStatus.ready => '',
    };

/// الرسالة كي ما جا حتى كلام في وقت الاستماع.
String speechNoResponseText(AppLocalizations l10n) => l10n.speechNoSound(
  l10n.countSecondsOblique(GuardedRecognizer.responseTimeout.inSeconds),
);

/// بطاقة المشكل: السبب وشنوّة يعمل، و«حاول مرّة أخرى»، و[skipLabel] كان
/// الشاشة ما عندهاش زرّ تجاوز متاعها.
class SpeechProblemCard extends StatelessWidget {
  const SpeechProblemCard({
    super.key,
    required this.text,
    required this.onRetry,
    this.onSkip,
    this.skipLabel = '',
  });

  final String text;
  final VoidCallback onRetry;
  final VoidCallback? onSkip;
  final String skipLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return AppCard(
      tone: CardTone.gold,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(Icons.mic_off_outlined, color: AppColors.reward),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  text,
                  key: const ValueKey('speech-problem'),
                  style: textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const ValueKey('speech-retry'),
                  onPressed: onRetry,
                  icon: const Icon(Icons.refresh),
                  label: Text(context.l10n.speechRetry),
                ),
              ),
              if (onSkip != null) ...[
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    key: const ValueKey('speech-skip'),
                    onPressed: onSkip,
                    child: Text(skipLabel),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
