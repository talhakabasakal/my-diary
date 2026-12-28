import 'package:benim_gunlugum/features/statistics/domain/use_cases/calculate_statistics.dart';
import 'package:benim_gunlugum/features/statistics/presentation/view_models/statistics_view_model.dart';
import 'package:benim_gunlugum/features/tasks/domain/entities/task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/watch_tasks.dart';
import 'package:flutter_test/flutter_test.dart';

import '../tasks/fake_task_repository.dart';

void main() {
  // Çarşamba
  final now = DateTime(2026, 12, 30, 9);
  final calculate = CalculateStatistics(() => now);

  test('görev yokken karşılaştırma ve en iyi gün yoktur', () {
    final statistics = calculate([]);
    expect(statistics.weeklyChange, isNull);
    expect(statistics.bestDay, isNull);
    expect(statistics.days, hasLength(7));
  });

  test('haftaları ayırır ve gelecekteki görevleri orana katmaz', () {
    final statistics = calculate([
      buildTask(DateTime(2026, 12, 21, 9), isCompleted: true),
      buildTask(DateTime(2026, 12, 27, 9)),
      buildTask(DateTime(2026, 12, 28, 9), isCompleted: true),
      buildTask(DateTime(2026, 12, 30, 9), category: TaskCategory.health),
      buildTask(DateTime(2026, 12, 30, 10), isCompleted: true),
      buildTask(DateTime(2026, 12, 31, 9)),
    ]);

    expect(statistics.lastWeek.percent, 50);
    expect(statistics.thisWeek.percent, 67);
    expect(statistics.weeklyChange, 17);
    expect(statistics.bestDay?.day.weekday, DateTime.monday);
    expect(statistics.overall.pending, 3);
    expect(statistics.categories[TaskCategory.health]?.total, 1);
    expect(statistics.days[2].progress.percent, 50);
  });

  test('StatisticsViewModel yükler ve hatayı bildirir', () async {
    final repository = FakeTaskRepository([buildTask(now)]);
    final viewModel = StatisticsViewModel(
      watchTasks: WatchTasks(repository),
      calculateStatistics: calculate,
      now: () => now,
    );
    await pumpEventQueue();
    expect(viewModel.statistics?.overall.total, 1);

    repository.shouldFail = true;
    viewModel.load();
    await pumpEventQueue();
    expect(viewModel.hasError, isTrue);
  });
}
