import '../../../../core/result.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

class WatchUser {
  const WatchUser(this._repository);

  final AuthRepository _repository;

  Stream<Result<AuthUser?>> call() => _repository.watchUser();
}
