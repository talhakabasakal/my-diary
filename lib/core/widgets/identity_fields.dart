import 'package:material_ui/material_ui.dart';

import '../localization.dart';
import '../validation.dart';

class NameField extends StatelessWidget {
  const NameField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    textCapitalization: TextCapitalization.words,
    textInputAction: TextInputAction.next,
    autofillHints: const [AutofillHints.name],
    validator: context.l10n.validateRequired,
    decoration: InputDecoration(
      labelText: context.l10n.fullNameLabel,
      prefixIcon: const Icon(Icons.person_outline, size: 20),
    ),
  );
}

class EmailField extends StatelessWidget {
  const EmailField({super.key, required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) => TextFormField(
    controller: controller,
    keyboardType: TextInputType.emailAddress,
    textInputAction: TextInputAction.next,
    autocorrect: false,
    autofillHints: const [AutofillHints.email],
    validator: context.l10n.validateEmail,
    decoration: InputDecoration(
      labelText: context.l10n.emailLabel,
      prefixIcon: const Icon(Icons.mail_outline, size: 20),
    ),
  );
}
