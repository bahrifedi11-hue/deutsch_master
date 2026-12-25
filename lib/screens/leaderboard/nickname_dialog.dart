import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../models/leaderboard.dart';
import '../../state/leaderboard_controller.dart';

/// يختار الاسم المستعار. فارغ = الاسم العشوائي ([fallback]).
class NicknameDialog extends StatefulWidget {
  const NicknameDialog({
    super.key,
    required this.controller,
    required this.profile,
    required this.fallback,
  });

  final LeaderboardController controller;
  final LeaderboardProfile profile;
  final String fallback;

  static Future<void> show(
    BuildContext context, {
    required LeaderboardController controller,
    required LeaderboardProfile profile,
    required String fallback,
  }) => showDialog<void>(
    context: context,
    builder: (_) => NicknameDialog(
      controller: controller,
      profile: profile,
      fallback: fallback,
    ),
  );

  @override
  State<NicknameDialog> createState() => _NicknameDialogState();
}

class _NicknameDialogState extends State<NicknameDialog> {
  late final _text = TextEditingController(text: widget.profile.nickname);
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_busy) return;
    final l10n = context.l10n;
    final name = cleanNickname(_text.text);
    final problem = switch (nicknameProblem(name)) {
      null => null,
      NicknameProblem.length => l10n.nicknameLength,
      NicknameProblem.characters => l10n.nicknameCharacters,
      NicknameProblem.forbidden => l10n.nicknameForbidden,
    };
    setState(() {
      _error = problem;
      _busy = problem == null;
    });
    if (problem != null) return;
    final ok = await widget.controller.saveProfile(
      widget.profile.copyWith(nickname: name),
    );
    if (!mounted) return;
    if (ok) return Navigator.of(context).pop();
    setState(() {
      _busy = false;
      _error = l10n.leaderboardSaveFailed;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.leaderboardName),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.leaderboardNameHint(widget.fallback)),
          const SizedBox(height: 12),
          TextField(
            key: const ValueKey('nickname-field'),
            controller: _text,
            enabled: !_busy,
            autocorrect: false,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _save(),
            decoration: InputDecoration(
              labelText: l10n.leaderboardName,
              errorText: _error,
              errorMaxLines: 4,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: _busy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const ValueKey('nickname-save'),
          onPressed: _busy ? null : _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
