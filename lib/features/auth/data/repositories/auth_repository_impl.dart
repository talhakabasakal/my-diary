import '../../../../core/result.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../data_sources/auth_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final AuthDataSource _dataSource;

  @override
  Stream<Result<AuthUser?>> watchUser() =>
      _dataSource.watchUser().toResults((user) => user?.toEntity());

  @override
  Future<Result<AuthUser>> signIn({
    required String email,
    required String password,
    required bool rememberMe,
  }) => guard(() async {
    final user = await _dataSource.signIn(
      email: email,
      password: password,
      rememberMe: rememberMe,
    );
    return user.toEntity();
  });

  @override
  Future<Result<AuthUser>> signUp({
    required String name,
    required String email,
    required String password,
  }) => guard(() async {
    final user = await _dataSource.signUp(
      name: name,
      email: email,
      password: password,
    );
    return user.toEntity();
  });

  @override
  Future<Result<void>> sendPasswordReset(String email) =>
      guard(() => _dataSource.sendPasswordReset(email));

  @override
  Future<Result<void>> updateProfile({
    required String name,
    required String email,
  }) => guard(() => _dataSource.updateProfile(name: name, email: email));

  @override
  Future<Result<void>> signOut() => guard(_dataSource.signOut);
}
