import '../l10n/app_localizations.dart';

final _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

extension FieldValidation on AppLocalizations {
  String? validateRequired(String? value) =>
      value == null || value.trim().isEmpty ? requiredField : null;

  String? validateEmail(String? value) =>
      validateRequired(value) ??
      (_emailPattern.hasMatch((value ?? '').trim()) ? null : invalidEmail);
}
