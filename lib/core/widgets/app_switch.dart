import 'package:material_ui/material_ui.dart';

import '../status_colors.dart';

class AppSwitch extends StatelessWidget {
  const AppSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    child: Switch(
      value: value,
      onChanged: onChanged,
      thumbIcon: WidgetStatePropertyAll(
        Icon(value ? Icons.check : Icons.close),
      ),
    ),
  );
}

class SwitchLabel extends StatelessWidget {
  const SwitchLabel({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: context.texts.titleSmall),
      Text(
        subtitle,
        style: context.texts.bodySmall?.copyWith(
          color: context.colors.onSurfaceVariant,
        ),
      ),
    ],
  );
}
