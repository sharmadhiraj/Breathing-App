import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/core/widgets/round_icon_button.dart';
import 'package:breathing_app/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    return RoundIconButton(
      icon: ImageIcon(
        AssetImage(isDark ? AppAssets.sunIcon : AppAssets.moonIcon),
      ),
      semanticLabel: isDark ? "Switch to light mode" : "Switch to dark mode",
      onPressed: () =>
          context.read<ThemeCubit>().toggle(isCurrentlyDark: isDark),
    );
  }
}
