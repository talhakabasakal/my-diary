import '../../../../core/result.dart';
import '../entities/task.dart';

abstract interface class TaskRepository {
  Stream<Result<List<Task>>> watchTasks();
  Future<Result<Task?>> getTask(String id);
  Future<Result<void>> saveTask(Task task);
  Future<Result<void>> deleteTask(String id);
}
