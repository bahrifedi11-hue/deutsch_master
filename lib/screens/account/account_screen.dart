import 'package:material_ui/material_ui.dart';

import '../../l10n/l10n.dart';
import '../../services/auth_service.dart';
import '../../state/account_controller.dart';
import '../../state/progress_controller.dart';
import '../../state/sync_controller.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_tokens.dart';
import '../../widgets/app_card.dart';
import '../../widgets/brand.dart';
import '../../widgets/step_layout.dart';
import 'sync_card.dart';
import '../../widgets/page_width.dart';

/// الحساب الاختياري: الدخول والتسجيل كان الطالب برّا، وإدارة الحساب
/// (تأكيد البريد، الخروج، الحذف) كان داخل.
class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key, this.restoring = false});

  /// من البداية («عندي حساب»): كي يوصل تقدّم الحساب، الشاشة تتسكّر وحدها.
  final bool restoring;

  static Future<void> open(BuildContext context, {bool restoring = false}) =>
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => AccountScreen(restoring: restoring),
        ),
      );

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _registering = false;
  bool _busy = false;

  /// آخر رسالة: نجاح ولا خطأ.
  ({bool good, String text})? _message;

  SyncController? _sync;
  bool _closing = false;

  /// دخل والحساب ما فيهش تقدّم: يكمّل البداية عادي.
  bool _noProgress = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!widget.restoring) return;
    final sync = AccountScope.maybeOf(context)?.sync;
    if (sync == _sync) return;
    _sync?.removeListener(_onSync);
    _sync = sync?..addListener(_onSync);
    // داخل من قبل (الشبكة كانت مقطوعة مثلاً): الحالة الحالية تتحسب زادة.
    WidgetsBinding.instance.addPostFrameCallback((_) => _onSync());
  }

  void _onSync() {
    if (!mounted || _closing) return;
    if (_sync?.status != SyncStatus.synced) {
      if (_noProgress) setState(() => _noProgress = false);
      return;
    }
    final progress = ProgressScope.of(context);
    if (!progress.onboardingDone || progress.placementRequired) {
      setState(() => _noProgress = true);
      return;
    }
    _closing = true;
    final done = context.l10n.accountRestored;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).popUntil((route) => route.isFirst);
    messenger.showSnackBar(SnackBar(content: Text(done)));
  }

  @override
  void dispose() {
    _sync?.removeListener(_onSync);
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  /// يعمل [action] مرّة وحدة في الوقت، ويورّي [done] ولا سبب الفشل.
  Future<bool> _run(Future<void> Function() action, {String? done}) async {
    if (_busy) return false;
    final l10n = context.l10n;
    setState(() {
      _busy = true;
      _message = null;
    });
    ({bool good, String text})? message;
    var ok = false;
    try {
      await action();
      ok = true;
      if (done != null) message = (good: true, text: done);
    } on AuthFailure catch (e) {
      final text = l10n.authProblem(e.problem);
      if (text != null) message = (good: false, text: text);
    }
    if (!mounted) return ok;
    setState(() {
      _busy = false;
      _message = message;
    });
    return ok;
  }

  void _fail(String text) =>
      setState(() => _message = (good: false, text: text));

  String get _language => Localizations.localeOf(context).languageCode;

  Future<void> _submit(AccountController account) async {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      return _fail(context.l10n.accountFillBoth);
    }
    final language = _language;
    final ok = await _run(
      () => _registering
          ? account.register(_email.text, _password.text, language)
          : account.signIn(_email.text, _password.text),
    );
    if (ok) _password.clear();
  }

  Future<void> _forgot(AccountController account) async {
    if (_email.text.trim().isEmpty) {
      return _fail(context.l10n.accountEmailFirst);
    }
    final language = _language;
    await _run(
      () => account.sendPasswordReset(_email.text, language),
      done: context.l10n.accountResetSent,
    );
  }

  Future<void> _checkVerified(AccountController account) async {
    final l10n = context.l10n;
    final ok = await _run(account.reload);
    if (!ok || !mounted) return;
    if (account.user?.emailVerified == false) _fail(l10n.accountNotVerifiedYet);
  }

  Future<void> _delete(AccountController account, AuthUser user) async {
    final done = context.l10n.accountDeleted;
    final confirmed = await showDialog<({String? password})>(
      context: context,
      builder: (_) => _DeleteDialog(usesPassword: user.usesPassword),
    );
    if (confirmed == null || !mounted) return;
    await _run(
      () => account.deleteAccount(password: confirmed.password),
      done: done,
    );
  }

  @override
  Widget build(BuildContext context) {
    final account = AccountScope.maybeOf(context);
    final user = account?.user;
    // حساب جديد تصنع توّا: ما فماش تقدّم نستنّاوه.
    final message =
        _message ??
        (_noProgress && !_registering && user != null
            ? (good: false, text: context.l10n.accountNoProgress)
            : null);
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.accountTitle)),
      body: PageBody(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (account != null)
                    ...(user == null
                        ? _signedOut(context, account)
                        : _signedIn(context, account, user)),
                ],
              ),
            ),
            // ثابتة تحت القائمة: الطالب يشوفها وين ما كان في الصفحة.
            if (_busy)
              const Padding(
                padding: EdgeInsets.all(12),
                child: Center(child: CircularProgressIndicator()),
              ),
            if (message != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Semantics(
                  liveRegion: true,
                  child: ResultBanner(
                    good: message.good,
                    text: message.text,
                    textKey: const ValueKey('account-message'),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  List<Widget> _signedOut(BuildContext context, AccountController account) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return [
      _AccountPanel(
        title: _registering ? l10n.accountRegister : l10n.accountSignIn,
        body: l10n.accountOptional,
      ),
      const SizedBox(height: 16),
      AppCard(
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const ValueKey('account-email'),
                controller: _email,
                enabled: !_busy,
                textDirection: TextDirection.ltr,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                autofillHints: const [AutofillHints.email],
                decoration: InputDecoration(
                  labelText: l10n.accountEmail,
                  prefixIcon: const Icon(Icons.mail_outline),
                ),
              ),
              const SizedBox(height: 12),
              _PasswordField(
                key: const ValueKey('account-password'),
                controller: _password,
                enabled: !_busy,
                isNew: _registering,
                helper: _registering ? l10n.accountPasswordHint : null,
                onSubmitted: () => _submit(account),
              ),
              const SizedBox(height: 16),
              StepButton(
                key: const ValueKey('account-submit'),
                label: _registering ? l10n.accountRegister : l10n.accountSignIn,
                onPressed: _busy ? null : () => _submit(account),
              ),
              if (!_registering)
                TextButton(
                  key: const ValueKey('account-forgot'),
                  onPressed: _busy ? null : () => _forgot(account),
                  child: Text(l10n.accountForgot),
                ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Expanded(child: Divider()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(l10n.accountOr, style: textTheme.bodySmall),
                  ),
                  const Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                key: const ValueKey('account-google'),
                onPressed: _busy ? null : () => _run(account.signInWithGoogle),
                icon: const Icon(Icons.login),
                label: Text(l10n.accountGoogle),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 4),
      TextButton(
        key: const ValueKey('account-switch'),
        onPressed: _busy
            ? null
            : () => setState(() {
                _registering = !_registering;
                _message = null;
              }),
        child: Text(
          _registering ? l10n.accountHaveOne : l10n.accountHaveNone,
          textAlign: TextAlign.center,
        ),
      ),
      const SizedBox(height: 12),
      Text(l10n.accountPrivacy, style: textTheme.bodySmall),
    ];
  }

  List<Widget> _signedIn(
    BuildContext context,
    AccountController account,
    AuthUser user,
  ) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return [
      _AccountPanel(title: l10n.accountSignedInAs, email: user.email),
      if (account.sync case final sync?) ...[
        const SizedBox(height: 12),
        SyncCard(sync: sync),
      ],
      if (!user.emailVerified) ...[
        const SizedBox(height: 12),
        AppCard(
          key: const ValueKey('account-verify'),
          tone: CardTone.gold,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.mark_email_unread_outlined,
                    color: AppColors.reward,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      l10n.accountVerifyNote,
                      style: textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                key: const ValueKey('account-verified'),
                onPressed: _busy ? null : () => _checkVerified(account),
                child: Text(l10n.accountVerifyDone),
              ),
              TextButton(
                key: const ValueKey('account-resend'),
                onPressed: _busy
                    ? null
                    : () {
                        final language = _language;
                        _run(
                          () => account.sendVerification(language),
                          done: l10n.accountVerifySent,
                        );
                      },
                child: Text(l10n.accountVerifyResend),
              ),
            ],
          ),
        ),
      ],
      const SizedBox(height: 16),
      OutlinedButton.icon(
        key: const ValueKey('account-sign-out'),
        onPressed: _busy ? null : () => _run(account.signOut),
        icon: const Icon(Icons.logout),
        label: Text(l10n.accountSignOut),
      ),
      const SizedBox(height: 8),
      TextButton.icon(
        key: const ValueKey('account-delete'),
        onPressed: _busy ? null : () => _delete(account, user),
        icon: const Icon(Icons.delete_outline),
        label: Text(l10n.accountDelete),
      ),
    ];
  }
}

