import '../../../../core/result.dart';
import '../entities/auth_user.dart';

abstract interface class AuthRepository {
  Stream<Result<AuthUser?>> watchUser();
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  });
  Future<Result<AuthUser>> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<Result<void>> sendPasswordReset(String email);
  Future<Result<void>> updateProfile({
    required String name,
    required String email,
  });
  Future<Result<void>> signOut();
}
