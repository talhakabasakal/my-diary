import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/identity_fields.dart';
import '../../../auth/domain/entities/auth_user.dart';

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({super.key, required this.user, required this.onSave});

  final AuthUser user;
  final void Function(String name, String email) onSave;

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.user.name);
  late final _email = TextEditingController(text: widget.user.email);

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSave(_name.text, _email.text);
    }
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 14,
      children: [
        SheetHeader(title: context.l10n.editProfileTitle),
        NameField(controller: _name),
        EmailField(controller: _email),
        Row(
          spacing: 10,
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(context.l10n.cancelBtn),
              ),
            ),
            Expanded(
              child: FilledButton(
                onPressed: _submit,
                child: Text(context.l10n.saveProfileBtn),
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
