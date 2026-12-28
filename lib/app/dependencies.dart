import '../core/dates.dart';
import '../features/auth/data/data_sources/auth_data_source.dart';
import '../features/auth/data/data_sources/in_memory_auth_data_source.dart';
import '../features/auth/data/repositories/auth_repository_impl.dart';
import '../features/auth/domain/repositories/auth_repository.dart';
import '../features/auth/domain/use_cases/send_password_reset.dart';
import '../features/auth/domain/use_cases/sign_in.dart';
import '../features/auth/domain/use_cases/sign_out.dart';
import '../features/auth/domain/use_cases/sign_up.dart';
import '../features/auth/domain/use_cases/update_profile.dart';
import '../features/auth/domain/use_cases/watch_user.dart';
import '../features/auth/presentation/auth_form_defaults.dart';
import '../features/auth/presentation/view_models/auth_view_model.dart';
import '../features/auth/presentation/view_models/session_view_model.dart';
import '../features/settings/data/data_sources/settings_data_source.dart';
import '../features/settings/data/repositories/settings_repository_impl.dart';
import '../features/settings/domain/repositories/settings_repository.dart';
import '../features/settings/domain/use_cases/save_settings.dart';
import '../features/settings/domain/use_cases/watch_settings.dart';
import '../features/settings/presentation/view_models/profile_view_model.dart';
import '../features/settings/presentation/view_models/settings_view_model.dart';
import '../features/statistics/domain/use_cases/calculate_statistics.dart';
import '../features/statistics/presentation/view_models/statistics_view_model.dart';
import '../features/tasks/data/data_sources/in_memory_task_data_source.dart';
import '../features/tasks/data/data_sources/task_data_source.dart';
import '../features/tasks/data/repositories/task_repository_impl.dart';
import '../features/tasks/domain/repositories/task_repository.dart';
import '../features/tasks/domain/use_cases/calculate_streak.dart';
import '../features/tasks/domain/use_cases/delete_task.dart';
import '../features/tasks/domain/use_cases/get_task.dart';
import '../features/tasks/domain/use_cases/save_task.dart';
import '../features/tasks/domain/use_cases/toggle_task.dart';
import '../features/tasks/domain/use_cases/watch_tasks.dart';
import '../features/tasks/presentation/view_models/calendar_view_model.dart';
import '../features/tasks/presentation/view_models/home_view_model.dart';
import '../features/tasks/presentation/view_models/task_form_view_model.dart';
import 'demo/demo_auth.dart';
import 'demo/demo_statistics.dart';
import 'demo/demo_tasks.dart';

class Dependencies {
  Dependencies({this._now = DateTime.now, this._useDemoData = false});

  final Clock _now;
  final bool _useDemoData;

  late final AuthDataSource _authDataSource = _useDemoData
      ? DemoAuthDataSource()
      : InMemoryAuthDataSource();
  late final TaskDataSource _taskDataSource = InMemoryTaskDataSource(
    currentUserId: () => _authDataSource.currentUser?.id,
    initialTasks: _useDemoData ? demoTasks(_now()) : const [],
  );

  late final AuthRepository _authRepository = AuthRepositoryImpl(
    _authDataSource,
  );
  late final TaskRepository _taskRepository = TaskRepositoryImpl(
    _taskDataSource,
  );
  late final SettingsRepository _settingsRepository = SettingsRepositoryImpl(
    InMemorySettingsDataSource(),
  );

  late final SessionViewModel session = SessionViewModel(
    watchUser: WatchUser(_authRepository),
  );
  late final SettingsViewModel settings = SettingsViewModel(
    watchSettings: WatchSettings(_settingsRepository),
    saveSettings: SaveSettings(_settingsRepository),
  );

  AuthFormDefaults get authFormDefaults =>
      _useDemoData ? demoAuthForm : const AuthFormDefaults();

  AuthViewModel createAuthViewModel() => AuthViewModel(
    signIn: SignIn(_authRepository),
    signUp: SignUp(_authRepository),
    sendPasswordReset: SendPasswordReset(_authRepository),
  );

  HomeViewModel createHomeViewModel() => HomeViewModel(
    watchTasks: WatchTasks(_taskRepository),
    toggleTask: ToggleTask(_taskRepository),
    deleteTask: DeleteTask(_taskRepository),
    now: _now,
  );

  CalendarViewModel createCalendarViewModel() => CalendarViewModel(
    watchTasks: WatchTasks(_taskRepository),
    toggleTask: ToggleTask(_taskRepository),
    deleteTask: DeleteTask(_taskRepository),
    now: _now,
  );

  TaskFormViewModel createTaskFormViewModel({String? taskId}) =>
      TaskFormViewModel(
        getTask: GetTask(_taskRepository),
        saveTask: SaveTask(_taskRepository),
        now: _now,
        taskId: taskId,
      );

  StatisticsViewModel createStatisticsViewModel() => StatisticsViewModel(
    watchTasks: WatchTasks(_taskRepository),
    calculateStatistics: _useDemoData
        ? DemoStatistics(_now)
        : CalculateStatistics(_now),
    now: _now,
  );

  ProfileViewModel createProfileViewModel() => ProfileViewModel(
    watchUser: WatchUser(_authRepository),
    watchTasks: WatchTasks(_taskRepository),
    calculateStreak: _useDemoData ? const DemoStreak() : CalculateStreak(_now),
    updateProfile: UpdateProfile(_authRepository),
    signOut: SignOut(_authRepository),
  );

  void dispose() {
    session.dispose();
    settings.dispose();
  }
}
