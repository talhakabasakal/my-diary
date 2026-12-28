import '../../../../core/observable_value.dart';
import '../models/task_model.dart';
import 'task_data_source.dart';

/// Development stand-in until the Supabase data source is added.
/// Tasks are kept per user and lost when the app closes.
class InMemoryTaskDataSource implements TaskDataSource {
  InMemoryTaskDataSource({
    required this._currentUserId,
    this._initialTasks = const [],
  });

  final String? Function() _currentUserId;
  final List<TaskModel> _initialTasks;
  final Map<String?, ObservableValue<Map<String, TaskModel>>> _tasksByUser = {};

  ObservableValue<Map<String, TaskModel>> get _tasks =>
      _tasksByUser.putIfAbsent(
        _currentUserId(),
        () =>
            ObservableValue({for (final task in _initialTasks) task.id: task}),
      );

  @override
  Stream<List<TaskModel>> watchTasks() =>
      _tasks.watch().map((tasks) => tasks.values.toList());

  @override
  Future<TaskModel?> getTask(String id) async => _tasks.value[id];

  @override
  Future<void> upsertTask(TaskModel task) async =>
      _tasks.value = {..._tasks.value, task.id: task};

  @override
  Future<void> deleteTask(String id) async =>
      _tasks.value = {..._tasks.value}..remove(id);
}
