import 'package:go_router/go_router.dart';

import '../core/routes.dart';
import '../features/auth/presentation/views/forgot_password_view.dart';
import '../features/auth/presentation/views/login_view.dart';
import '../features/auth/presentation/views/register_view.dart';
import '../features/settings/presentation/views/profile_view.dart';
import '../features/statistics/presentation/views/statistics_view.dart';
import '../features/tasks/presentation/views/calendar_view.dart';
import '../features/tasks/presentation/views/home_view.dart';
import '../features/tasks/presentation/views/task_form_view.dart';
import 'app_shell.dart';
import 'dependencies.dart';

GoRouter createRouter(Dependencies dependencies) => GoRouter(
  initialLocation: Routes.home,
  refreshListenable: dependencies.session,
  redirect: (context, state) {
    final isAuthRoute = state.matchedLocation.startsWith(Routes.login);
    if (!dependencies.session.isSignedIn) {
      return isAuthRoute ? null : Routes.login;
    }
    return isAuthRoute ? Routes.home : null;
  },
  onException: (context, state, router) => router.go(Routes.home),
  routes: [
    GoRoute(
      path: Routes.login,
      builder: (context, state) => LoginView(
        createViewModel: dependencies.createAuthViewModel,
        defaults: dependencies.authFormDefaults,
      ),
      routes: [
        GoRoute(
          path: 'register',
          builder: (context, state) => RegisterView(
            createViewModel: dependencies.createAuthViewModel,
            defaults: dependencies.authFormDefaults,
          ),
        ),
        GoRoute(
          path: 'forgot-password',
          builder: (context, state) => ForgotPasswordView(
            createViewModel: dependencies.createAuthViewModel,
            defaults: dependencies.authFormDefaults,
          ),
        ),
      ],
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          AppShell(navigationShell: navigationShell),
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.home,
              builder: (context, state) =>
                  HomeView(createViewModel: dependencies.createHomeViewModel),
              routes: [
                GoRoute(
                  path: 'tasks/new',
                  builder: (context, state) => TaskFormView(
                    createViewModel: dependencies.createTaskFormViewModel,
                  ),
                ),
                GoRoute(
                  path: 'tasks/:id/edit',
                  builder: (context, state) => TaskFormView(
                    key: state.pageKey,
                    createViewModel: () => dependencies.createTaskFormViewModel(
                      taskId: state.pathParameters['id'],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.calendar,
              builder: (context, state) => CalendarView(
                createViewModel: dependencies.createCalendarViewModel,
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.statistics,
              builder: (context, state) => StatisticsView(
                createViewModel: dependencies.createStatisticsViewModel,
              ),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.profile,
              builder: (context, state) => ProfileView(
                createViewModel: dependencies.createProfileViewModel,
                settingsViewModel: dependencies.settings,
              ),
            ),
          ],
        ),
      ],
    ),
  ],
);
