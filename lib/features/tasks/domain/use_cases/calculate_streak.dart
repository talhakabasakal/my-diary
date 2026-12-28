import '../../../../core/dates.dart';
import '../entities/task.dart';

/// Consecutive days with at least one completed task, ending today or, while
/// nothing is completed yet today, yesterday.
class CalculateStreak {
  const CalculateStreak(this._now);

  final Clock _now;

  int call(Iterable<Task> tasks) {
    final completedDays = {
      for (final task in tasks)
        if (task.isCompleted) task.day,
    };
    var day = _now().dateOnly;
    if (!completedDays.contains(day)) day = day.addDays(-1);
    var streak = 0;
    while (completedDays.contains(day)) {
      streak++;
      day = day.addDays(-1);
    }
    return streak;
  }
}
