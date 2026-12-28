import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../domain/entities/task.dart';
import '../task_labels.dart';

class ColorDot extends StatelessWidget {
  const ColorDot({super.key, required this.color, this.size = 8});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    ),
  );
}

class TodayTaskTile extends StatelessWidget {
  const TodayTaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onTap,
  });

  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final isDone = task.isCompleted;
    final muted = colors.onSurfaceVariant;
    return AppCard(
      style: isDone ? AppCardStyle.tonal : AppCardStyle.elevated,
      padding: const EdgeInsets.fromLTRB(6, 10, 10, 10),
      onTap: onTap,
      child: Row(
        children: [
          IconButton(
            onPressed: onToggle,
            isSelected: isDone,
            tooltip: isDone ? l10n.markUndoneBtn : l10n.markDoneBtn,
            icon: Icon(Icons.radio_button_unchecked, color: colors.outline),
            selectedIcon: Icon(
              Icons.check_circle_outline,
              color: colors.primary,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 4,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.titleSmall?.copyWith(
                    color: isDone ? muted : null,
                    decoration: isDone ? TextDecoration.lineThrough : null,
                  ),
                ),
                Wrap(
                  spacing: 7,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      '${l10n.timeRange(task.start, task.end)}  •',
                      style: context.texts.bodySmall?.copyWith(color: muted),
                    ),
                    AppTag(l10n.category(task.category)),
                    Semantics(
                      label: l10n.priority(task.priority),
                      child: ColorDot(color: task.priority.color(colors)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 19, color: muted),
        ],
      ),
    );
  }
}

class UpcomingTaskTile extends StatelessWidget {
  const UpcomingTaskTile({super.key, required this.task, required this.onTap});

  final Task task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.onSurfaceVariant;
    return AppCard(
      style: AppCardStyle.tonal,
      onTap: onTap,
      child: Row(
        spacing: 10,
        children: [
          ColorDot(color: context.colors.primary),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.texts.titleSmall,
                ),
                Text(
                  '${l10n.timeRange(task.start, task.end)} · '
                  '${l10n.category(task.category)}',
                  style: context.texts.bodySmall?.copyWith(color: muted),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, size: 18, color: muted),
        ],
      ),
    );
  }
}

class CalendarTaskTile extends StatelessWidget {
  const CalendarTaskTile({super.key, required this.task, required this.onTap});

  final Task task;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.onSurfaceVariant;
    final isDone = task.isCompleted;
    return AppCard(
      style: AppCardStyle.outlined,
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
      onTap: onTap,
      child: Row(
        spacing: 8,
        children: [
          Icon(
            isDone ? Icons.check_circle_outline : Icons.radio_button_unchecked,
            size: 19,
            color: isDone
                ? context.statusColors.success
                : context.colors.outline,
          ),
          Expanded(
            child: Text(
              task.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.texts.bodyMedium?.copyWith(
                color: isDone ? muted : null,
                decoration: isDone ? TextDecoration.lineThrough : null,
              ),
            ),
          ),
          Text(
            context.l10n.time(task.start),
            style: context.texts.bodySmall?.copyWith(color: muted),
          ),
        ],
      ),
    );
  }
}

class EmptyTasksCard extends StatelessWidget {
  const EmptyTasksCard(this.message, {super.key});

  final String message;

  @override
  Widget build(BuildContext context) => AppCard(
    style: AppCardStyle.tonal,
    padding: const EdgeInsets.all(20),
    child: Text(
      message,
      textAlign: TextAlign.center,
      style: context.texts.bodyMedium?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    ),
  );
}
