import 'dart:collection';

import '../../../../core/dates.dart';
import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../domain/entities/task.dart';
import '../../domain/use_cases/delete_task.dart';
import '../../domain/use_cases/toggle_task.dart';
import '../../domain/use_cases/watch_tasks.dart';

abstract class TaskListViewModel extends ViewModel {
  TaskListViewModel({
    required this._watchTasks,
    required this._toggleTask,
    required this._deleteTask,
    required this.now,
  }) {
    load();
  }

  final WatchTasks _watchTasks;
  final ToggleTask _toggleTask;
  final DeleteTask _deleteTask;
  final Clock now;

  List<Task> _tasks = [];
  bool _isLoading = true;
  bool _hasError = false;

  UnmodifiableListView<Task> get tasks => UnmodifiableListView(_tasks);
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;

  void load() {
    _isLoading = true;
    _hasError = false;
    notifyListeners();
    stopObserving();
    observe(_watchTasks(), (result) {
      _isLoading = false;
      switch (result) {
        case Success(:final value):
          _hasError = false;
          _tasks = value..sort((a, b) => a.start.compareTo(b.start));
        case Failure():
          _hasError = true;
      }
    });
  }

  List<Task> tasksOn(DateTime day) => [
    for (final task in _tasks)
      if (task.day == day.dateOnly) task,
  ];

  Task? taskById(String id) =>
      _tasks.where((task) => task.id == id).firstOrNull;

  Future<bool> toggle(Task task) async => await _toggleTask(task) is Success;

  Future<bool> delete(Task task) async => await _deleteTask(task.id) is Success;
}
