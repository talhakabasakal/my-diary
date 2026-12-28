import 'package:material_ui/material_ui.dart';

import '../core/status_colors.dart';

const _lightScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF006874),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFF97F0FF),
  onPrimaryContainer: Color(0xFF001F24),
  secondary: Color(0xFF4A6267),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFCDE7EC),
  onSecondaryContainer: Color(0xFF051F23),
  tertiary: Color(0xFF525E7D),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFDAE2FF),
  onTertiaryContainer: Color(0xFF0E1B37),
  error: Color(0xFFBA1A1A),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFFFDAD6),
  onErrorContainer: Color(0xFF410002),
  surface: Color(0xFFF5FAFB),
  onSurface: Color(0xFF171D1E),
  onSurfaceVariant: Color(0xFF3F484A),
  outline: Color(0xFF6F797A),
  outlineVariant: Color(0xFFBFC8CA),
  surfaceContainerLowest: Color(0xFFFFFFFF),
  surfaceContainerLow: Color(0xFFEFF5F6),
  surfaceContainer: Color(0xFFE9EFF0),
  surfaceContainerHigh: Color(0xFFE3E9EA),
  surfaceContainerHighest: Color(0xFFDEE3E5),
  inverseSurface: Color(0xFF2B3133),
  onInverseSurface: Color(0xFFECF2F3),
  inversePrimary: Color(0xFF4FD8EB),
  surfaceTint: Colors.transparent,
);

const _darkScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF4FD8EB),
  onPrimary: Color(0xFF00363D),
  primaryContainer: Color(0xFF004F58),
  onPrimaryContainer: Color(0xFF97F0FF),
  secondary: Color(0xFFB1CBD0),
  onSecondary: Color(0xFF1C3438),
  secondaryContainer: Color(0xFF334B4F),
  onSecondaryContainer: Color(0xFFCDE7EC),
  tertiary: Color(0xFFBAC6EA),
  onTertiary: Color(0xFF24304D),
  tertiaryContainer: Color(0xFF3B4664),
  onTertiaryContainer: Color(0xFFDAE2FF),
  error: Color(0xFFFFB4AB),
  onError: Color(0xFF690005),
  errorContainer: Color(0xFF93000A),
  onErrorContainer: Color(0xFFFFDAD6),
  surface: Color(0xFF0E1415),
  onSurface: Color(0xFFDEE3E5),
  onSurfaceVariant: Color(0xFFBFC8CA),
  outline: Color(0xFF899294),
  outlineVariant: Color(0xFF3F484A),
  surfaceContainerLowest: Color(0xFF090F10),
  surfaceContainerLow: Color(0xFF171D1E),
  surfaceContainer: Color(0xFF1B2122),
  surfaceContainerHigh: Color(0xFF252B2C),
  surfaceContainerHighest: Color(0xFF303637),
  inverseSurface: Color(0xFFDEE3E5),
  onInverseSurface: Color(0xFF2B3133),
  inversePrimary: Color(0xFF006874),
  surfaceTint: Colors.transparent,
);

final ThemeData lightTheme = _buildTheme(_lightScheme, StatusColors.light);
final ThemeData darkTheme = _buildTheme(_darkScheme, StatusColors.dark);

TextStyle _text(double size, double height, [FontWeight? weight]) => TextStyle(
  fontSize: size,
  height: height / size,
  fontWeight: weight ?? FontWeight.w500,
  letterSpacing: 0,
);

ThemeData _buildTheme(ColorScheme colors, StatusColors statusColors) {
  final textTheme = TextTheme(
    headlineMedium: _text(26, 32),
    headlineSmall: _text(22, 28),
    titleLarge: _text(20, 26),
    titleMedium: _text(16, 22),
    titleSmall: _text(14, 20),
    bodyLarge: _text(15, 20, FontWeight.w400),
    bodyMedium: _text(14, 20, FontWeight.w400),
    bodySmall: _text(12, 16, FontWeight.w400),
    labelLarge: _text(14, 20),
    labelMedium: _text(12, 16),
    labelSmall: _text(11, 14),
  ).apply(bodyColor: colors.onSurface, displayColor: colors.onSurface);

  OutlineInputBorder border(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: color, width: width),
      );
  const buttonSize = Size(64, 44);
  const buttonPadding = EdgeInsets.symmetric(horizontal: 16);

  return ThemeData(
    colorScheme: colors,
    visualDensity: VisualDensity.standard,
    textTheme: textTheme,
    scaffoldBackgroundColor: colors.surface,
    extensions: [statusColors],
    appBarTheme: AppBarThemeData(
      toolbarHeight: 64,
      centerTitle: false,
      backgroundColor: colors.surface,
      scrolledUnderElevation: 0,
      titleTextStyle: _text(19, 24).copyWith(color: colors.onSurface),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 80,
      backgroundColor: colors.surfaceContainer,
      indicatorColor: colors.secondaryContainer,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final isSelected = states.contains(WidgetState.selected);
        return _text(
          12,
          16,
          isSelected ? FontWeight.w700 : FontWeight.w500,
        ).copyWith(
          color: isSelected ? colors.onSurface : colors.onSurfaceVariant,
        );
      }),
    ),
    inputDecorationTheme: InputDecorationThemeData(
      filled: true,
      fillColor: colors.surfaceContainerLowest,
      floatingLabelBehavior: FloatingLabelBehavior.always,
      floatingLabelStyle: TextStyle(
        color: colors.primary,
        fontWeight: FontWeight.w500,
      ),
      hintStyle: textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
      contentPadding: const EdgeInsets.all(14),
      prefixIconColor: colors.onSurfaceVariant,
      suffixIconColor: colors.onSurfaceVariant,
      enabledBorder: border(colors.outline),
      disabledBorder: border(colors.outlineVariant),
      focusedBorder: border(colors.primary, 2),
      errorBorder: border(colors.error),
      focusedErrorBorder: border(colors.error, 2),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        textStyle: textTheme.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: buttonSize,
        padding: buttonPadding,
        side: BorderSide(color: colors.outline),
        textStyle: textTheme.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        textStyle: _text(13, 18, FontWeight.w600),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colors.primary,
      foregroundColor: colors.onPrimary,
      extendedTextStyle: textTheme.labelLarge,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: colors.surfaceContainerLow,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
  );
}
