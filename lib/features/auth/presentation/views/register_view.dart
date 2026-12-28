import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/result.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_message.dart';
import '../../../../core/widgets/identity_fields.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../auth_form_defaults.dart';
import '../auth_messages.dart';
import '../view_models/auth_view_model.dart';
import '../widgets/auth_fields.dart';

class RegisterView extends StatefulWidget {
  const RegisterView({
    super.key,
    required this.createViewModel,
    this.defaults = const AuthFormDefaults(),
  });

  final AuthViewModel Function() createViewModel;
  final AuthFormDefaults defaults;

  @override
  State<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends State<RegisterView> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.defaults.name);
  late final _email = TextEditingController(text: widget.defaults.email);
  late final _password = TextEditingController(text: widget.defaults.password);
  late final _confirmation = TextEditingController(
    text: widget.defaults.password,
  );
  late bool _acceptsTerms = widget.defaults.acceptsTerms;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  Future<void> _submit(AuthViewModel viewModel) async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    if (!_acceptsTerms) return showMessage(l10n.termsRequired);
    final result = await viewModel.signUp(
      name: _name.text,
      email: _email.text,
      password: _password.text,
    );
    showMessage(switch (result) {
      Success(:final value) => l10n.snackRegistered(value.name),
      Failure(:final exception) => l10n.authError(exception),
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(),
      body: ViewModelBuilder(
        create: widget.createViewModel,
        builder: (context, viewModel) => SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 14,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      l10n.registerHeadline,
                      style: context.texts.headlineSmall,
                    ),
                    Text(
                      l10n.registerSubtitle,
                      style: context.texts.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                NameField(controller: _name),
                EmailField(controller: _email),
                PasswordField(
                  controller: _password,
                  label: l10n.passwordLabel,
                  validator: l10n.validateNewPassword,
                  isNew: true,
                ),
                PasswordField(
                  controller: _confirmation,
                  label: l10n.confirmPassLabel,
                  icon: Icons.verified_user_outlined,
                  canReveal: false,
                  isNew: true,
                  validator: (value) =>
                      value == _password.text ? null : l10n.snackPassMismatch,
                ),
                CheckRow(
                  label: l10n.termsText,
                  value: _acceptsTerms,
                  onChanged: (value) => setState(() => _acceptsTerms = value),
                ),
                AuthSubmitButton(
                  icon: Icons.person_add_outlined,
                  label: l10n.registerBtn,
                  isSubmitting: viewModel.isSubmitting,
                  onPressed: () => _submit(viewModel),
                ),
                AuthLinkRow(
                  prompt: l10n.hasAccountPrompt,
                  label: l10n.loginLink,
                  onPressed: () => context.go(Routes.login),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
