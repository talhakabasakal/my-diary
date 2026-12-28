enum AuthError { invalidCredentials, emailInUse, signedOut }

class AuthException implements Exception {
  const AuthException(this.error);

  final AuthError error;
}
