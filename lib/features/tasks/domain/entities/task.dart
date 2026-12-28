import '../../../../core/dates.dart';

enum TaskCategory { work, personal, health, learning }

enum TaskPriority { low, medium, high }

class Task {
  const Task({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    this.description = '',
    this.category = TaskCategory.work,
    this.priority = TaskPriority.medium,
    this.hasReminder = true,
    this.isCompleted = false,
  });

  final String id;
  final String title;
  final String description;
  final DateTime start;
  final DateTime end;
  final TaskCategory category;
  final TaskPriority priority;
  final bool hasReminder;
  final bool isCompleted;

  DateTime get day => start.dateOnly;

  Task copyWith({bool? isCompleted}) => Task(
    id: id,
    title: title,
    description: description,
    start: start,
    end: end,
    category: category,
    priority: priority,
    hasReminder: hasReminder,
    isCompleted: isCompleted ?? this.isCompleted,
  );
}
