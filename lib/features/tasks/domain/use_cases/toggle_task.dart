import '../../../../core/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class ToggleTask {
  const ToggleTask(this._repository);

  final TaskRepository _repository;

  Future<Result<void>> call(Task task) =>
      _repository.saveTask(task.copyWith(isCompleted: !task.isCompleted));
}
