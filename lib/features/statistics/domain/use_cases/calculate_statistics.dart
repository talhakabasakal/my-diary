import '../../../../core/dates.dart';
import '../../../tasks/domain/entities/task.dart';
import '../../../tasks/domain/entities/task_progress.dart';
import '../entities/statistics.dart';

class CalculateStatistics {
  const CalculateStatistics(this._now);

  final Clock _now;

  Statistics call(List<Task> tasks) {
    final today = _now().dateOnly;
    final monday = today.startOfWeek;

    TaskProgress between(DateTime first, DateTime last) => TaskProgress.of(
      tasks.where(
        (task) => !task.day.isBefore(first) && !task.day.isAfter(last),
      ),
    );

    return Statistics(
      thisWeek: between(monday, today),
      lastWeek: between(monday.addDays(-7), monday.addDays(-1)),
      days: [
        for (var i = 0; i < 7; i++)
          (
            day: monday.addDays(i),
            progress: between(monday.addDays(i), monday.addDays(i)),
          ),
      ],
      bestDay: _bestDay(tasks, today),
      overall: TaskProgress.of(tasks),
      categories: {
        for (final category in TaskCategory.values)
          category: TaskProgress.of(
            tasks.where((task) => task.category == category),
          ),
      },
    );
  }

  DayProgress? _bestDay(List<Task> tasks, DateTime today) {
    DayProgress? best;
    for (var i = 0; i < 7; i++) {
      final day = today.addDays(-i);
      final progress = TaskProgress.of(
        tasks.where(
          (task) => !task.day.isAfter(today) && task.day.weekday == day.weekday,
        ),
      );
      if (progress.percent > (best?.progress.percent ?? 0)) {
        best = (day: day, progress: progress);
      }
    }
    return best;
  }
}
