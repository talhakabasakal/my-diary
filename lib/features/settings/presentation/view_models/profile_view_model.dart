import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../../auth/domain/entities/auth_user.dart';
import '../../../auth/domain/use_cases/sign_out.dart';
import '../../../auth/domain/use_cases/update_profile.dart';
import '../../../auth/domain/use_cases/watch_user.dart';
import '../../../tasks/domain/use_cases/calculate_streak.dart';
import '../../../tasks/domain/use_cases/watch_tasks.dart';

class ProfileViewModel extends ViewModel {
  ProfileViewModel({
    required this._watchUser,
    required this._watchTasks,
    required this._calculateStreak,
    required this._updateProfile,
    required this._signOut,
  }) {
    load();
  }

  final WatchUser _watchUser;
  final WatchTasks _watchTasks;
  final CalculateStreak _calculateStreak;
  final UpdateProfile _updateProfile;
  final SignOut _signOut;

  AuthUser? _user;
  int _streak = 0;
  bool _hasError = false;

  AuthUser? get user => _user;
  int get streak => _streak;
  bool get isLoading => _user == null && !_hasError;
  bool get hasError => _hasError;

  void load() {
    _hasError = false;
    notifyListeners();
    stopObserving();
    observe(_watchUser(), (result) {
      switch (result) {
        case Success(:final value):
          _hasError = false;
          _user = value ?? _user;
        case Failure():
          _hasError = true;
      }
    });
    observe(_watchTasks(), (result) {
      _streak = switch (result) {
        Success(:final value) => _calculateStreak(value),
        Failure() => 0,
      };
    });
  }

  Future<Result<void>> updateProfile({
    required String name,
    required String email,
  }) => _updateProfile(name: name, email: email);

  Future<bool> signOut() async => await _signOut() is Success;
}
