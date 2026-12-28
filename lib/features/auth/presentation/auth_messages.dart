import '../../../l10n/app_localizations.dart';
import '../domain/entities/auth_exception.dart';
import '../domain/entities/credential_rules.dart';

extension AuthMessages on AppLocalizations {
  String authError(Exception exception) => switch (exception) {
    AuthException(error: AuthError.invalidCredentials) => invalidCredentials,
    AuthException(error: AuthError.emailInUse) => emailInUse,
    _ => genericError,
  };

  String? validateNewPassword(String? value) =>
      CredentialRules.isValidPassword(value ?? '')
      ? null
      : passwordTooShort(CredentialRules.minPasswordLength);
}
