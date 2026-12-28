import '../../../../core/result.dart';
import '../repositories/task_repository.dart';

class DeleteTask {
  const DeleteTask(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(String id) => _repository.deleteTask(id);
}
