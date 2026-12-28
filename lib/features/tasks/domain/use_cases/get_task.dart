import '../../../../core/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class GetTask {
  const GetTask(this._repository);

  final TaskRepository _repository;

  Future<Result<Task?>> call(String id) => _repository.getTask(id);
}
