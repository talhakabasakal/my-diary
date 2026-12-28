import 'package:material_ui/material_ui.dart';

class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.success,
    required this.successContainer,
    required this.onSuccessContainer,
    required this.warning,
    required this.warningContainer,
  });

  static const light = StatusColors(
    success: Color(0xFF1B6D38),
    successContainer: Color(0xFFA4F5B4),
    onSuccessContainer: Color(0xFF00210B),
    warning: Color(0xFF8C5000),
    warningContainer: Color(0xFFFFDDB3),
  );

  static const dark = StatusColors(
    success: Color(0xFF89D89A),
    successContainer: Color(0xFF005323),
    onSuccessContainer: Color(0xFFA4F5B4),
    warning: Color(0xFFFFB951),
    warningContainer: Color(0xFF633F00),
  );

  final Color success;
  final Color successContainer;
  final Color onSuccessContainer;
  final Color warning;
  final Color warningContainer;

  @override
  StatusColors copyWith() => this;

  @override
  StatusColors lerp(StatusColors? other, double t) => other == null
      ? this
      : StatusColors(
          success: Color.lerp(success, other.success, t) ?? success,
          successContainer:
              Color.lerp(successContainer, other.successContainer, t) ??
              successContainer,
          onSuccessContainer:
              Color.lerp(onSuccessContainer, other.onSuccessContainer, t) ??
              onSuccessContainer,
          warning: Color.lerp(warning, other.warning, t) ?? warning,
          warningContainer:
              Color.lerp(warningContainer, other.warningContainer, t) ??
              warningContainer,
        );
}

extension ThemeContext on BuildContext {
  ColorScheme get colors => Theme.of(this).colorScheme;
  TextTheme get texts => Theme.of(this).textTheme;
  StatusColors get statusColors =>
      Theme.of(this).extension<StatusColors>() ?? StatusColors.light;
}
