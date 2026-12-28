import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import 'dates.dart';

extension LocalizationContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
}

extension LocalizedFormats on AppLocalizations {
  String longDate(DateTime date) =>
      _capitalize(DateFormat(longDatePattern, localeName).format(date));

  String fullDate(DateTime date) => DateFormat.yMMMMd(localeName).format(date);

  String monthYear(DateTime date) =>
      _capitalize(DateFormat.yMMMM(localeName).format(date));

  String shortDate(DateTime date) => DateFormat.MMMd(localeName).format(date);

  String weekday(DateTime date) =>
      _capitalize(DateFormat.EEEE(localeName).format(date));

  String shortWeekday(DateTime date) =>
      _capitalize(DateFormat.E(localeName).format(date).replaceAll('.', ''));

  String time(DateTime date) => DateFormat.Hm(localeName).format(date);

  String timeRange(DateTime start, DateTime end) =>
      '${time(start)} - ${time(end)}';

  String relativeDate(DateTime date, DateTime now) =>
      _relativeName(date, now) ?? fullDate(date);

  String dayTitle(DateTime date, DateTime now) {
    final name = _relativeName(date, now);
    return name == null ? fullDate(date) : dateWithNote(longDate(date), name);
  }

  String tasksProgress({required int done, required int total}) => progressText(
    total,
    localeName == 'tr' ? _withTurkishSuffix(done) : '$done',
  );

  String upperCase(String text) =>
      (localeName == 'tr' ? text.replaceAll('i', 'İ') : text).toUpperCase();

  String _capitalize(String text) =>
      text.isEmpty ? text : upperCase(text.substring(0, 1)) + text.substring(1);

  String? _relativeName(DateTime date, DateTime now) {
    if (date.dateOnly == now.dateOnly) return dayToday;
    if (date.dateOnly == now.addDays(1)) return dayTomorrow;
    return null;
  }
}

String _withTurkishSuffix(int number) {
  const ones = ['ı', 'i', 'si', 'ü', 'ü', 'i', 'sı', 'si', 'i', 'u'];
  const tens = ['ü', 'u', 'si', 'u', 'ı', 'si', 'ı', 'i', 'i', 'ı'];
  final suffix = number == 0 || number % 10 != 0
      ? ones[number % 10]
      : tens[number ~/ 10 % 10];
  return "$number'$suffix";
}
