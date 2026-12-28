import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../domain/entities/task.dart';

extension TaskLabels on AppLocalizations {
  String category(TaskCategory category) => switch (category) {
    TaskCategory.work => catWork,
    TaskCategory.personal => catPersonal,
    TaskCategory.health => catHealth,
    TaskCategory.learning => catLearning,
  };

  String priority(TaskPriority priority) => switch (priority) {
    TaskPriority.low => prioLow,
    TaskPriority.medium => prioMedium,
    TaskPriority.high => prioHigh,
  };
}

extension TaskPriorityColor on TaskPriority {
  Color color(ColorScheme colors) => switch (this) {
    TaskPriority.low => colors.outline,
    TaskPriority.medium => colors.primary,
    TaskPriority.high => colors.error,
  };
}
