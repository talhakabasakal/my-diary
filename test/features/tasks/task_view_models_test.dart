import 'package:benim_gunlugum/features/tasks/domain/entities/task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/delete_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/get_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/save_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/toggle_task.dart';
import 'package:benim_gunlugum/features/tasks/domain/use_cases/watch_tasks.dart';
import 'package:benim_gunlugum/features/tasks/presentation/view_models/calendar_view_model.dart';
import 'package:benim_gunlugum/features/tasks/presentation/view_models/home_view_model.dart';
import 'package:benim_gunlugum/features/tasks/presentation/view_models/task_form_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fake_task_repository.dart';

void main() {
  final now = DateTime(2026, 12, 28, 9);
  late FakeTaskRepository repository;

  setUp(() {
    repository = FakeTaskRepository([
      buildTask(DateTime(2026, 12, 29, 9), id: 'yarın'),
      buildTask(DateTime(2026, 12, 28, 15), id: 'geç'),
      buildTask(
        DateTime(2026, 12, 28, 8),
        id: 'erken',
        category: TaskCategory.health,
        isCompleted: true,
      ),
    ]);
  });

  HomeViewModel createHome() => HomeViewModel(
    watchTasks: WatchTasks(repository),
    toggleTask: ToggleTask(repository),
    deleteTask: DeleteTask(repository),
    now: () => now,
  );

  TaskFormViewModel createForm([String? taskId]) => TaskFormViewModel(
    getTask: GetTask(repository),
    saveTask: SaveTask(repository),
    now: () => now,
    taskId: taskId,
  );

  group('HomeViewModel', () {
    test('bugünü sıralar, yaklaşanları ayırır', () async {
      final viewModel = createHome();
      expect(viewModel.isLoading, isTrue);
      await pumpEventQueue();

      expect(viewModel.isLoading, isFalse);
      expect(viewModel.visibleTasks.map((task) => task.id), ['erken', 'geç']);
      expect(viewModel.upcomingTasks.single.id, 'yarın');
    });

    test('kategori filtresi ilerlemeyi etkilemez', () async {
      final viewModel = createHome();
      await pumpEventQueue();
      viewModel.selectCategory(TaskCategory.health);

      expect(viewModel.visibleTasks.single.id, 'erken');
      expect(viewModel.progress.total, 2);
    });

    test('tamamlama kaydedilince listeye yansır', () async {
      final viewModel = createHome();
      await pumpEventQueue();
      expect(await viewModel.toggle(viewModel.visibleTasks.last), isTrue);
      await pumpEventQueue();
      expect(viewModel.progress.isComplete, isTrue);
    });

    test('kayıt başarısızsa liste değişmez', () async {
      final viewModel = createHome();
      await pumpEventQueue();
      repository.shouldFail = true;
      expect(await viewModel.toggle(viewModel.visibleTasks.last), isFalse);
      expect(await viewModel.delete(viewModel.visibleTasks.last), isFalse);
      expect(viewModel.progress.done, 1);
    });

    test('okuma hatasından sonra yeniden yüklenir', () async {
      repository.shouldFail = true;
      final viewModel = createHome();
      await pumpEventQueue();
      expect(viewModel.hasError, isTrue);

      repository.shouldFail = false;
      viewModel.load();
      await pumpEventQueue();
      expect(viewModel.hasError, isFalse);
      expect(viewModel.tasks, hasLength(3));
    });
  });

  test('CalendarViewModel seçili günü ve yıl geçişini izler', () async {
    final viewModel = CalendarViewModel(
      watchTasks: WatchTasks(repository),
      toggleTask: ToggleTask(repository),
      deleteTask: DeleteTask(repository),
      now: () => now,
    );
    await pumpEventQueue();
    expect(viewModel.selectedProgress.percent, 50);

    viewModel
      ..selectDay(DateTime(2026, 12, 29))
      ..changeMonth(1);
    expect(viewModel.selectedTasks.single.id, 'yarın');
    expect(viewModel.month, DateTime(2027));
  });

  group('TaskFormViewModel', () {
    test('yeni görevi seçilen tarih ve saatle kaydeder', () async {
      final viewModel = createForm()
        ..selectDate(DateTime(2026, 12, 30))
        ..selectStart(hour: 16, minute: 30);
      expect(await viewModel.save(title: ' Yeni ', description: ''), isTrue);

      final saved = repository.tasks.last;
      expect(saved.title, 'Yeni');
      expect(saved.start, DateTime(2026, 12, 30, 16, 30));
      expect(saved.end, DateTime(2026, 12, 30, 17, 30));
    });

    test('bitiş başlangıçtan önceyse geçersizdir', () {
      final viewModel = createForm()..selectEnd(hour: 13, minute: 0);
      expect(viewModel.hasValidTimes, isFalse);
    });

    test('düzenlemede kimlik ve tamamlanma korunur', () async {
      final viewModel = createForm('erken');
      await pumpEventQueue();
      await viewModel.save(title: 'Değişti', description: '');

      final saved = repository.tasks.last;
      expect(saved.id, 'erken');
      expect(saved.isCompleted, isTrue);
      expect(repository.tasks, hasLength(3));
    });

    test('görev bulunamazsa veya kaydedilemezse hata bildirir', () async {
      final missing = createForm('yok');
      await pumpEventQueue();
      expect(missing.hasError, isTrue);

      repository.shouldFail = true;
      expect(await createForm().save(title: 'A', description: ''), isFalse);
    });
  });
}
