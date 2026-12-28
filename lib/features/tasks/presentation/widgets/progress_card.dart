import 'package:material_ui/material_ui.dart';

import '../../../../core/localization.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_progress_bar.dart';
import '../../domain/entities/task_progress.dart';

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key, required this.progress});

  final TaskProgress progress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;
    final texts = context.texts;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        spacing: 12,
        children: [
          Row(
            spacing: 12,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 2,
                  children: [
                    Text(
                      l10n.dailyProgress,
                      style: texts.labelMedium?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                    Text(
                      l10n.tasksProgress(
                        done: progress.done,
                        total: progress.total,
                      ),
                      style: texts.titleMedium?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 54,
                height: 54,
                padding: const EdgeInsets.all(4),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primary,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: FittedBox(
                  child: Text(
                    '${progress.percent}%',
                    style: texts.titleMedium?.copyWith(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: colors.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
          AppProgressBar(percent: progress.percent),
        ],
      ),
    );
  }
}
