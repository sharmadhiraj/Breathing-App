import 'package:breathing_app/core/theme/app_colors.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_event.dart';
import 'package:breathing_app/features/setup/presentation/widgets/advanced_timing_section.dart';
import 'package:breathing_app/features/setup/presentation/widgets/option_section.dart';
import 'package:breathing_app/features/setup/presentation/widgets/sound_toggle_tile.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsCard extends StatelessWidget {
  const SettingsCard({required this.settings, super.key});

  final BreathingSettings settings;

  @override
  Widget build(BuildContext context) {
    final SetupBloc bloc = context.read<SetupBloc>();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.of(context).card,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildDuration(bloc),
            _buildDivider(),
            _buildRounds(bloc),
            _buildDivider(),
            _buildAdvancedTiming(bloc),
            const SizedBox(height: 16),
            _buildSound(bloc),
          ],
        ),
      ),
    );
  }

  Widget _buildDuration(SetupBloc bloc) {
    return OptionSection(
      title: "Breath duration",
      subtitle: "Seconds per phase",
      options: BreathingSettings.breathDurationOptions,
      selected: settings.breathDuration,
      labelOf: (int seconds) => "${seconds}s",
      onSelected: (int seconds) => bloc.add(BreathDurationSelected(seconds)),
    );
  }

  Widget _buildRounds(SetupBloc bloc) {
    return OptionSection(
      title: "Rounds",
      subtitle: "Full box breathing cycles",
      options: BreathingSettings.roundsOptions,
      selected: settings.rounds,
      labelOf: _roundsLabel,
      chipHeight: 48,
      onSelected: (int rounds) => bloc.add(RoundsSelected(rounds)),
    );
  }

  Widget _buildAdvancedTiming(SetupBloc bloc) {
    return AdvancedTimingSection(
      durations: settings.phaseDurations,
      isOpen: settings.isAdvancedTimingOpen,
      onToggle: () => bloc.add(const AdvancedTimingToggled()),
      onChanged: (durations) => bloc.add(PhaseDurationsChanged(durations)),
    );
  }

  Widget _buildSound(SetupBloc bloc) {
    return SoundToggleTile(
      isEnabled: settings.isSoundEnabled,
      onChanged: (bool isEnabled) =>
          bloc.add(SoundToggled(isEnabled: isEnabled)),
    );
  }

  Widget _buildDivider() {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Divider(),
    );
  }

  static String _roundsLabel(int rounds) {
    return switch (rounds) {
      2 => "2 quick",
      4 => "4 calm",
      6 => "6 deep",
      8 => "8 zen",
      _ => "$rounds",
    };
  }
}
