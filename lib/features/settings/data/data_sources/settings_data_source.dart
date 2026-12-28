import '../../../../core/observable_value.dart';
import '../../domain/entities/app_settings.dart';
import '../models/app_settings_model.dart';

abstract interface class SettingsDataSource {
  Stream<AppSettingsModel> watchSettings();
  Future<void> saveSettings(AppSettingsModel settings);
}

/// Development stand-in; settings are lost when the app closes.
class InMemorySettingsDataSource implements SettingsDataSource {
  final ObservableValue<AppSettingsModel> _settings = ObservableValue(
    AppSettingsModel.fromEntity(const AppSettings()),
  );

  @override
  Stream<AppSettingsModel> watchSettings() => _settings.watch();

  @override
  Future<void> saveSettings(AppSettingsModel settings) async =>
      _settings.value = settings;
}
