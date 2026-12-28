import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/result.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_message.dart';
import '../../../../core/widgets/identity_fields.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../auth_form_defaults.dart';
import '../auth_messages.dart';
import '../view_models/auth_view_model.dart';
import '../widgets/auth_fields.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({
    super.key,
    required this.createViewModel,
    this.defaults = const AuthFormDefaults(),
  });

  final AuthViewModel Function() createViewModel;
  final AuthFormDefaults defaults;

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.defaults.email);

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel viewModel) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    final result = await viewModel.sendPasswordReset(_email.text);
    showMessage(switch (result) {
      Success() => l10n.snackResetSent,
      Failure(:final exception) => l10n.authError(exception),
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    return Scaffold(
      appBar: AppBar(),
      body: ViewModelBuilder(
        create: widget.createViewModel,
        builder: (context, viewModel) {
          final resetEmail = viewModel.resetEmail;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 30, 16, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 14,
                children: [
                  Center(
                    child: CircleAvatar(
                      radius: 32,
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      child: const Icon(Icons.lock_reset, size: 32),
                    ),
                  ),
                  Text(
                    l10n.forgotHeadline,
                    textAlign: TextAlign.center,
                    style: context.texts.headlineSmall,
                  ),
                  Text(
                    l10n.forgotSubtitle,
                    textAlign: TextAlign.center,
                    style: context.texts.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  if (resetEmail != null)
                    _ResetSentCard(email: resetEmail)
                  else ...[
                    EmailField(controller: _email),
                    AuthSubmitButton(
                      icon: Icons.send_outlined,
                      label: l10n.sendResetBtn,
                      isSubmitting: viewModel.isSubmitting,
                      onPressed: () => _submit(viewModel),
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ResetSentCard extends StatelessWidget {
  const _ResetSentCard({required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final status = context.statusColors;
    return AppCard(
      style: AppCardStyle.outlined,
      color: context.colors.surfaceContainerLow,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 12,
        children: [
          Center(
            child: CircleAvatar(
              radius: 24,
              backgroundColor: status.successContainer,
              foregroundColor: status.onSuccessContainer,
              child: const Icon(Icons.check_circle_outline, size: 28),
            ),
          ),
          Text(
            l10n.resetSentTitle,
            textAlign: TextAlign.center,
            style: context.texts.titleMedium,
          ),
          Text(
            l10n.resetSentDesc(email),
            textAlign: TextAlign.center,
            style: context.texts.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
          FilledButton(
            onPressed: () => context.go(Routes.login),
            child: Text(l10n.backToLoginBtn),
          ),
        ],
      ),
    );
  }
}
