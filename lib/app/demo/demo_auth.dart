import '../../features/auth/data/data_sources/in_memory_auth_data_source.dart';
import '../../features/auth/data/models/auth_user_model.dart';
import '../../features/auth/presentation/auth_form_defaults.dart';

const demoAuthForm = AuthFormDefaults(
  name: 'Benim Günlüğüm',
  email: 'benimgunlugum@masterfabric.co',
  password: 'demo1234',
  acceptsTerms: true,
);

class DemoAuthDataSource extends InMemoryAuthDataSource {
  DemoAuthDataSource() {
    addAccount(
      name: demoAuthForm.name,
      email: demoAuthForm.email,
      password: demoAuthForm.password,
    );
  }

  /// Lets the prefilled registration form open the existing demo account.
  @override
  Future<AuthUserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) => email == demoAuthForm.email && password == demoAuthForm.password
      ? signIn(email: email, password: password, rememberMe: true)
      : super.signUp(name: name, email: email, password: password);
}
