import 'package:material_ui/material_ui.dart';

import '../localization.dart';

/// Captures the messenger so a message can be shown after an async gap.
void Function(String message) messengerOf(BuildContext context) {
  final messenger = ScaffoldMessenger.of(context);
  final closeLabel = context.l10n.okBtn;
  return (message) => messenger
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(milliseconds: 2500),
        persist: false,
        action: SnackBarAction(
          label: closeLabel,
          onPressed: messenger.hideCurrentSnackBar,
        ),
      ),
    );
}
