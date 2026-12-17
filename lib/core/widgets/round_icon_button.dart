import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class RoundIconButton extends StatelessWidget {
  const RoundIconButton({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
    this.size = 40,
    this.iconSize = 20,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  });

  final Widget icon;
  final String semanticLabel;
  final VoidCallback onPressed;
  final double size;
  final double iconSize;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: Material(
          color: backgroundColor ?? colors.iconButtonBackground,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Center(
              child: IconTheme(
                data: IconThemeData(
                  size: iconSize,
                  color: foregroundColor ?? colors.iconButtonForeground,
                ),
                child: icon,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
