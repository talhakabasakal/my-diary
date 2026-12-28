import 'dart:async';

import 'package:flutter/foundation.dart';

import 'result.dart';

abstract class ViewModel extends ChangeNotifier {
  final List<StreamSubscription<void>> _subscriptions = [];
  bool _isDisposed = false;

  @protected
  void observe<T>(Stream<Result<T>> stream, void Function(Result<T>) onResult) {
    _subscriptions.add(
      stream.listen((result) {
        onResult(result);
        notifyListeners();
      }),
    );
  }

  @protected
  void stopObserving() {
    for (final subscription in _subscriptions) {
      unawaited(subscription.cancel());
    }
    _subscriptions.clear();
  }

  @override
  void notifyListeners() {
    if (!_isDisposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    stopObserving();
    super.dispose();
  }
}
