import '../../../../core/id.dart';
import '../../../../core/observable_value.dart';
import '../../domain/entities/auth_exception.dart';
import '../models/auth_user_model.dart';
import 'auth_data_source.dart';

typedef _Account = ({AuthUserModel user, String password});

/// Development stand-in until the Supabase data source is added.
/// Accounts are lost when the app closes and no reset e-mail is sent.
class InMemoryAuthDataSource implements AuthDataSource {
  final ObservableValue<AuthUserModel?> _user = ObservableValue(null);
  final Map<String, _Account> _accounts = {};

  @override
  AuthUserModel? get currentUser => _user.value;

  @override
  Stream<AuthUserModel?> watchUser() => _user.watch();

  @override
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) async {
    final account = _accounts[email.toLowerCase()];
    if (account == null || account.password != password) {
      throw const AuthException(AuthError.invalidCredentials);
    }
    return _user.value = account.user;
  }

  @override
  Future<AuthUserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    addAccount(name: name, email: email, password: password);
    return signIn(email: email, password: password, rememberMe: true);
  }

  void addAccount({
    required String name,
    required String email,
    required String password,
  }) {
    final key = email.toLowerCase();
    if (_accounts.containsKey(key)) {
      throw const AuthException(AuthError.emailInUse);
    }
    _accounts[key] = (
      user: AuthUserModel(id: newId(), name: name, email: email),
      password: password,
    );
  }

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> updateProfile({
    required String name,
    required String email,
  }) async {
    final user = _user.value;
    final account = _accounts[user?.email.toLowerCase()];
    if (user == null || account == null) {
      throw const AuthException(AuthError.signedOut);
    }
    final oldKey = user.email.toLowerCase();
    final newKey = email.toLowerCase();
    if (newKey != oldKey && _accounts.containsKey(newKey)) {
      throw const AuthException(AuthError.emailInUse);
    }
    final updated = AuthUserModel(id: user.id, name: name, email: email);
    _accounts.remove(oldKey);
    _accounts[newKey] = (user: updated, password: account.password);
    _user.value = updated;
  }

  @override
  Future<void> signOut() async => _user.value = null;
}
