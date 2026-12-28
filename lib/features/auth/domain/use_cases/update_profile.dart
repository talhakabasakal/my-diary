import '../../../../core/result.dart';

import '../repositories/auth_repository.dart';

class UpdateProfile {
  const UpdateProfile(this._repository);

  final AuthRepository _repository;

  Future<Result<void>> call({required String name, required String email}) =>
      _repository.updateProfile(name: name.trim(), email: email.trim());
}
