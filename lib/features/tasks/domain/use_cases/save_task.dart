import '../../../../core/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class SaveTask {
  const SaveTask(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(Task task) => _repository.saveTask(task);
}
