import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/result.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/validation.dart';
import '../../../../core/widgets/app_logo.dart';
import '../../../../core/widgets/app_message.dart';
import '../../../../core/widgets/identity_fields.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../auth_form_defaults.dart';
import '../auth_messages.dart';
import '../view_models/auth_view_model.dart';
import '../widgets/auth_fields.dart';

class LoginView extends StatefulWidget {
  const LoginView({
    super.key,
    required this.createViewModel,
    this.defaults = const AuthFormDefaults(),
  });

  final AuthViewModel Function() createViewModel;
  final AuthFormDefaults defaults;

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.defaults.email);
  late final _password = TextEditingController(text: widget.defaults.password);
  bool _rememberMe = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel viewModel) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    final result = await viewModel.signIn(
      email: _email.text,
      password: _password.text,
      rememberMe: _rememberMe,
    );
    showMessage(switch (result) {
      Success(:final value) => l10n.snackWelcome(value.name),
      Failure(:final exception) => l10n.authError(exception),
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      body: SafeArea(
        child: ViewModelBuilder(
          create: widget.createViewModel,
          builder: (context, viewModel) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 80, 16, 24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 14,
                children: [
                  const Center(child: AppLogo()),
                  Column(
                    spacing: 4,
                    children: [
                      Text(l10n.appTitle, style: context.texts.headlineSmall),
                      Text(
                        l10n.loginSubtitle,
                        textAlign: TextAlign.center,
                        style: context.texts.bodyMedium?.copyWith(
                          color: context.colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 0),
                  EmailField(controller: _email),
                  PasswordField(
                    controller: _password,
                    label: l10n.passwordLabel,
                    validator: l10n.validateRequired,
                    onSubmitted: viewModel.isSubmitting
                        ? null
                        : () => _submit(viewModel),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CheckRow(
                          label: l10n.rememberMe,
                          value: _rememberMe,
                          onChanged: (value) =>
                              setState(() => _rememberMe = value),
                        ),
                      ),
                      Expanded(
                        child: Align(
                          alignment: AlignmentDirectional.centerEnd,
                          child: TextButton(
                            onPressed: () => context.go(Routes.forgotPassword),
                            child: Text(
                              l10n.forgotPassLink,
                              textAlign: TextAlign.end,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  AuthSubmitButton(
                    icon: Icons.login,
                    label: l10n.loginBtn,
                    isSubmitting: viewModel.isSubmitting,
                    onPressed: () => _submit(viewModel),
                  ),
                  AuthLinkRow(
                    prompt: l10n.noAccountPrompt,
                    label: l10n.registerLink,
                    onPressed: () => context.go(Routes.register),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
