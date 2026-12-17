import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/widgets/pausable_animation.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:material_ui/material_ui.dart';

class SessionProgressBar extends StatelessWidget {
  const SessionProgressBar({required this.state, super.key});

  static const double width = 240;
  static const double height = 8;

  final SessionState state;

  @override
  Widget build(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    final int total = state.config.totalSeconds;
    final int completed = state.completedSeconds;
    return Semantics(
      label: "Session progress",
      value: "${(state.progress * 100).round()} percent",
      child: SizedBox(
        width: width,
        height: height,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: colors.progressTrack,
            borderRadius: BorderRadius.circular(height / 2),
          ),
          child: PausableAnimation(
            from: completed / total,
            to: (completed + 1) / total,
            duration: const Duration(seconds: 1),
            isPaused: state.isPaused,
            restartKey: completed,
            builder: (BuildContext context, double fraction) => Align(
              alignment: Alignment.centerLeft,
              child: Container(
                width: (width * fraction).clamp(height / 2, width),
                height: height,
                decoration: BoxDecoration(
                  color: colors.progressFill,
                  borderRadius: BorderRadius.circular(height / 2),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
