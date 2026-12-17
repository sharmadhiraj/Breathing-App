import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/core/layout/app_breakpoints.dart';
import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/core/widgets/pill_button.dart';
import 'package:breathing_app/core/widgets/screen_frame.dart';
import 'package:material_ui/material_ui.dart';
import 'package:lottie/lottie.dart';

class FinishScreen extends StatelessWidget {
  const FinishScreen({
    required this.onStartAgain,
    required this.onBackToSetup,
    super.key,
  });

  final VoidCallback onStartAgain;
  final VoidCallback onBackToSetup;

  @override
  Widget build(BuildContext context) {
    final bool isWide = AppBreakpoints.isWide(context);
    return ScreenFrame(
      maxWidth: 320,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildCheckmark(),
          const SizedBox(height: 40),
          _buildMessage(context),
          const SizedBox(height: 24),
          PillButton(
            label: "Start again",
            iconAsset: AppAssets.breathIcon,
            onPressed: onStartAgain,
          ),
          const SizedBox(height: 16),
          PillButton(
            label: isWide ? "Back to home" : "Back to set up",
            kind: isWide ? PillButtonKind.link : PillButtonKind.tertiary,
            size: isWide ? const Size(160, 40) : const Size(196, 52),
            onPressed: onBackToSetup,
          ),
        ],
      ),
    );
  }

  Widget _buildCheckmark() {
    return SizedBox.square(
      dimension: 80,
      child: Transform.scale(
        scale: 2.7,
        child: Lottie.asset(AppAssets.completeAnimation, repeat: false),
      ),
    );
  }

  Widget _buildMessage(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 12,
      children: [
        Text(
          "You did it! \u{1F389}",
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(
          "Great rounds of calm, just like that. Your mind thanks you.",
          textAlign: TextAlign.center,
          style: AppTextStyles.quicksand(
            size: 14,
            weight: 400,
            color: colors.textSecondary,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
