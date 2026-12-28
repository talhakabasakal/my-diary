import '../../../../core/result.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class SignIn {
  const SignIn(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser>> call({
    required String email,
    required String password,
    required bool rememberMe,
  }) => _repository.signIn(
    email: email.trim(),
    password: password,
    rememberMe: rememberMe,
  );
}
