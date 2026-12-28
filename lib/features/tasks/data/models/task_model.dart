import '../../domain/entities/task.dart';

class TaskModel {
  const TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.startsAt,
    required this.endsAt,
    required this.category,
    required this.priority,
    required this.hasReminder,
    required this.isCompleted,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) => TaskModel(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    startsAt: DateTime.parse(json['starts_at'] as String).toLocal(),
    endsAt: DateTime.parse(json['ends_at'] as String).toLocal(),
    category: json['category'] as String,
    priority: json['priority'] as String,
    hasReminder: json['has_reminder'] as bool,
    isCompleted: json['is_completed'] as bool,
  );

  factory TaskModel.fromEntity(Task task) => TaskModel(
    id: task.id,
    title: task.title,
    description: task.description,
    startsAt: task.start,
    endsAt: task.end,
    category: task.category.name,
    priority: task.priority.name,
    hasReminder: task.hasReminder,
    isCompleted: task.isCompleted,
  );

  final String id;
  final String title;
  final String description;
  final DateTime startsAt;
  final DateTime endsAt;
  final String category;
  final String priority;
  final bool hasReminder;
  final bool isCompleted;

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'starts_at': startsAt.toUtc().toIso8601String(),
    'ends_at': endsAt.toUtc().toIso8601String(),
    'category': category,
    'priority': priority,
    'has_reminder': hasReminder,
    'is_completed': isCompleted,
  };

  Task toEntity() => Task(
    id: id,
    title: title,
    description: description,
    start: startsAt,
    end: endsAt,
    category: TaskCategory.values.byName(category),
    priority: TaskPriority.values.byName(priority),
    hasReminder: hasReminder,
    isCompleted: isCompleted,
  );
}
