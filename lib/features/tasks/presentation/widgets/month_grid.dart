import 'package:material_ui/material_ui.dart';

import '../../../../core/dates.dart';
import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../view_models/calendar_view_model.dart';
import 'task_tiles.dart';

class MonthGrid extends StatelessWidget {
  const MonthGrid({super.key, required this.viewModel});

  final CalendarViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final month = viewModel.month;
    final today = viewModel.now().dateOnly;
    final progressByDay = viewModel.progressByDay;
    final firstCell = month.startOfWeek;
    final dayCount = DateTime(month.year, month.month + 1, 0).day;
    final weekCount = ((month.weekday - 1 + dayCount) / 7).ceil();

    Color dotColor(DateTime day) {
      if (day == today) return context.colors.primary;
      final progress = progressByDay[day];
      if (progress == null || progress.done == 0) return Colors.transparent;
      return progress.isComplete
          ? context.statusColors.success
          : context.statusColors.warning;
    }

    return Column(
      spacing: 4,
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(
                child: Text(
                  l10n.shortWeekday(firstCell.addDays(i)),
                  textAlign: TextAlign.center,
                  style: context.texts.labelSmall?.copyWith(
                    color: context.colors.onSurfaceVariant,
                  ),
                ),
              ),
          ],
        ),
        for (var week = 0; week < weekCount; week++)
          Row(
            children: [
              for (var i = 0; i < 7; i++)
                Expanded(
                  child: switch (firstCell.addDays(week * 7 + i)) {
                    final day when day.month == month.month => _DayCell(
                      day: day,
                      isSelected: day == viewModel.selectedDay,
                      isToday: day == today,
                      dotColor: dotColor(day),
                      onTap: () => viewModel.selectDay(day),
                    ),
                    _ => const SizedBox.shrink(),
                  },
                ),
            ],
          ),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({
    required this.day,
    required this.isSelected,
    required this.isToday,
    required this.dotColor,
    required this.onTap,
  });

  final DateTime day;
  final bool isSelected;
  final bool isToday;
  final Color dotColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Semantics(
      button: true,
      selected: isSelected,
      label: context.l10n.fullDate(day),
      excludeSemantics: true,
      onTap: onTap,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            spacing: 3,
            children: [
              Container(
                width: 32,
                height: 32,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isSelected ? colors.primary : null,
                  border: isToday
                      ? Border.all(color: colors.primary, width: 1.5)
                      : null,
                ),
                child: FittedBox(
                  child: Text(
                    '${day.day}',
                    style: context.texts.labelLarge?.copyWith(
                      fontSize: 13,
                      color: isSelected
                          ? colors.onPrimary
                          : isToday
                          ? colors.primary
                          : null,
                    ),
                  ),
                ),
              ),
              ColorDot(color: dotColor, size: 5),
            ],
          ),
        ),
      ),
    );
  }
}
