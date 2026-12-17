import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:equatable/equatable.dart';

sealed class SetupEvent extends Equatable {
  const SetupEvent();

  @override
  List<Object?> get props => [];
}

class BreathDurationSelected extends SetupEvent {
  const BreathDurationSelected(this.seconds);

  final int seconds;

  @override
  List<Object?> get props => [seconds];
}

class RoundsSelected extends SetupEvent {
  const RoundsSelected(this.rounds);

  final int rounds;

  @override
  List<Object?> get props => [rounds];
}

class AdvancedTimingToggled extends SetupEvent {
  const AdvancedTimingToggled();
}

class PhaseDurationsChanged extends SetupEvent {
  const PhaseDurationsChanged(this.durations);

  final PhaseDurations durations;

  @override
  List<Object?> get props => [durations];
}

class SoundToggled extends SetupEvent {
  const SoundToggled({required this.isEnabled});

  final bool isEnabled;

  @override
  List<Object?> get props => [isEnabled];
}
