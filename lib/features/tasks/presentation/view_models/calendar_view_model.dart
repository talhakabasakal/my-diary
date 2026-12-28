import '../../../../core/dates.dart';
import '../../domain/entities/task.dart';
import '../../domain/entities/task_progress.dart';
import 'task_list_view_model.dart';

class CalendarViewModel extends TaskListViewModel {
  CalendarViewModel({
    required super.watchTasks,
    required super.toggleTask,
    required super.deleteTask,
    required super.now,
  }) : _selectedDay = now().dateOnly;

  DateTime _selectedDay;
  late DateTime _month = DateTime(_selectedDay.year, _selectedDay.month);

  DateTime get selectedDay => _selectedDay;
  DateTime get month => _month;
  List<Task> get selectedTasks => tasksOn(_selectedDay);
  TaskProgress get selectedProgress => TaskProgress.of(selectedTasks);

  Map<DateTime, TaskProgress> get progressByDay {
    final tasksByDay = <DateTime, List<Task>>{};
    for (final task in tasks) {
      tasksByDay.putIfAbsent(task.day, () => []).add(task);
    }
    return tasksByDay.map(
      (day, tasks) => MapEntry(day, TaskProgress.of(tasks)),
    );
  }

  void selectDay(DateTime day) {
    _selectedDay = day.dateOnly;
    notifyListeners();
  }

  void changeMonth(int offset) {
    _month = DateTime(_month.year, _month.month + offset);
    notifyListeners();
  }
}
