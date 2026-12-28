import 'package:material_ui/material_ui.dart';

import '../status_colors.dart';

class AppProgressBar extends StatelessWidget {
  const AppProgressBar({super.key, required this.percent, this.height = 8});

  final int percent;
  final double height;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder(
    tween: Tween<double>(end: percent / 100),
    duration: const Duration(milliseconds: 320),
    curve: const Cubic(0.2, 0, 0, 1),
    builder: (context, value, _) => LinearProgressIndicator(
      value: value,
      minHeight: height,
      borderRadius: BorderRadius.circular(height),
      backgroundColor: context.colors.primary.withValues(alpha: 0.16),
      stopIndicatorColor: Colors.transparent,
    ),
  );
}
