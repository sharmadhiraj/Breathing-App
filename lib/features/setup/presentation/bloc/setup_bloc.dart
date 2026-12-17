import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/load_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/save_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_event.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SetupBloc extends Bloc<SetupEvent, SetupState> {
  SetupBloc({
    required LoadSettings loadSettings,
    required SaveSettings saveSettings,
  }) : _saveSettings = saveSettings,
       super(SetupState(loadSettings())) {
    on<BreathDurationSelected>(
      (event, emit) =>
          _update(emit, state.settings.withBreathDuration(event.seconds)),
    );
    on<RoundsSelected>(
      (event, emit) => _update(emit, state.settings.withRounds(event.rounds)),
    );
    on<AdvancedTimingToggled>(
      (event, emit) => _update(
        emit,
        state.settings.withAdvancedTiming(
          isOpen: !state.settings.isAdvancedTimingOpen,
        ),
      ),
    );
    on<PhaseDurationsChanged>(
      (event, emit) =>
          _update(emit, state.settings.withPhaseDurations(event.durations)),
    );
    on<SoundToggled>(
      (event, emit) =>
          _update(emit, state.settings.withSound(isEnabled: event.isEnabled)),
    );
  }

  final SaveSettings _saveSettings;

  Future<void> _update(
    Emitter<SetupState> emit,
    BreathingSettings settings,
  ) async {
    emit(SetupState(settings));
    await _saveSettings(settings);
  }
}
