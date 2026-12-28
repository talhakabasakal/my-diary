import '../../core/dates.dart';
import '../../features/statistics/domain/entities/statistics.dart';
import '../../features/statistics/domain/use_cases/calculate_statistics.dart';
import '../../features/tasks/domain/entities/task.dart';
import '../../features/tasks/domain/entities/task_progress.dart';
import '../../features/tasks/domain/use_cases/calculate_streak.dart';

/// The figures shown in `docs/design`. As in the prototype, only today's bar
/// and the task counts follow the actual tasks.
class DemoStatistics implements CalculateStatistics {
  const DemoStatistics(this._now);

  static const _weekPercents = [88, 86, 75, 94, 80, 68, 88];
  static const _earlierDone = 34;
  static const _earlierPending = 3;

  final Clock _now;

  @override
  Statistics call(List<Task> tasks) {
    final today = _now().dateOnly;
    final monday = today.startOfWeek;
    final todayProgress = TaskProgress.of(
      tasks.where((task) => task.day == today),
    );
    final current = TaskProgress.of(
      tasks.where((task) => !task.day.isBefore(today)),
    );
    final done = _earlierDone + current.done;
    return Statistics(
      thisWeek: _percent(82),
      lastWeek: _percent(76),
      days: [
        for (final (index, percent) in _weekPercents.indexed)
          (
            day: monday.addDays(index),
            progress: monday.addDays(index) == today
                ? todayProgress
                : _percent(percent),
          ),
      ],
      bestDay: (
        day: monday.addDays(DateTime.thursday - 1),
        progress: _percent(94),
      ),
      overall: TaskProgress(
        done: done,
        total: done + current.pending + _earlierPending,
      ),
      categories: const {
        TaskCategory.work: TaskProgress(done: 18, total: 21),
        TaskCategory.health: TaskProgress(done: 9, total: 10),
        TaskCategory.personal: TaskProgress(done: 7, total: 9),
        TaskCategory.learning: TaskProgress(done: 4, total: 6),
      },
    );
  }

  TaskProgress _percent(int percent) => TaskProgress(done: percent, total: 100);
}

class DemoStreak implements CalculateStreak {
  const DemoStreak();

  @override
  int call(Iterable<Task> tasks) => 12;
}
