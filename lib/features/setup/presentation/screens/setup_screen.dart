import 'package:breathing_app/core/constants/app_assets.dart';
import 'package:breathing_app/core/layout/app_breakpoints.dart';
import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/core/theme/app_text_styles.dart';
import 'package:breathing_app/core/widgets/credit_footer.dart';
import 'package:breathing_app/core/widgets/pill_button.dart';
import 'package:breathing_app/core/widgets/screen_frame.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_state.dart';
import 'package:breathing_app/features/setup/presentation/widgets/settings_card.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class SetupScreen extends StatelessWidget {
  const SetupScreen({required this.onStart, super.key});

  final ValueChanged<BreathingSettings> onStart;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      maxWidth: AppBreakpoints.cardMaxWidth,
      child: BlocBuilder<SetupBloc, SetupState>(
        builder: (BuildContext context, SetupState state) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(context),
            const SizedBox(height: 24),
            SettingsCard(settings: state.settings),
            const SizedBox(height: 28),
            PillButton(
              label: "Start breathing",
              iconAsset: AppAssets.breathIcon,
              onPressed: () => onStart(state.settings),
            ),
            if (kIsWeb) ...[const SizedBox(height: 16), const CreditFooter()],
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final AppColors colors = AppColors.of(context);
    final bool isWide = AppBreakpoints.isWide(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        Text(
          "Set your pace",
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(fontSize: isWide ? 32 : 24),
        ),
        Text(
          "Customise your breathing session. You can always change this later.",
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