/// أعلى الشاشة: بطاقة سوداء بالشعار، والعنوان، والشرح ولا بريد الحساب.
class _AccountPanel extends StatelessWidget {
  const _AccountPanel({required this.title, this.body, this.email});

  final String title;
  final String? body;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return BrandPanel(
      borderRadius: BorderRadius.circular(AppRadius.hero),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 44),
      child: Column(
        children: [
          const BrandMark(width: 88),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(color: AppColors.onDark),
          ),
          if (body case final body?) ...[
            const SizedBox(height: 6),
            Text(
              body,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: AppColors.onDarkMuted,
              ),
            ),
          ],
          if (email case final email?) ...[
            const SizedBox(height: 6),
            Text(
              email,
              key: const ValueKey('account-user-email'),
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              style: textTheme.bodyLarge?.copyWith(
                color: AppColors.rewardOnDark,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// تأكيد حذف الحساب، بكلمة السر كان الحساب بالبريد. يرجّع null كي يتلغى.
class _DeleteDialog extends StatefulWidget {
  const _DeleteDialog({required this.usesPassword});

  final bool usesPassword;

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _password = TextEditingController();

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _confirm() =>
      Navigator.of(context)
          .pop((password: widget.usesPassword ? _password.text : null));

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ready = !widget.usesPassword || _password.text.isNotEmpty;
    return AlertDialog(
      scrollable: true,
      title: Text(l10n.accountDeleteTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.accountDeleteBody),
          const SizedBox(height: 12),
          if (widget.usesPassword)
            _PasswordField(
              key: const ValueKey('account-delete-password'),
              controller: _password,
              onSubmitted: () {
                if (ready) _confirm();
              },
            )
          else
            Text(l10n.accountDeleteGoogle),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          key: const ValueKey('account-delete-confirm'),
          onPressed: ready ? _confirm : null,
          child: Text(l10n.accountDelete),
        ),
      ],
    );
  }
}

class _PasswordField extends StatefulWidget {
  const _PasswordField({
    super.key,
    required this.controller,
    required this.onSubmitted,
    this.enabled = true,
    this.isNew = false,
    this.helper,
  });

  final TextEditingController controller;
  final VoidCallback onSubmitted;
  final bool enabled;
  final bool isNew;
  final String? helper;

  @override
  State<_PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<_PasswordField> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return TextField(
      controller: widget.controller,
      enabled: widget.enabled,
      obscureText: !_visible,
      textDirection: TextDirection.ltr,
      autocorrect: false,
      enableSuggestions: false,
      textInputAction: TextInputAction.done,
      autofillHints: [
        widget.isNew ? AutofillHints.newPassword : AutofillHints.password,
      ],
      onSubmitted: (_) => widget.onSubmitted(),
      decoration: InputDecoration(
        labelText: l10n.accountPassword,
        prefixIcon: const Icon(Icons.lock_outline),
        helperText: widget.helper,
        helperMaxLines: 3,
        suffixIcon: IconButton(
          tooltip: _visible
              ? l10n.accountHidePassword
              : l10n.accountShowPassword,
          onPressed: () => setState(() => _visible = !_visible),
          icon: Icon(
            _visible
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),
      ),
    );
  }
}
