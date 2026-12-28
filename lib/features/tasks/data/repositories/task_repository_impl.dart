import '../../../../core/result.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../data_sources/task_data_source.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this._dataSource);

  final TaskDataSource _dataSource;

  @override
  Stream<Result<List<Task>>> watchTasks() => _dataSource.watchTasks().toResults(
    (models) => [for (final model in models) model.toEntity()],
  );

  @override
  Future<Result<Task?>> getTask(String id) =>
      guard(() async => (await _dataSource.getTask(id))?.toEntity());

  @override
  Future<Result<void>> saveTask(Task task) =>
      guard(() => _dataSource.upsertTask(TaskModel.fromEntity(task)));

  @override
  Future<Result<void>> deleteTask(String id) =>
      guard(() => _dataSource.deleteTask(id));
}
