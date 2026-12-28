import '../../domain/entities/app_settings.dart';

class AppSettingsModel {
  const AppSettingsModel({
    required this.isDarkTheme,
    required this.languageCode,
    required this.hasDailyReminder,
    required this.hasEveningSummary,
  });

  factory AppSettingsModel.fromJson(Map<String, dynamic> json) =>
      AppSettingsModel(
        isDarkTheme: json['is_dark_theme'] as bool,
        languageCode: json['language_code'] as String?,
        hasDailyReminder: json['has_daily_reminder'] as bool,
        hasEveningSummary: json['has_evening_summary'] as bool,
      );

  factory AppSettingsModel.fromEntity(AppSettings settings) => AppSettingsModel(
    isDarkTheme: settings.isDarkTheme,
    languageCode: settings.languageCode,
    hasDailyReminder: settings.hasDailyReminder,
    hasEveningSummary: settings.hasEveningSummary,
  );

  final bool isDarkTheme;
  final String? languageCode;
  final bool hasDailyReminder;
  final bool hasEveningSummary;

  Map<String, dynamic> toJson() => {
    'is_dark_theme': isDarkTheme,
    'language_code': languageCode,
    'has_daily_reminder': hasDailyReminder,
    'has_evening_summary': hasEveningSummary,
  };

  AppSettings toEntity() => AppSettings(
    isDarkTheme: isDarkTheme,
    languageCode: languageCode,
    hasDailyReminder: hasDailyReminder,
    hasEveningSummary: hasEveningSummary,
  );
}
