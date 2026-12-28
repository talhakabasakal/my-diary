import '../../../../core/dates.dart';
import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../../tasks/domain/use_cases/watch_tasks.dart';
import '../../domain/entities/statistics.dart';
import '../../domain/use_cases/calculate_statistics.dart';

class StatisticsViewModel extends ViewModel {
  StatisticsViewModel({
    required this._watchTasks,
    required this._calculateStatistics,
    required this._now,
  }) {
    load();
  }

  final WatchTasks _watchTasks;
  final CalculateStatistics _calculateStatistics;
  final Clock _now;

  Statistics? _statistics;
  bool _hasError = false;

  Statistics? get statistics => _statistics;
  bool get isLoading => _statistics == null && !_hasError;
  bool get hasError => _hasError;
  DateTime get today => _now().dateOnly;

  void load() {
    _hasError = false;
    _statistics = null;
    notifyListeners();
    stopObserving();
    observe(_watchTasks(), (result) {
      switch (result) {
        case Success(:final value):
          _hasError = false;
          _statistics = _calculateStatistics(value);
        case Failure():
          _hasError = true;
      }
    });
  }
}
