import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/use_cases/send_password_reset.dart';
import '../../domain/use_cases/sign_in.dart';
import '../../domain/use_cases/sign_up.dart';

class AuthViewModel extends ViewModel {
  AuthViewModel({
    required this._signIn,
    required this._signUp,
    required this._sendPasswordReset,
  });

  final SignIn _signIn;
  final SignUp _signUp;
  final SendPasswordReset _sendPasswordReset;

  bool _isSubmitting = false;
  String? _resetEmail;

  bool get isSubmitting => _isSubmitting;
  String? get resetEmail => _resetEmail;

  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) => _submit(
    () => _signIn(email: email, password: password, rememberMe: rememberMe),
  );

  Future<Result<AuthUser>> signUp({
    required String name,
    required String email,
    required String password,
  }) => _submit(() => _signUp(name: name, email: email, password: password));

  Future<Result<void>> sendPasswordReset(String email) => _submit(() async {
    final result = await _sendPasswordReset(email);
    if (result is Success) _resetEmail = email.trim();
    return result;
  });

  Future<Result<T>> _submit<T>(Future<Result<T>> Function() action) async {
    _isSubmitting = true;
    notifyListeners();
    final result = await action();
    _isSubmitting = false;
    notifyListeners();
    return result;
  }
}
