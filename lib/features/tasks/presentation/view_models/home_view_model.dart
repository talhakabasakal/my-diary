import '../../../../core/dates.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_progress.dart';
import 'task_list_view_model.dart';

class HomeViewModel extends TaskListViewModel {
  HomeViewModel({
    required super.watchTasks,
    required super.toggleTask,
    required super.deleteTask,
    required super.now,
  });

  static const _upcomingLimit = 5;

  TaskCategory? _category;

  TaskCategory? get category => _category;

  TaskProgress get progress => TaskProgress.of(tasksOn(now()));

  List<Task> get visibleTasks => [
    for (final task in tasksOn(now()))
      if (_category == null || task.category == _category) task,
  ];

  List<Task> get upcomingTasks {
    final tomorrow = now().addDays(1);
    return tasks
        .where((task) => !task.start.isBefore(tomorrow))
        .take(_upcomingLimit)
        .toList();
  }

  void selectCategory(TaskCategory? category) {
    _category = category;
    notifyListeners();
  }
}
