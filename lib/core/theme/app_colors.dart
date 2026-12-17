import 'package:material_ui/material_ui.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.primary,
    required this.onPrimary,
    required this.title,
    required this.textPrimary,
    required this.textSecondary,
    required this.textTertiary,
    required this.card,
    required this.chip,
    required this.chipSelected,
    required this.accent,
    required this.row,
    required this.stepperButton,
    required this.divider,
    required this.switchActive,
    required this.switchInactive,
    required this.iconButtonBackground,
    required this.iconButtonForeground,
    required this.bubbleCenter,
    required this.bubbleEdge,
    required this.bubbleBorder,
    required this.progressTrack,
    required this.progressFill,
    required this.cycleLabel,
    required this.secondaryButton,
    required this.onSecondaryButton,
    required this.tertiaryButton,
    required this.onTertiaryButton,
    required this.closeBackground,
    required this.closeForeground,
    required this.success,
  });

  static const AppColors light = AppColors(
    primary: Color(0xFF630068),
    onPrimary: Colors.white,
    title: Color(0xFF630068),
    textPrimary: Color(0xFF141414),
    textSecondary: Color(0xFF737373),
    textTertiary: Color(0xFF8C8C8C),
    card: Color(0xCCFFFFFF),
    chip: Color(0xFFF7F7F7),
    chipSelected: Color(0xFFFFF8F0),
    accent: Color(0xFFE47B00),
    row: Color(0xFFF7F7F7),
    stepperButton: Colors.white,
    divider: Color(0xFFF2F2F2),
    switchActive: Color(0xFF630068),
    switchInactive: Color(0xFFD9D9D9),
    iconButtonBackground: Color(0x14000000),
    iconButtonForeground: Color(0xFF141414),
    bubbleCenter: Color(0xFFE0CBDF),
    bubbleEdge: Color(0xFFEBDDEC),
    bubbleBorder: Color(0xFFD9C3D8),
    progressTrack: Color(0xFFEDE3EF),
    progressFill: Color(0xFFE5541B),
    cycleLabel: Color(0xFF7A1B7F),
    secondaryButton: Color(0xFFEFE6F0),
    onSecondaryButton: Color(0xFF2B0030),
    tertiaryButton: Color(0xFFF5F5F5),
    onTertiaryButton: Color(0xFF141414),
    closeBackground: Color(0x14000000),
    closeForeground: Color(0xFFA3A3A3),
    success: Color(0xFF2BAF4A),
  );

  static const AppColors dark = AppColors(
    primary: Color(0xFF823386),
    onPrimary: Colors.white,
    title: Colors.white,
    textPrimary: Colors.white,
    textSecondary: Color(0xFFB0B0B0),
    textTertiary: Color(0xFF9A93A6),
    card: Color(0x1FFFFFFF),
    chip: Color(0xFF141414),
    chipSelected: Color(0xFF5C2D00),
    accent: Color(0xFFF58A00),
    row: Color(0xFF141414),
    stepperButton: Color(0xFF3F3F3F),
    divider: Color(0x14FFFFFF),
    switchActive: Color(0xFF9B5BA0),
    switchInactive: Color(0xFF4A4A4A),
    iconButtonBackground: Color(0xFF312741),
    iconButtonForeground: Colors.white,
    bubbleCenter: Color(0xFF7A4A9E),
    bubbleEdge: Color(0xFF59377C),
    bubbleBorder: Color(0x66FFFFFF),
    progressTrack: Color(0xFF28002A),
    progressFill: Color(0xFFE5541B),
    cycleLabel: Colors.white,
    secondaryButton: Color(0xFF823386),
    onSecondaryButton: Colors.white,
    tertiaryButton: Color(0xFF424242),
    onTertiaryButton: Colors.white,
    closeBackground: Color(0xFF3E0A41),
    closeForeground: Colors.white,
    success: Color(0xFF2BAF4A),
  );

  final Color primary;
  final Color onPrimary;
  final Color title;
  final Color textPrimary;
  final Color textSecondary;
  final Color textTertiary;
  final Color card;
  final Color chip;
  final Color chipSelected;
  final Color accent;
  final Color row;
  final Color stepperButton;
  final Color divider;
  final Color switchActive;
  final Color switchInactive;
  final Color iconButtonBackground;
  final Color iconButtonForeground;
  final Color bubbleCenter;
  final Color bubbleEdge;
  final Color bubbleBorder;
  final Color progressTrack;
  final Color progressFill;
  final Color cycleLabel;
  final Color secondaryButton;
  final Color onSecondaryButton;
  final Color tertiaryButton;
  final Color onTertiaryButton;
  final Color closeBackground;
  final Color closeForeground;
  final Color success;

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      title: Color.lerp(title, other.title, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textTertiary: Color.lerp(textTertiary, other.textTertiary, t)!,
      card: Color.lerp(card, other.card, t)!,
      chip: Color.lerp(chip, other.chip, t)!,
      chipSelected: Color.lerp(chipSelected, other.chipSelected, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      row: Color.lerp(row, other.row, t)!,
      stepperButton: Color.lerp(stepperButton, other.stepperButton, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      switchActive: Color.lerp(switchActive, other.switchActive, t)!,
      switchInactive: Color.lerp(switchInactive, other.switchInactive, t)!,
      iconButtonBackground: Color.lerp(
        iconButtonBackground,
        other.iconButtonBackground,
        t,
      )!,
      iconButtonForeground: Color.lerp(
        iconButtonForeground,
        other.iconButtonForeground,
        t,
      )!,
      bubbleCenter: Color.lerp(bubbleCenter, other.bubbleCenter, t)!,
      bubbleEdge: Color.lerp(bubbleEdge, other.bubbleEdge, t)!,
      bubbleBorder: Color.lerp(bubbleBorder, other.bubbleBorder, t)!,
      progressTrack: Color.lerp(progressTrack, other.progressTrack, t)!,
      progressFill: Color.lerp(progressFill, other.progressFill, t)!,
      cycleLabel: Color.lerp(cycleLabel, other.cycleLabel, t)!,
      secondaryButton: Color.lerp(secondaryButton, other.secondaryButton, t)!,
      onSecondaryButton: Color.lerp(
        onSecondaryButton,
        other.onSecondaryButton,
        t,
      )!,
      tertiaryButton: Color.lerp(tertiaryButton, other.tertiaryButton, t)!,
      onTertiaryButton: Color.lerp(
        onTertiaryButton,
        other.onTertiaryButton,
        t,
      )!,
      closeBackground: Color.lerp(closeBackground, other.closeBackground, t)!,
      closeForeground: Color.lerp(closeForeground, other.closeForeground, t)!,
      success: Color.lerp(success, other.success, t)!,
    );
  }
}
