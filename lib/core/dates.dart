typedef Clock = DateTime Function();

extension Dates on DateTime {
  DateTime get dateOnly => DateTime(year, month, day);

  DateTime get startOfWeek => addDays(1 - weekday);

  DateTime addDays(int days) => DateTime(year, month, day + days);
}
