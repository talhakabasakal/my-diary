import 'package:benim_gunlugum/core/result.dart';
import 'package:benim_gunlugum/features/settings/data/data_sources/settings_data_source.dart';
import 'package:benim_gunlugum/features/settings/data/models/app_settings_model.dart';
import 'package:benim_gunlugum/features/settings/data/repositories/settings_repository_impl.dart';
import 'package:benim_gunlugum/features/settings/domain/entities/app_settings.dart';
import 'package:benim_gunlugum/features/settings/domain/use_cases/save_settings.dart';
import 'package:benim_gunlugum/features/settings/domain/use_cases/watch_settings.dart';
import 'package:benim_gunlugum/features/settings/presentation/view_models/settings_view_model.dart';
import 'package:flutter_test/flutter_test.dart';

class _FailingDataSource implements SettingsDataSource {
  @override
  Stream<AppSettingsModel> watchSettings() =>
      Stream.error(Exception('okunamadı'));

  @override
  Future<void> saveSettings(AppSettingsModel settings) async =>
      throw Exception('yazılamadı');
}

void main() {
  SettingsViewModel create(SettingsDataSource dataSource) {
    final repository = SettingsRepositoryImpl(dataSource);
    return SettingsViewModel(
      watchSettings: WatchSettings(repository),
      saveSettings: SaveSettings(repository),
    );
  }

  test('kaydedilen ayarı yayınlar', () async {
    final viewModel = create(InMemorySettingsDataSource());
    await pumpEventQueue();
    await viewModel.save(
      viewModel.settings.copyWith(isDarkTheme: true, languageCode: 'de'),
    );
    await pumpEventQueue();
    expect(viewModel.settings.isDarkTheme, isTrue);
    expect(viewModel.settings.languageCode, 'de');
    expect(viewModel.settings.hasDailyReminder, isTrue);
  });

  test('hata olursa varsayılan ayarlar kalır', () async {
    final viewModel = create(_FailingDataSource());
    await pumpEventQueue();
    expect(await viewModel.save(const AppSettings(isDarkTheme: true)), isFalse);
    expect(viewModel.settings.isDarkTheme, isFalse);
    expect(
      await SettingsRepositoryImpl(_FailingDataSource()).watchSettings().first,
      isA<Failure<AppSettings>>(),
    );
  });

  test('model JSON dönüşümünde veriyi korur', () {
    final json = AppSettingsModel.fromEntity(const AppSettings()).toJson();
    expect(AppSettingsModel.fromJson(json).toJson(), json);
  });
}
