import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../domain/entities/statistics.dart';

class WeeklyChart extends StatefulWidget {
  const WeeklyChart({super.key, required this.days, required this.today});

  final List<DayProgress> days;
  final DateTime today;

  @override
  State<WeeklyChart> createState() => _WeeklyChartState();
}

class _WeeklyChartState extends State<WeeklyChart> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final selected = switch (_selectedIndex) {
      final index? => widget.days[index],
      null => null,
    };
    return AppCard(
      child: Column(
        spacing: 10,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.weeklyProgress, style: context.texts.titleMedium),
                    Text(
                      selected == null
                          ? l10n.weeklySub
                          : '${l10n.weekday(selected.day)}: '
                                '${selected.progress.percent}%',
                      style: context.texts.bodySmall?.copyWith(
                        color: context.colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              AppTag(l10n.thisWeek),
            ],
          ),
          SizedBox(
            height: 144,
            child: Row(
              spacing: 8,
              children: [
                for (final (index, day) in widget.days.indexed)
                  Expanded(
                    child: _Bar(
                      label: l10n.shortWeekday(day.day),
                      percent: day.progress.percent,
                      isToday: day.day == widget.today,
                      onTap: () => setState(() => _selectedIndex = index),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  const _Bar({
    required this.label,
    required this.percent,
    required this.isToday,
    required this.onTap,
  });

  static const _minHeightFactor = 0.05;

  final String label;
  final int percent;
  final bool isToday;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = context.texts.labelSmall?.copyWith(
      color: colors.onSurfaceVariant,
    );
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 6,
        children: [
          Text('$percent%', maxLines: 1, style: style),
          Flexible(
            child: FractionallySizedBox(
              heightFactor: (percent / 100).clamp(_minHeightFactor, 1),
              child: Container(
                width: 26,
                decoration: BoxDecoration(
                  color: isToday ? colors.primary : colors.secondaryContainer,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(8),
                    bottom: Radius.circular(2),
                  ),
                ),
              ),
            ),
          ),
          Text(
            label,
            maxLines: 1,
            style: isToday
                ? style?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  )
                : style,
          ),
        ],
      ),
    );
  }
}
