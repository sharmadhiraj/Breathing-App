import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/core/widgets/pill_button.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_event.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:breathing_app/features/session/presentation/widgets/session_progress_bar.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionControls extends StatelessWidget {
  const SessionControls({required this.state, super.key});

  final SessionState state;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SessionProgressBar(state: state),
        const SizedBox(height: 10),
        Text(
          "Cycle ${state.step.cycle} of ${state.config.rounds}",
          style: AppTextStyles.quicksand(
            size: 12,
            weight: 500,
            color: AppColors.of(context).cycleLabel,
          ),
        ),
        const SizedBox(height: 24),
        _buildPauseButton(context),
      ],
    );
  }

  Widget _buildPauseButton(BuildContext context) {
    final SessionBloc bloc = context.read<SessionBloc>();
    return PillButton(
      label: state.isPaused ? "Resume" : "Pause",
      kind: PillButtonKind.secondary,
      iconAsset: state.isPaused ? AppAssets.playIcon : AppAssets.pauseIcon,
      isIconLeading: true,
      size: const Size(131, 56),
      onPressed: () => bloc.add(
        state.isPaused ? const SessionResumed() : const SessionPaused(),
      ),
    );
  }
}
