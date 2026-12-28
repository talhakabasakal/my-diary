import '../../../tasks/domain/entities/task.dart';
import '../../../tasks/domain/entities/task_progress.dart';

class Statistics {
  const Statistics({
    required this.thisWeek,
    required this.lastWeek,
    required this.days,
    required this.bestDay,
    required this.overall,
    required this.categories,
  });

  /// This week's tasks up to and including today.
  final TaskProgress thisWeek;
  final TaskProgress lastWeek;

  /// Monday to Sunday of the current week.
  final List<DayProgress> days;

  /// The weekday with the highest completion rate so far; `day` is its most
  /// recent occurrence.
  final DayProgress? bestDay;
  final TaskProgress overall;
  final Map<TaskCategory, TaskProgress> categories;

  int? get weeklyChange =>
      lastWeek.total == 0 ? null : thisWeek.percent - lastWeek.percent;
}

typedef DayProgress = ({DateTime day, TaskProgress progress});
