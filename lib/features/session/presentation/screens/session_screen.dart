import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/core/widgets/round_icon_button.dart';
import 'package:breathing_app/core/widgets/screen_frame.dart';
import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:breathing_app/features/session/presentation/widgets/breathing_bubble.dart';
import 'package:breathing_app/features/session/presentation/widgets/phase_caption.dart';
import 'package:breathing_app/features/session/presentation/widgets/session_controls.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionScreen extends StatelessWidget {
  const SessionScreen({
    required this.onClose,
    required this.onFinished,
    super.key,
  });

  final VoidCallback onClose;
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SessionBloc, SessionState>(
      listenWhen: (SessionState previous, SessionState current) =>
          !previous.isFinished && current.isFinished,
      listener: (BuildContext context, SessionState state) => onFinished(),
      builder: (BuildContext context, SessionState state) => ScreenFrame(
        leading: RoundIconButton(
          icon: const Icon(Icons.close),
          semanticLabel: "End session",
          size: 36,
          iconSize: 18,
          backgroundColor: AppColors.of(context).closeBackground,
          foregroundColor: AppColors.of(context).closeForeground,
          onPressed: onClose,
        ),
        child: _buildContent(context, state),
      ),
    );
  }

  Widget _buildContent(BuildContext context, SessionState state) {
    final bool isGettingReady = state.step.phase == BreathingPhase.getReady;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!isGettingReady) ...[
          Text(
            "You're a natural",
            style: AppTextStyles.lato(
              size: 12,
              weight: FontWeight.w400,
              style: FontStyle.italic,
              color: AppColors.of(context).textTertiary,
            ),
          ),
          const SizedBox(height: 40),
        ],
        BreathingBubble(state: state),
        const SizedBox(height: 48),
        PhaseCaption(phase: state.step.phase),
        if (!isGettingReady) ...[
          const SizedBox(height: 28),
          SessionControls(state: state),
        ],
      ],
    );
  }
}
