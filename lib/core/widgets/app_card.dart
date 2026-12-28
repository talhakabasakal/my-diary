import 'package:material_ui/material_ui.dart';

import '../status_colors.dart';

enum AppCardStyle { elevated, tonal, outlined }

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.style = AppCardStyle.elevated,
    this.padding = const EdgeInsets.all(14),
    this.color,
    this.onTap,
  });

  final Widget child;
  final AppCardStyle style;
  final EdgeInsets padding;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final borderRadius = BorderRadius.circular(16);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: style == AppCardStyle.elevated
            ? const [
                BoxShadow(
                  color: Color(0x0F000000),
                  offset: Offset(0, 1),
                  blurRadius: 2,
                ),
                BoxShadow(
                  color: Color(0x0A000000),
                  offset: Offset(0, 1),
                  blurRadius: 3,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: Material(
        color:
            color ??
            (style == AppCardStyle.tonal
                ? colors.surfaceContainerLow
                : colors.surfaceContainerLowest),
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: style == AppCardStyle.outlined
              ? BorderSide(color: colors.outlineVariant)
              : BorderSide.none,
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}
