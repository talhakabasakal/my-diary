import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../domain/use_cases/watch_user.dart';

class SessionViewModel extends ViewModel {
  SessionViewModel({required WatchUser watchUser}) {
    observe(watchUser(), (result) {
      _isSignedIn = switch (result) {
        Success(:final value) => value != null,
        Failure() => false,
      };
    });
  }

  bool _isSignedIn = false;

  bool get isSignedIn => _isSignedIn;
}
