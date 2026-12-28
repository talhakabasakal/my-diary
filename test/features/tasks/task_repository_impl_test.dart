import 'package:benim_gunlugum/core/result.dart';
import 'package:benim_gunlugum/features/tasks/data/data_sources/in_memory_task_data_source.dart';
import 'package:benim_gunlugum/features/tasks/data/data_sources/task_data_source.dart';
import 'package:benim_gunlugum/features/tasks/data/models/task_model.dart';
import 'package:benim_gunlugum/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:benim_gunlugum/features/tasks/domain/entities/task.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_task_repository.dart';

class _FailingDataSource implements TaskDataSource {
  @override
  Stream<List<TaskModel>> watchTasks() => Stream.error(Exception('okunamadı'));

  @override
  Future<TaskModel?> getTask(String id) async => throw Exception('okunamadı');

  @override
  Future<void> upsertTask(TaskModel task) async =>
      throw Exception('yazılamadı');

  @override
  Future<void> deleteTask(String id) async => throw Exception('silinemedi');
}

void main() {
  final task = buildTask(
    DateTime(2026, 12, 28, 9),
    id: '1',
    category: TaskCategory.health,
  );

  test('model JSON dönüşümünde veriyi korur', () {
    final json = TaskModel.fromEntity(task).toJson();
    expect(TaskModel.fromJson(json).toJson(), json);
    expect(TaskModel.fromJson(json).toEntity().start, task.start);
  });

  test('görevleri kullanıcıya göre ayırır', () async {
    String? userId = 'a';
    final repository = TaskRepositoryImpl(
      InMemoryTaskDataSource(currentUserId: () => userId),
    );
    await repository.saveTask(task);
    expect((await repository.getTask('1') as Success).value, isNotNull);

    userId = 'b';
    expect((await repository.getTask('1') as Success).value, isNull);
  });

  test('exception\'ları Failure yapar', () async {
    final repository = TaskRepositoryImpl(_FailingDataSource());
    expect(await repository.watchTasks().first, isA<Failure<List<Task>>>());
    expect(await repository.getTask('1'), isA<Failure<Task?>>());
    expect(await repository.saveTask(task), isA<Failure<void>>());
    expect(await repository.deleteTask('1'), isA<Failure<void>>());
  });
}
