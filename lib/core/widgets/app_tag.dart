import 'package:material_ui/material_ui.dart';

import '../status_colors.dart';

class AppTag extends StatelessWidget {
  const AppTag(this.label, {super.key, this.icon, this.isPill = false})
    : isHighlighted = false;

  const AppTag.highlighted(this.label, {super.key, this.icon})
    : isPill = false,
      isHighlighted = true;

  final String label;
  final IconData? icon;
  final bool isPill;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = isHighlighted
        ? colors.onPrimaryContainer
        : colors.onSecondaryContainer;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isHighlighted
            ? colors.primaryContainer
            : colors.secondaryContainer,
        borderRadius: BorderRadius.circular(isPill ? 999 : 6),
      ),
      child: Padding(
        padding: isPill
            ? const EdgeInsets.symmetric(horizontal: 11, vertical: 5)
            : const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            if (icon != null) Icon(icon, size: 14, color: foreground),
            Flexible(
              child: Text(
                label,
                style: context.texts.labelSmall?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
