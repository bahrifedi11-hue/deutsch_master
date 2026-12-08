import 'package:material_ui/material_ui.dart';

import '../l10n/arabic_count.dart';
import '../services/speech_recognizer.dart';
import '../theme/app_colors.dart';
import 'app_card.dart';
import 'german_text.dart';

final _google = GermanText.isolate('Google');
final _deutsch = GermanText.isolate('Deutsch');
final _play = GermanText.isolate('Play');

/// شنوّة يعمل الطالب كي التعرّف على الكلام ما يخدمش، حسب السبب.
String speechProblemText(SpeechStatus status) => switch (status) {
  SpeechStatus.noPermission =>
    'لم تسمح باستعمال الميكروفون. افتح إعدادات الهاتف، ثم التطبيقات، ثم '
        'هذا التطبيق، ثم الأذونات، واسمح بالميكروفون، ثم حاول مرّة أخرى.',
  SpeechStatus.noService =>
    'لا توجد على هذا الهاتف خدمة للتعرّف على الكلام. ثبّت تطبيق $_google '
        'أو حدّثه من متجر $_play، ثم حاول مرّة أخرى.',
  SpeechStatus.noGerman =>
    'اللغة الألمانية غير مثبّتة في خدمة التعرّف على الكلام. افتح إعدادات '
        'تطبيق $_google، ثم الصوت، وأضف اللغة الألمانية ($_deutsch)، ثم '
        'حاول مرّة أخرى.',
  SpeechStatus.noResponse =>
    'خدمة التعرّف على الكلام لا تستجيب على هذا الهاتف. تأكّد من أنّ تطبيق '
        '$_google مثبّت ومحدّث، ومن اتصالك بالإنترنت، ثم حاول مرّة أخرى.',
  SpeechStatus.ready => '',
};

/// الرسالة كي ما جا حتى كلام في وقت الاستماع.
String get speechNoResponseText {
  final wait = countOf(
    GuardedRecognizer.responseTimeout.inSeconds,
    Nouns.second,
    oblique: true,
  );
  return 'لم يصل أي صوت خلال $wait. تكلّم بصوت واضح قريباً من الميكروفون، '
      'وتأكّد من اتصالك بالإنترنت، ثم حاول مرّة أخرى.';
}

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
                  label: const Text('حاول مرّة أخرى'),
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
