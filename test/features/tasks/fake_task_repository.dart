import 'package:benim_gunlugum/core/observable_value.dart';
import 'package:benim_gunlugum/core/result.dart';
import 'package:benim_gunlugum/features/tasks/domain/entities/task.dart';
import 'package:benim_gunlugum/features/tasks/domain/repositories/task_repository.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository([List<Task> tasks = const []])
    : _tasks = ObservableValue(tasks);

  final ObservableValue<List<Task>> _tasks;
  bool shouldFail = false;

  List<Task> get tasks => _tasks.value;

  @override
  Stream<Result<List<Task>>> watchTasks() => _tasks.watch().map(
    (tasks) => shouldFail ? _failure() : Success([...tasks]),
  );

  @override
  Future<Result<Task?>> getTask(String id) async => shouldFail
      ? _failure()
      : Success(tasks.where((task) => task.id == id).firstOrNull);

  @override
  Future<Result<void>> saveTask(Task task) async {
    if (shouldFail) return _failure();
    _tasks.value = [...tasks.where((item) => item.id != task.id), task];
    return const Success(null);
  }

  @override
  Future<Result<void>> deleteTask(String id) async {
    if (shouldFail) return _failure();
    _tasks.value = [...tasks.where((task) => task.id != id)];
    return const Success(null);
  }

  Failure<T> _failure<T>() => Failure(Exception('hata'));
}

Task buildTask(
  DateTime start, {
  String? id,
  TaskCategory category = TaskCategory.work,
  bool isCompleted = false,
}) => Task(
  id: id ?? start.toIso8601String(),
  title: 'Görev ${id ?? ''}',
  start: start,
  end: start.add(const Duration(hours: 1)),
  category: category,
  isCompleted: isCompleted,
);
