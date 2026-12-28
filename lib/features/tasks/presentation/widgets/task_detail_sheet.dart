import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_sheet.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../domain/entities/task.dart';
import '../task_actions.dart';
import '../task_labels.dart';
import '../view_models/task_list_view_model.dart';

Future<void> showTaskDetail(
  BuildContext context,
  TaskListViewModel viewModel,
  Task task,
) => showAppSheet(
  context,
  (sheetContext) => _TaskDetail(
    viewModel: viewModel,
    taskId: task.id,
    onToggle: (task) => toggleTask(context, viewModel, task),
    onEdit: (task) {
      Navigator.pop(sheetContext);
      context.go(Routes.editTask(task.id));
    },
    onDelete: (task) {
      Navigator.pop(sheetContext);
      deleteTask(context, viewModel, task);
    },
  ),
);

class _TaskDetail extends StatelessWidget {
  const _TaskDetail({
    required this.viewModel,
    required this.taskId,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  final TaskListViewModel viewModel;
  final String taskId;
  final ValueChanged<Task> onToggle;
  final ValueChanged<Task> onEdit;
  final ValueChanged<Task> onDelete;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: viewModel,
    builder: (context, _) {
      final task = viewModel.taskById(taskId);
      if (task == null) return const SizedBox.shrink();
      final l10n = context.l10n;
      final colors = context.colors;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          SheetHeader(
            title: task.title,
            top: Wrap(
              spacing: 8,
              children: [
                AppTag(l10n.category(task.category)),
                AppTag(l10n.priority(task.priority)),
              ],
            ),
          ),
          Text(
            task.description.isEmpty ? '—' : task.description,
            style: context.texts.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          AppCard(
            style: AppCardStyle.outlined,
            child: Column(
              spacing: 10,
              children: [
                _DetailRow(
                  icon: Icons.event_outlined,
                  label: l10n.dateLabel,
                  value: l10n.relativeDate(task.day, viewModel.now()),
                ),
                _DetailRow(
                  icon: Icons.schedule,
                  label: l10n.timeRangeLabel,
                  value: l10n.timeRange(task.start, task.end),
                ),
                _DetailRow(
                  icon: Icons.flag_outlined,
                  label: l10n.statusLabel,
                  value: task.isCompleted
                      ? l10n.statusDone
                      : l10n.statusPending,
                ),
              ],
            ),
          ),
          FilledButton.icon(
            onPressed: () => onToggle(task),
            icon: const Icon(Icons.check_circle_outline, size: 18),
            label: Text(
              task.isCompleted ? l10n.markUndoneBtn : l10n.markDoneBtn,
            ),
          ),
          Row(
            spacing: 10,
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: () => onEdit(task),
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: Text(l10n.editBtn),
                ),
              ),
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: colors.error,
                    side: BorderSide(color: colors.error),
                  ),
                  onPressed: () => onDelete(task),
                  icon: const Icon(Icons.delete_outline, size: 18),
                  label: Text(l10n.deleteBtn),
                ),
              ),
            ],
          ),
        ],
      );
    },
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final muted = context.colors.onSurfaceVariant;
    return Row(
      spacing: 8,
      children: [
        Icon(icon, size: 18, color: muted),
        Text(label, style: context.texts.bodySmall?.copyWith(color: muted)),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: context.texts.labelLarge,
          ),
        ),
      ],
    );
  }
}
