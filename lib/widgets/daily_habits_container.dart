import 'package:material_ui/material_ui.dart';

import '../models/habit.dart';

class DailyHabitsContainer extends StatelessWidget {
  const DailyHabitsContainer({
    super.key,
    required this.habits,
    required this.onToggle,
  });

  final List<Habit> habits;
  final ValueChanged<int> onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final completedCount = habits.where((habit) => habit.isCompleted).length;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Material(
        type: MaterialType.transparency,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      'Günlük Alışkanlıklarım',
                      style: theme.textTheme.titleLarge,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '$completedCount/${habits.length}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.primary,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: LinearProgressIndicator(
                value: habits.isEmpty ? 0 : completedCount / habits.length,
                minHeight: 8,
                borderRadius: BorderRadius.circular(4),
                semanticsLabel: 'Günlük ilerleme',
              ),
            ),
            for (final (index, habit) in habits.indexed)
              CheckboxListTile(
                value: habit.isCompleted,
                onChanged: (_) => onToggle(index),
                secondary: Icon(habit.icon, color: colors.primary),
                title: Text(
                  habit.title,
                  style: habit.isCompleted
                      ? TextStyle(
                          color: colors.onSurfaceVariant,
                          decoration: TextDecoration.lineThrough,
                        )
                      : null,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
