import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:material_ui/material_ui.dart';

class PhaseCaption extends StatelessWidget {
  const PhaseCaption({required this.phase, super.key});

  final BreathingPhase phase;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        Text(
          phase.title,
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(color: colors.textPrimary),
        ),
        Text(
          phase.hint,
          textAlign: TextAlign.center,
          style: AppTextStyles.quicksand(
            size: 14,
            weight: 300,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
