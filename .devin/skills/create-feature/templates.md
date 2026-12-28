# Kod Kalıpları

Kalıplar projedeki çalışan koddur. Yazacağın katmanın örneğini aç ve aynı yapıyı izle.

| Katman | Örnek |
| --- | --- |
| Entity | `lib/features/tasks/domain/entities/task.dart` |
| Repository arayüzü | `lib/features/tasks/domain/repositories/task_repository.dart` |
| Veri okuyan veya yazan use case | `lib/features/tasks/domain/use_cases/toggle_task.dart` |
| Hesaplama yapan use case | `lib/features/statistics/domain/use_cases/calculate_statistics.dart` |
| Model | `lib/features/tasks/data/models/task_model.dart` |
| Data source arayüzü ve geçici kaynak | `lib/features/tasks/data/data_sources/` |
| RepositoryImpl | `lib/features/tasks/data/repositories/task_repository_impl.dart` |
| Veri izleyen ViewModel | `lib/features/statistics/presentation/view_models/statistics_view_model.dart` |
| Form ViewModel'i | `lib/features/tasks/presentation/view_models/task_form_view_model.dart` |
| View | `lib/features/tasks/presentation/views/calendar_view.dart` |
| Alt sayfa | `lib/features/tasks/presentation/widgets/task_detail_sheet.dart` |
| Fake repository | `test/features/tasks/fake_task_repository.dart` |
| Repository testi | `test/features/tasks/task_repository_impl_test.dart` |
| ViewModel testi | `test/features/tasks/task_view_models_test.dart` |
| Ekran ve akış testi | `test/app/app_test.dart` |
