import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:breathing_app/features/setup/presentation/widgets/phase_stepper_row.dart';
import 'package:breathing_app/features/setup/presentation/widgets/setting_section_header.dart';
import 'package:material_ui/material_ui.dart';

class AdvancedTimingSection extends StatelessWidget {
  const AdvancedTimingSection({
    required this.durations,
    required this.isOpen,
    required this.onToggle,
    required this.onChanged,
    super.key,
  });

  final PhaseDurations durations;
  final bool isOpen;
  final VoidCallback onToggle;
  final ValueChanged<PhaseDurations> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildHeader(context),
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          alignment: Alignment.topCenter,
          child: isOpen ? _buildRows() : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    return Semantics(
      button: true,
      expanded: isOpen,
      label: "Advanced timing",
      excludeSemantics: true,
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            children: [
              const Expanded(
                child: SettingSectionHeader(
                  title: "Advanced timing",
                  subtitle: "Set different durations for each phase",
                ),
              ),
              AnimatedRotation(
                turns: isOpen ? 0.5 : 0,
                duration: const Duration(milliseconds: 250),
                child: Icon(
                  Icons.keyboard_arrow_down,
                  color: colors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRows() {
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Column(
        spacing: 8,
        children: [
          PhaseStepperRow(
            label: "Breathe in",
            seconds: durations.breatheIn,
            onChanged: (int value) =>
                onChanged(durations.copyWith(breatheIn: value)),
          ),
          PhaseStepperRow(
            label: "Hold in",
            seconds: durations.holdIn,
            onChanged: (int value) =>
                onChanged(durations.copyWith(holdIn: value)),
          ),
          PhaseStepperRow(
            label: "Breathe out",
            seconds: durations.breatheOut,
            onChanged: (int value) =>
                onChanged(durations.copyWith(breatheOut: value)),
          ),
          PhaseStepperRow(
            label: "Hold out",
            seconds: durations.holdOut,
            onChanged: (int value) =>
                onChanged(durations.copyWith(holdOut: value)),
          ),
        ],
      ),
    );
  }
}
