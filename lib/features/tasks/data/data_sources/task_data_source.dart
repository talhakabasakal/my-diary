import '../models/task_model.dart';

abstract interface class TaskDataSource {
  Stream<List<TaskModel>> watchTasks();
  Future<TaskModel?> getTask(String id);
  Future<void> upsertTask(TaskModel task);
  Future<void> deleteTask(String id);
}
