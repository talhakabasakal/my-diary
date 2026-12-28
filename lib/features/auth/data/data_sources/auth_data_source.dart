import '../models/auth_user_model.dart';

abstract interface class AuthDataSource {
  AuthUserModel? get currentUser;
  Stream<AuthUserModel?> watchUser();
  Future<AuthUserModel> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  });
  Future<AuthUserModel> signUp({
    required String name,
    required String email,
    required String password,
  });
  Future<void> sendPasswordReset(String email);
  Future<void> updateProfile({required String name, required String email});
  Future<void> signOut();
}
