import '../../../../core/result.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class SignUp {
  const SignUp(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthUser>> call({
    required String name,
    required String email,
    required String password,
  }) => _repository.signUp(
    name: name.trim(),
    email: email.trim(),
    password: password,
  );
}
