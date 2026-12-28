import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../../../core/widgets/load_state.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../view_models/calendar_view_model.dart';
import '../widgets/month_grid.dart';
import '../widgets/task_detail_sheet.dart';
import '../widgets/task_tiles.dart';

class CalendarView extends StatelessWidget {
  const CalendarView({super.key, required this.createViewModel});

  final CalendarViewModel Function() createViewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navCalendar)),
    body: ViewModelBuilder(
      create: createViewModel,
      builder: (context, viewModel) => LoadState(
        isLoading: viewModel.isLoading,
        hasError: viewModel.hasError,
        onRetry: viewModel.load,
        builder: (context) => _CalendarContent(viewModel: viewModel),
      ),
    ),
  );
}

class _CalendarContent extends StatelessWidget {
  const _CalendarContent({required this.viewModel});

  final CalendarViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.onSurfaceVariant;
    final progress = viewModel.selectedProgress;
    final tasks = viewModel.selectedTasks;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          GestureDetector(
            onHorizontalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (velocity != 0) viewModel.changeMonth(velocity < 0 ? 1 : -1);
            },
            child: AppCard(
              child: Column(
                spacing: 10,
                children: [
                  Row(
                    spacing: 10,
                    children: [
                      Expanded(
                        child: Text(
                          l10n.monthYear(viewModel.month),
                          style: context.texts.titleMedium,
                        ),
                      ),
                      _Legend(
                        label: l10n.legendDone,
                        color: context.statusColors.success,
                      ),
                      _Legend(
                        label: l10n.legendPartial,
                        color: context.statusColors.warning,
                      ),
                    ],
                  ),
                  MonthGrid(viewModel: viewModel),
                ],
              ),
            ),
          ),
          AppCard(
            style: AppCardStyle.tonal,
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.dayTitle(viewModel.selectedDay, viewModel.now()),
                        style: context.texts.titleSmall,
                      ),
                      Text(
                        l10n.dayStats(progress.done, progress.pending),
                        style: context.texts.bodySmall?.copyWith(color: muted),
                      ),
                    ],
                  ),
                ),
                AppTag('${progress.percent}%', isPill: true),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 8,
            children: [
              Text(
                l10n.selectedDayTasks,
                style: context.texts.titleSmall?.copyWith(color: muted),
              ),
              if (tasks.isEmpty) EmptyTasksCard(l10n.noDayTasks),
              for (final task in tasks)
                CalendarTaskTile(
                  key: ValueKey(task.id),
                  task: task,
                  onTap: () => showTaskDetail(context, viewModel, task),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Legend extends StatelessWidget {
  const _Legend({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 4,
    children: [
      ColorDot(color: color, size: 5),
      Text(label, style: context.texts.bodySmall?.copyWith(color: color)),
    ],
  );
}
