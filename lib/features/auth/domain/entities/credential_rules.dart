abstract final class CredentialRules {
  static const minPasswordLength = 6;

  static bool isValidPassword(String password) =>
      password.length >= minPasswordLength;
}
