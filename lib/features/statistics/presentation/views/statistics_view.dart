import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_progress_bar.dart';
import '../../../../core/widgets/load_state.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../tasks/domain/entities/task.dart';
import '../../../tasks/domain/entities/task_progress.dart';
import '../../domain/entities/statistics.dart';
import '../view_models/statistics_view_model.dart';
import '../widgets/weekly_chart.dart';

class StatisticsView extends StatelessWidget {
  const StatisticsView({super.key, required this.createViewModel});

  final StatisticsViewModel Function() createViewModel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(context.l10n.navStats)),
    body: ViewModelBuilder(
      create: createViewModel,
      builder: (context, viewModel) => LoadState(
        isLoading: viewModel.isLoading,
        hasError: viewModel.hasError,
        onRetry: viewModel.load,
        builder: (context) => switch (viewModel.statistics) {
          final statistics? => _StatisticsContent(
            statistics: statistics,
            today: viewModel.today,
          ),
          null => const SizedBox.shrink(),
        },
      ),
    ),
  );
}

class _StatisticsContent extends StatelessWidget {
  const _StatisticsContent({required this.statistics, required this.today});

  final Statistics statistics;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final status = context.statusColors;
    final change = statistics.weeklyChange;
    final bestDay = statistics.bestDay;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 14,
        children: [
          _Pair(
            _HighlightCard(
              label: l10n.completionRate,
              value: '${statistics.thisWeek.percent}%',
              valueStyle: context.texts.headlineMedium,
              detail: change == null
                  ? l10n.noLastWeekData
                  : l10n.vsLastWeek(change < 0 ? '-' : '+', change.abs()),
              background: colors.primaryContainer,
              foreground: colors.onPrimaryContainer,
            ),
            _HighlightCard(
              label: l10n.bestDayLabel,
              value: bestDay == null ? '—' : l10n.weekday(bestDay.day),
              valueStyle: context.texts.titleLarge?.copyWith(
                color: colors.primary,
              ),
              detail: bestDay == null
                  ? l10n.noStatsYet
                  : l10n.bestDaySub(bestDay.progress.percent),
            ),
          ),
          WeeklyChart(days: statistics.days, today: today),
          _Pair(
            _CountCard(
              count: statistics.overall.done,
              label: l10n.completedLabel,
              icon: Icons.task_alt,
              background: status.successContainer,
              foreground: status.onSuccessContainer,
            ),
            _CountCard(
              count: statistics.overall.pending,
              label: l10n.pendingLabel,
              icon: Icons.pending_actions,
              background: status.warningContainer,
              foreground: status.warning,
            ),
          ),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: 12,
              children: [
                Text(l10n.categoryBreakdown, style: context.texts.titleMedium),
                for (final MapEntry(key: category, value: progress)
                    in statistics.categories.entries)
                  _CategoryRow(
                    label: _categoryName(l10n, category),
                    progress: progress,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _categoryName(AppLocalizations l10n, TaskCategory category) =>
      switch (category) {
        TaskCategory.work => l10n.catWork,
        TaskCategory.personal => l10n.catPersonal,
        TaskCategory.health => l10n.catHealth,
        TaskCategory.learning => l10n.catLearning,
      };
}

class _Pair extends StatelessWidget {
  const _Pair(this.first, this.second);

  final Widget first;
  final Widget second;

  @override
  Widget build(BuildContext context) => IntrinsicHeight(
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Expanded(child: first),
        Expanded(child: second),
      ],
    ),
  );
}

class _HighlightCard extends StatelessWidget {
  const _HighlightCard({
    required this.label,
    required this.value,
    required this.valueStyle,
    required this.detail,
    this.background,
    this.foreground,
  });

  final String label;
  final String value;
  final TextStyle? valueStyle;
  final String detail;
  final Color? background;
  final Color? foreground;

  @override
  Widget build(BuildContext context) {
    final muted = foreground ?? context.colors.onSurfaceVariant;
    return AppCard(
      style: background == null ? AppCardStyle.elevated : AppCardStyle.tonal,
      color: background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 3,
        children: [
          Text(label, style: context.texts.labelSmall?.copyWith(color: muted)),
          Text(value, style: valueStyle?.copyWith(color: foreground)),
          Text(detail, style: context.texts.bodySmall?.copyWith(color: muted)),
        ],
      ),
    );
  }
}

class _CountCard extends StatelessWidget {
  const _CountCard({
    required this.count,
    required this.label,
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final int count;
  final String label;
  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) => AppCard(
    style: AppCardStyle.outlined,
    child: Row(
      spacing: 10,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(11),
          ),
          child: Icon(icon, size: 22, color: foreground),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('$count', style: context.texts.titleLarge),
              Text(
                label,
                style: context.texts.bodySmall?.copyWith(
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class _CategoryRow extends StatelessWidget {
  const _CategoryRow({required this.label, required this.progress});

  final String label;
  final TaskProgress progress;

  @override
  Widget build(BuildContext context) => Column(
    spacing: 5,
    children: [
      Row(
        children: [
          Expanded(child: Text(label, style: context.texts.labelMedium)),
          Text(
            context.l10n.categoryStats(
              progress.done,
              progress.total,
              progress.percent,
            ),
            style: context.texts.bodySmall?.copyWith(
              color: context.colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
      AppProgressBar(percent: progress.percent, height: 6),
    ],
  );
}
