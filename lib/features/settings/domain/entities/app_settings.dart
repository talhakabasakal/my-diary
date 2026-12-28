class AppSettings {
  const AppSettings({
    this.isDarkTheme = false,
    this.languageCode,
    this.hasDailyReminder = true,
    this.hasEveningSummary = true,
  });

  final bool isDarkTheme;

  /// Follows the device language when null.
  final String? languageCode;
  final bool hasDailyReminder;
  final bool hasEveningSummary;

  AppSettings copyWith({
    bool? isDarkTheme,
    String? languageCode,
    bool? hasDailyReminder,
    bool? hasEveningSummary,
  }) => AppSettings(
    isDarkTheme: isDarkTheme ?? this.isDarkTheme,
    languageCode: languageCode ?? this.languageCode,
    hasDailyReminder: hasDailyReminder ?? this.hasDailyReminder,
    hasEveningSummary: hasEveningSummary ?? this.hasEveningSummary,
  );
}
