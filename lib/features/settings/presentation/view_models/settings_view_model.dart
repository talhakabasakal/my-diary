import '../../../../core/result.dart';
import '../../../../core/view_model.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/use_cases/save_settings.dart';
import '../../domain/use_cases/watch_settings.dart';

class SettingsViewModel extends ViewModel {
  SettingsViewModel({
    required WatchSettings watchSettings,
    required this._saveSettings,
  }) {
    observe(watchSettings(), (result) {
      if (result case Success(:final value)) _settings = value;
    });
  }

  final SaveSettings _saveSettings;

  AppSettings _settings = const AppSettings();

  AppSettings get settings => _settings;

  Future<bool> save(AppSettings settings) async =>
      await _saveSettings(settings) is Success;
}
