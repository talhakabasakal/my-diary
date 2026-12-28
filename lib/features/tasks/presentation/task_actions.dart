import 'package:material_ui/material_ui.dart';

import '../../../core/localization.dart';
import '../../../core/widgets/app_message.dart';
import '../domain/entities/task.dart';
import 'view_models/task_list_view_model.dart';

Future<void> toggleTask(
  BuildContext context,
  TaskListViewModel viewModel,
  Task task,
) async {
  final l10n = context.l10n;
  final showMessage = messengerOf(context);
  final isSaved = await viewModel.toggle(task);
  showMessage(
    !isSaved
        ? l10n.genericError
        : task.isCompleted
        ? l10n.snackUndone
        : l10n.snackDone,
  );
}

Future<void> deleteTask(
  BuildContext context,
  TaskListViewModel viewModel,
  Task task,
) async {
  final l10n = context.l10n;
  final showMessage = messengerOf(context);
  final isDeleted = await viewModel.delete(task);
  showMessage(isDeleted ? l10n.snackDeleted : l10n.genericError);
}
