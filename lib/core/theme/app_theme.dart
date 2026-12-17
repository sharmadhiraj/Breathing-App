import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  const AppTheme._();

  static ThemeData get light => _build(Brightness.light, AppColors.light);

  static ThemeData get dark => _build(Brightness.dark, AppColors.dark);

  static ThemeData _build(Brightness brightness, AppColors colors) {
    final ColorScheme scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.light.primary,
          brightness: brightness,
        ).copyWith(
          primary: colors.primary,
          onPrimary: colors.onPrimary,
          surface: colors.card,
          onSurface: colors.textPrimary,
        );
    return ThemeData(
      brightness: brightness,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
      canvasColor: Colors.transparent,
      fontFamily: AppTextStyles.headingFamily,
      textTheme: _buildTextTheme(colors),
      extensions: [colors],
      splashFactory: InkRipple.splashFactory,
      switchTheme: _buildSwitchTheme(colors),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
    );
  }

  static TextTheme _buildTextTheme(AppColors colors) {
    return TextTheme(
      headlineMedium: AppTextStyles.quicksand(
        size: 24,
        weight: 700,
        color: colors.title,
      ),
      headlineSmall: AppTextStyles.quicksand(
        size: 24,
        weight: 500,
        color: colors.textPrimary,
      ),
      titleMedium: AppTextStyles.quicksand(
        size: 16,
        weight: 500,
        color: colors.textPrimary,
      ),
      bodyMedium: AppTextStyles.quicksand(
        size: 14,
        weight: 500,
        color: colors.textPrimary,
      ),
      bodySmall: AppTextStyles.quicksand(
        size: 12,
        weight: 400,
        color: colors.textTertiary,
      ),
      labelLarge: AppTextStyles.lato(size: 16, color: colors.onPrimary),
    );
  }

  static SwitchThemeData _buildSwitchTheme(AppColors colors) {
    return SwitchThemeData(
      thumbColor: const WidgetStatePropertyAll<Color>(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (Set<WidgetState> states) => states.contains(WidgetState.selected)
            ? colors.switchActive
            : colors.switchInactive,
      ),
      trackOutlineColor: const WidgetStatePropertyAll<Color>(
        Colors.transparent,
      ),
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
