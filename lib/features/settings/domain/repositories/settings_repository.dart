import '../../../../core/result.dart';
import '../entities/app_settings.dart';

abstract interface class SettingsRepository {
  Stream<Result<AppSettings>> watchSettings();
  Future<Result<void>> saveSettings(AppSettings settings);
}
