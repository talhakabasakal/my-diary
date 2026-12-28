import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_tag.dart';
import '../../../../core/widgets/load_state.dart';
import '../../../../core/widgets/select_chip.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../../domain/entities/task.dart';
import '../task_actions.dart';
import '../task_labels.dart';
import '../view_models/home_view_model.dart';
import '../widgets/progress_card.dart';
import '../widgets/task_detail_sheet.dart';
import '../widgets/task_tiles.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key, required this.createViewModel});

  final HomeViewModel Function() createViewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navHome)),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: () => context.go(Routes.newTask),
      icon: const Icon(Icons.add),
      label: Text(context.l10n.fabNewTask),
    ),
    body: ViewModelBuilder(
      create: createViewModel,
      builder: (context, viewModel) => LoadState(
        isLoading: viewModel.isLoading,
        hasError: viewModel.hasError,
        onRetry: viewModel.load,
        builder: (context) => _HomeContent(viewModel: viewModel),
      ),
    ),
  );
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.viewModel});

  final HomeViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final muted = context.colors.onSurfaceVariant;
    final progress = viewModel.progress;
    final visibleTasks = viewModel.visibleTasks;
    final upcomingTasks = viewModel.upcomingTasks;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 92),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          _Greeting(now: viewModel.now()),
          ProgressCard(progress: progress),
          _CategoryFilter(
            selected: viewModel.category,
            onSelected: viewModel.selectCategory,
          ),
          _Section(
            title: l10n.todaysTasks,
            trailing: Text(
              l10n.remainingText(progress.pending),
              style: context.texts.bodySmall?.copyWith(color: muted),
            ),
            children: [
              if (visibleTasks.isEmpty)
                EmptyTasksCard(
                  viewModel.category == null
                      ? l10n.noDayTasks
                      : l10n.emptyFilter,
                ),
              for (final task in visibleTasks)
                TodayTaskTile(
                  key: ValueKey(task.id),
                  task: task,
                  onToggle: () => toggleTask(context, viewModel, task),
                  onTap: () => showTaskDetail(context, viewModel, task),
                ),
            ],
          ),
          _Section(
            title: l10n.upcomingTasks,
            trailing: TextButton(
              onPressed: () => context.go(Routes.calendar),
              child: Text(l10n.viewAll),
            ),
            children: [
              if (upcomingTasks.isEmpty) EmptyTasksCard(l10n.noUpcomingTasks),
              for (final task in upcomingTasks)
                UpcomingTaskTile(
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

class _Greeting extends StatelessWidget {
  const _Greeting({required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.longDate(now),
                style: context.texts.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
              Text(switch (now.hour) {
                >= 5 && < 12 => l10n.greetingMorning,
                >= 12 && < 18 => l10n.greetingAfternoon,
                _ => l10n.greetingEvening,
              }, style: context.texts.headlineMedium),
            ],
          ),
        ),
        AppTag(l10n.dayToday, isPill: true),
      ],
    );
  }
}

class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter({required this.selected, required this.onSelected});

  final TaskCategory? selected;
  final ValueChanged<TaskCategory?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    clipBehavior: Clip.none,
    child: Row(
      spacing: 8,
      children: [
        for (final category in [null, ...TaskCategory.values])
          SelectChip(
            label: category == null
                ? context.l10n.allFilter
                : context.l10n.category(category),
            isSelected: category == selected,
            onTap: () => onSelected(category),
          ),
      ],
    ),
  );
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.trailing,
    required this.children,
  });

  final String title;
  final Widget trailing;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 10,
    children: [
      Row(
        children: [
          Expanded(child: Text(title, style: context.texts.titleMedium)),
          trailing,
        ],
      ),
      ...children,
    ],
  );
}
