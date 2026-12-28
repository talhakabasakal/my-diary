import '../../../../core/result.dart';
import '../../domain/entities/app_settings.dart';
import '../../domain/repositories/settings_repository.dart';
import '../data_sources/settings_data_source.dart';
import '../models/app_settings_model.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._dataSource);

  final SettingsDataSource _dataSource;

  @override
  Stream<Result<AppSettings>> watchSettings() =>
      _dataSource.watchSettings().toResults((model) => model.toEntity());

  @override
  Future<Result<void>> saveSettings(AppSettings settings) => guard(
    () => _dataSource.saveSettings(AppSettingsModel.fromEntity(settings)),
  );
}
