import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:material_ui/material_ui.dart';

enum PillButtonKind { primary, secondary, tertiary, link }

class PillButton extends StatelessWidget {
  const PillButton({
    required this.label,
    required this.onPressed,
    this.kind = PillButtonKind.primary,
    this.iconAsset,
    this.isIconLeading = false,
    this.size = const Size(271, 56),
    super.key,
  });

  final String label;
  final VoidCallback onPressed;
  final PillButtonKind kind;
  final String? iconAsset;
  final bool isIconLeading;
  final Size size;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    final (Color background, Color foreground) = _resolveColors(colors);
    final bool isLink = kind == PillButtonKind.link;
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: size.width,
        maxWidth: size.width,
        minHeight: size.height,
      ),
      child: TextButton(
        onPressed: onPressed,
        style: TextButton.styleFrom(
          backgroundColor: isLink ? Colors.transparent : background,
          foregroundColor: foreground,
          minimumSize: Size(size.width, size.height),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
          shape: const StadiumBorder(),
          textStyle: AppTextStyles.lato(size: isLink ? 14 : 16),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
        child: _buildContent(foreground),
      ),
    );
  }

  Widget _buildContent(Color foreground) {
    final Widget text = Flexible(
      child: Text(label, textAlign: TextAlign.center),
    );
    final String? icon = iconAsset;
    final Widget? image = icon == null
        ? null
        : Image.asset(icon, width: 24, height: 24, color: foreground);
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 8,
      children: [if (isIconLeading) ?image, text, if (!isIconLeading) ?image],
    );
  }

  (Color, Color) _resolveColors(AppColors colors) {
    return switch (kind) {
      PillButtonKind.primary => (colors.primary, colors.onPrimary),
      PillButtonKind.secondary => (
        colors.secondaryButton,
        colors.onSecondaryButton,
      ),
      PillButtonKind.tertiary => (
        colors.tertiaryButton,
        colors.onTertiaryButton,
      ),
      PillButtonKind.link => (Colors.transparent, colors.title),
    };
  }
}
