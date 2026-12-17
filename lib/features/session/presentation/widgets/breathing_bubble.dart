import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/widgets/pausable_animation.dart';
import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:material_ui/material_ui.dart';

class BreathingBubble extends StatelessWidget {
  const BreathingBubble({required this.state, super.key});

  static const double maxDiameter = 196;
  static const double minScale = 0.47;

  final SessionState state;

  @override
  Widget build(BuildContext context) {
    final BreathingPhase phase = state.step.phase;
    final (double from, double to) = _scaleRange(phase);
    final int? number = state.step.displayNumber(state.config);
    return SizedBox.square(
      dimension: maxDiameter,
      child: Center(
        child: PausableAnimation(
          from: from,
          to: to,
          duration: Duration(seconds: state.config.durationOf(phase)),
          isPaused: state.isPaused,
          restartKey: (phase, state.step.cycle),
          curve: Curves.easeInOut,
          builder: (BuildContext context, double scale) =>
              _buildCircle(context, scale, number),
        ),
      ),
    );
  }

  Widget _buildCircle(BuildContext context, double scale, int? number) {
    final AppColors colors = AppColors.of(context);
    return Container(
      width: maxDiameter * scale,
      height: maxDiameter * scale,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [colors.bubbleCenter, colors.bubbleEdge],
        ),
        border: Border.all(color: colors.bubbleBorder),
      ),
      child: number == null
          ? null
          : Text(
              "$number",
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: colors.textPrimary,
                fontSize: 32,
              ),
            ),
    );
  }

  (double, double) _scaleRange(BreathingPhase phase) {
    return switch (phase) {
      BreathingPhase.getReady => (1, minScale),
      BreathingPhase.breatheIn => (minScale, 1),
      BreathingPhase.holdIn => (1, 1),
      BreathingPhase.breatheOut => (1, minScale),
      BreathingPhase.holdOut => (minScale, minScale),
    };
  }
}
