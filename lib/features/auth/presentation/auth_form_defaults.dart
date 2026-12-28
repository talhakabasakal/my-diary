class AuthFormDefaults {
  const AuthFormDefaults({
    this.name = '',
    this.email = '',
    this.password = '',
    this.acceptsTerms = false,
  });

  final String name;
  final String email;
  final String password;
  final bool acceptsTerms;
}
