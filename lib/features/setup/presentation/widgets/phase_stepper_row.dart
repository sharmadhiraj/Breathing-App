import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:material_ui/material_ui.dart';

class PhaseStepperRow extends StatelessWidget {
  const PhaseStepperRow({
    required this.label,
    required this.seconds,
    required this.onChanged,
    super.key,
  });

  final String label;
  final int seconds;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Container(
      height: 54,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: colors.row,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(child: _buildLabel(colors)),
          _buildDecrease(),
          _buildValue(colors),
          _buildIncrease(),
        ],
      ),
    );
  }

  Widget _buildLabel(AppColors colors) {
    return Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: AppTextStyles.lato(size: 13, color: colors.textPrimary),
    );
  }

  Widget _buildValue(AppColors colors) {
    return SizedBox(
      width: 44,
      child: Text(
        "${seconds}s",
        textAlign: TextAlign.center,
        style: AppTextStyles.quicksand(
          size: 18,
          weight: 500,
          color: colors.textPrimary,
        ),
      ),
    );
  }

  Widget _buildDecrease() {
    return _StepButton(
      icon: Icons.remove,
      semanticLabel: "Decrease $label",
      onPressed: seconds > PhaseDurations.minSeconds
          ? () => onChanged(seconds - 1)
          : null,
    );
  }

  Widget _buildIncrease() {
    return _StepButton(
      icon: Icons.add,
      semanticLabel: "Increase $label",
      onPressed: seconds < PhaseDurations.maxSeconds
          ? () => onChanged(seconds + 1)
          : null,
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.semanticLabel,
    required this.onPressed,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Semantics(
      button: true,
      enabled: onPressed != null,
      label: semanticLabel,
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: 28,
        child: Material(
          color: colors.stepperButton,
          shape: const CircleBorder(),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onPressed,
            child: Icon(
              icon,
              size: 16,
              color: onPressed == null
                  ? colors.textTertiary
                  : colors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
