abstract final class Routes {
  static const login = '/login';
  static const register = '/login/register';
  static const forgotPassword = '/login/forgot-password';
  static const home = '/home';
  static const newTask = '/home/tasks/new';
  static const calendar = '/calendar';
  static const statistics = '/statistics';
  static const profile = '/profile';

  static String editTask(String id) =>
      '/home/tasks/${Uri.encodeComponent(id)}/edit';
}
