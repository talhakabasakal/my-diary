import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/dates.dart';
import '../../../../core/localization.dart';
import '../../../../core/routes.dart';
import '../../../../core/status_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_message.dart';
import '../../../../core/widgets/app_switch.dart';
import '../../../../core/widgets/load_state.dart';
import '../../../../core/widgets/select_chip.dart';
import '../../../../core/widgets/view_model_builder.dart';
import '../../domain/entities/task.dart';
import '../task_labels.dart';
import '../view_models/task_form_view_model.dart';

class TaskFormView extends StatelessWidget {
  const TaskFormView({super.key, required this.createViewModel});

  final TaskFormViewModel Function() createViewModel;

  @override
  Widget build(BuildContext context) => ViewModelBuilder(
    create: createViewModel,
    builder: (context, viewModel) => Scaffold(
      appBar: AppBar(
        title: Text(
          viewModel.isEditing
              ? context.l10n.editTaskHeader
              : context.l10n.addTaskHeader,
        ),
      ),
      body: LoadState(
        isLoading: viewModel.isLoading,
        hasError: viewModel.hasError,
        onRetry: viewModel.load,
        builder: (context) => _TaskForm(viewModel: viewModel),
      ),
    ),
  );
}

class _TaskForm extends StatefulWidget {
  const _TaskForm({required this.viewModel});

  final TaskFormViewModel viewModel;

  @override
  State<_TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<_TaskForm> {
  final _formKey = GlobalKey<FormState>();
  late final _title = TextEditingController(text: _viewModel.task?.title);
  late final _description = TextEditingController(
    text: _viewModel.task?.description,
  );

  TaskFormViewModel get _viewModel => widget.viewModel;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final l10n = context.l10n;
    final showMessage = messengerOf(context);
    if (!_viewModel.hasValidTimes) return showMessage(l10n.endBeforeStart);
    final isSaved = await _viewModel.save(
      title: _title.text,
      description: _description.text,
    );
    if (!isSaved) return showMessage(l10n.genericError);
    showMessage(_viewModel.isEditing ? l10n.snackUpdated : l10n.snackSaved);
    if (mounted) context.go(Routes.home);
  }

  Future<void> _pickTime(
    DateTime current,
    void Function({required int hour, required int minute}) onPicked,
  ) async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(current),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child ?? const SizedBox.shrink(),
      ),
    );
    if (time != null) onPicked(hour: time.hour, minute: time.minute);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 14,
          children: [
            TextFormField(
              controller: _title,
              textCapitalization: TextCapitalization.sentences,
              textInputAction: TextInputAction.next,
              validator: (value) => value == null || value.trim().isEmpty
                  ? l10n.requiredField
                  : null,
              decoration: InputDecoration(
                labelText: l10n.taskTitleLabel,
                hintText: l10n.taskTitlePlaceholder,
              ),
            ),
            TextFormField(
              controller: _description,
              textCapitalization: TextCapitalization.sentences,
              minLines: 2,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: l10n.taskDescLabel,
                hintText: l10n.taskDescPlaceholder,
              ),
            ),
            _Labeled(
              label: l10n.dateLabel,
              child: _DateSelector(viewModel: _viewModel),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: _TimeField(
                    label: l10n.startTimeLabel,
                    value: l10n.time(_viewModel.start),
                    onTap: () =>
                        _pickTime(_viewModel.start, _viewModel.selectStart),
                  ),
                ),
                Expanded(
                  child: _TimeField(
                    label: l10n.endTimeLabel,
                    value: l10n.time(_viewModel.end),
                    onTap: () =>
                        _pickTime(_viewModel.end, _viewModel.selectEnd),
                  ),
                ),
              ],
            ),
            _Labeled(
              label: l10n.categoryLabel,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final category in TaskCategory.values)
                    SelectChip(
                      label: l10n.category(category),
                      isSelected: category == _viewModel.category,
                      onTap: () => _viewModel.selectCategory(category),
                    ),
                ],
              ),
            ),
            _Labeled(
              label: l10n.priorityLabel,
              child: SegmentedButton<TaskPriority>(
                expandedInsets: EdgeInsets.zero,
                showSelectedIcon: false,
                segments: [
                  for (final priority in TaskPriority.values)
                    ButtonSegment(
                      value: priority,
                      label: Text(l10n.priority(priority)),
                    ),
                ],
                selected: {_viewModel.priority},
                onSelectionChanged: (selection) =>
                    _viewModel.selectPriority(selection.first),
              ),
            ),
            AppCard(
              style: AppCardStyle.outlined,
              child: Row(
                spacing: 10,
                children: [
                  Icon(
                    Icons.notifications_active_outlined,
                    color: context.colors.primary,
                  ),
                  Expanded(
                    child: SwitchLabel(
                      title: l10n.reminderTitle,
                      subtitle: l10n.reminderSub,
                    ),
                  ),
                  AppSwitch(
                    value: _viewModel.hasReminder,
                    onChanged: _viewModel.setReminder,
                    label: l10n.reminderTitle,
                  ),
                ],
              ),
            ),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.go(Routes.home),
                    child: Text(l10n.cancelBtn),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    onPressed: _viewModel.isSaving ? null : _submit,
                    icon: const Icon(Icons.check, size: 18),
                    label: Text(
                      _viewModel.isEditing
                          ? l10n.updateTaskBtn
                          : l10n.saveTaskBtn,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Labeled extends StatelessWidget {
  const _Labeled({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 6,
    children: [
      Text(
        label,
        style: context.texts.labelMedium?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
      child,
    ],
  );
}

class _DateSelector extends StatelessWidget {
  const _DateSelector({required this.viewModel});

  final TaskFormViewModel viewModel;

  Future<void> _pickDate(BuildContext context, DateTime initialDate) async {
    final now = viewModel.now();
    final earliest = DateTime(now.year - 1);
    final latest = DateTime(now.year + 5);
    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: initialDate.isBefore(earliest) ? initialDate : earliest,
      lastDate: initialDate.isAfter(latest) ? initialDate : latest,
    );
    if (date != null) viewModel.selectDate(date);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final today = viewModel.now().dateOnly;
    final tomorrow = today.addDays(1);
    final isOther = viewModel.date != today && viewModel.date != tomorrow;
    final other = isOther ? viewModel.date : today.addDays(2);
    final isThisWeek = other.isAfter(today) && other.isBefore(today.addDays(7));
    return Row(
      spacing: 8,
      children: [
        for (final (label, isSelected, onTap) in [
          (
            l10n.dayToday,
            viewModel.date == today,
            () => viewModel.selectDate(today),
          ),
          (
            l10n.dayTomorrow,
            viewModel.date == tomorrow,
            () => viewModel.selectDate(tomorrow),
          ),
          (
            isThisWeek ? l10n.weekday(other) : l10n.shortDate(other),
            isOther,
            () => _pickDate(context, other),
          ),
        ])
          Expanded(
            child: SelectChip(
              label: label,
              isSelected: isSelected,
              showCheckmark: false,
              onTap: onTap,
            ),
          ),
      ],
    );
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(labelText: label),
        child: Text(value, style: context.texts.bodyLarge),
      ),
    ),
  );
}
