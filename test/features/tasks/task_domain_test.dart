import 'package:benim_gunlugum/core/result.dart';
import 'package:benim_gunlugum/features/tasks/domain/entities/task_progress.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/calculate_streak.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/delete_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/get_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/save_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/toggle_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/watch_tasks.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_task_repository.dart';

void main() {
  final now = DateTime(2026, 12, 28, 9);

  group('TaskProgress', () {
    test('görev yokken yüzde sıfırdır', () {
      final progress = TaskProgress.of([]);
      expect(progress.percent, 0);
      expect(progress.isComplete, isFalse);
    });

    test('yüzdeyi yuvarlar', () {
      expect(const TaskProgress(done: 4, total: 7).percent, 57);
    });
  });

  group('CalculateStreak', () {
    final calculateStreak = CalculateStreak(() => now);

    test('bugün tamamlanan yoksa seri dünden sayılır', () {
      expect(
        calculateStreak([
          buildTask(now),
          buildTask(DateTime(2026, 12, 27, 9), isCompleted: true),
          buildTask(DateTime(2026, 12, 26, 9), isCompleted: true),
          buildTask(DateTime(2026, 12, 24, 9), isCompleted: true),
        ]),
        2,
      );
    });

    test('bugünü seriye katar', () {
      expect(calculateStreak([buildTask(now, isCompleted: true)]), 1);
    });

    test('dün ve bugün boşsa seri sıfırdır', () {
      expect(
        calculateStreak([
          buildTask(DateTime(2026, 12, 26, 9), isCompleted: true),
        ]),
        0,
      );
    });
  });

  test('use case\'ler görevi kaydeder, değiştirir ve siler', () async {
    final repository = FakeTaskRepository();
    final task = buildTask(now, id: '1');

    await SaveTask(repository)(task);
    await ToggleTask(repository)(task);
    final found = await GetTask(repository)('1');
    expect((found as Success).value.isCompleted, isTrue);

    await DeleteTask(repository)('1');
    final result = await WatchTasks(repository)().first;
    expect((result as Success).value, isEmpty);
  });

  test('ToggleTask hatayı iletir', () async {
    final repository = FakeTaskRepository()..shouldFail = true;
    expect(await ToggleTask(repository)(buildTask(now)), isA<Failure<void>>());
  });
}
