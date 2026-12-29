import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/l10n.dart';
import '../models/journey.dart';
import '../theme/app_colors.dart';
import '../theme/app_tokens.dart';

/// جملة تشجيع قصيرة من مرحلة المستوى [levelCode]: لافتة صغيرة في وسط
/// الصفحة، موش نافذة. [seed] يختار الجملة، ونفس الـ seed يعطي نفسها.
class CheerBanner extends StatelessWidget {
  const CheerBanner({
    super.key,
    required this.levelCode,
    required this.kind,
    required this.seed,
  });

  final String levelCode;
  final CheerKind kind;
  final int seed;

  /// رقم ثابت من معرّف درس ولا مهمّة.
  static int seedOf(String id) => id.codeUnits.fold(0, (a, b) => a + b);

  @override
  Widget build(BuildContext context) => Container(
    key: ValueKey('cheer-${kind.name}'),
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
    decoration: BoxDecoration(
      color: AppColors.goldSoft,
      borderRadius: AppRadius.cardAll,
    ),
    child: Row(
      children: [
        SvgPicture.asset(
          'assets/journey/student.svg',
          width: 26,
          height: 40,
          excludeFromSemantics: true,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            context.l10n.cheer(JourneyStage.of(levelCode), kind, seed),
            style: Theme.of(context).textTheme.titleSmall,
          ),
        ),
      ],
    ),
  );
}
