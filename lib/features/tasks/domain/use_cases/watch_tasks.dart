import '../../../../core/result.dart';
import '../entities/task.dart';
import '../repositories/task_repository.dart';

class WatchTasks {
  const WatchTasks(this._repository);

  final TaskRepository _repository;

  Stream<Result<List<Task>>> call() => _repository.watchTasks();
}
