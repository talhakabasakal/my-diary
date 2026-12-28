import '../../../../core/dates.dart';
import '../../../../core/id.dart';
import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../domain/entities/task.dart';
import '../../domain/use_cases/get_task.dart';
import '../../domain/use_cases/save_task.dart';

class TaskFormViewModel extends ViewModel {
  TaskFormViewModel({
    required this._getTask,
    required this._saveTask,
    required this.now,
    this.taskId,
  }) : _date = now().dateOnly {
    load();
  }

  static const _lastMinute = 24 * 60 - 1;

  final GetTask _getTask;
  final SaveTask _saveTask;
  final Clock now;
  final String? taskId;

  Task? _task;
  bool _isLoading = false;
  bool _hasError = false;
  bool _isSaving = false;
  DateTime _date;
  int _startMinute = 14 * 60;
  int _endMinute = 15 * 60;
  TaskCategory _category = TaskCategory.work;
  TaskPriority _priority = TaskPriority.medium;
  bool _hasReminder = true;

  Task? get task => _task;
  bool get isEditing => taskId != null;
  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  bool get isSaving => _isSaving;
  DateTime get date => _date;
  DateTime get start => _at(_startMinute);
  DateTime get end => _at(_endMinute);
  bool get hasValidTimes => _endMinute > _startMinute;
  TaskCategory get category => _category;
  TaskPriority get priority => _priority;
  bool get hasReminder => _hasReminder;

  Future<void> load() async {
    final id = taskId;
    if (id == null) return;
    _isLoading = true;
    _hasError = false;
    notifyListeners();
    final result = await _getTask(id);
    _isLoading = false;
    if (result case Success(value: final task?)) {
      _task = task;
      _date = task.day;
      _startMinute = _minuteOf(task.start);
      _endMinute = _minuteOf(task.end);
      _category = task.category;
      _priority = task.priority;
      _hasReminder = task.hasReminder;
    } else {
      _hasError = true;
    }
    notifyListeners();
  }

  void selectDate(DateTime date) => _update(() => _date = date.dateOnly);

  void selectStart({required int hour, required int minute}) => _update(() {
    _startMinute = hour * 60 + minute;
    if (!hasValidTimes) {
      _endMinute = (_startMinute + 60).clamp(0, _lastMinute);
    }
  });

  void selectEnd({required int hour, required int minute}) =>
      _update(() => _endMinute = hour * 60 + minute);

  void selectCategory(TaskCategory category) =>
      _update(() => _category = category);

  void selectPriority(TaskPriority priority) =>
      _update(() => _priority = priority);

  void setReminder(bool hasReminder) =>
      _update(() => _hasReminder = hasReminder);

  Future<bool> save({
    required String title,
    required String description,
  }) async {
    _update(() => _isSaving = true);
    final result = await _saveTask(
      Task(
        id: taskId ?? newId(),
        title: title.trim(),
        description: description.trim(),
        start: start,
        end: end,
        category: _category,
        priority: _priority,
        hasReminder: _hasReminder,
        isCompleted: _task?.isCompleted ?? false,
      ),
    );
    _update(() => _isSaving = false);
    return result is Success;
  }

  void _update(void Function() change) {
    change();
    notifyListeners();
  }

  DateTime _at(int minute) =>
      DateTime(_date.year, _date.month, _date.day, 0, minute);

  int _minuteOf(DateTime time) => time.hour * 60 + time.minute;
}
