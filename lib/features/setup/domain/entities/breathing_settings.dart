import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:equatable/equatable.dart';

class BreathingSettings extends Equatable {
  const BreathingSettings({
    this.breathDuration = defaultBreathDuration,
    this.rounds = defaultRounds,
    this.advancedTiming,
    this.isSoundEnabled = true,
  });

  static const int defaultBreathDuration = 4;
  static const int defaultRounds = 4;
  static const List<int> breathDurationOptions = [3, 4, 5, 6];
  static const List<int> roundsOptions = [2, 4, 6, 8];

  final int breathDuration;
  final int rounds;
  final PhaseDurations? advancedTiming;
  final bool isSoundEnabled;

  bool get isAdvancedTimingOpen => advancedTiming != null;

  PhaseDurations get phaseDurations =>
      advancedTiming ?? PhaseDurations.uniform(breathDuration);

  BreathingSettings withBreathDuration(int seconds) {
    return BreathingSettings(
      breathDuration: seconds,
      rounds: rounds,
      advancedTiming: isAdvancedTimingOpen
          ? PhaseDurations.uniform(seconds)
          : null,
      isSoundEnabled: isSoundEnabled,
    );
  }

  BreathingSettings withRounds(int value) => _copy(rounds: value);

  BreathingSettings withSound({required bool isEnabled}) =>
      _copy(isSoundEnabled: isEnabled);

  BreathingSettings withAdvancedTiming({required bool isOpen}) {
    return BreathingSettings(
      breathDuration: breathDuration,
      rounds: rounds,
      advancedTiming: isOpen ? PhaseDurations.uniform(breathDuration) : null,
      isSoundEnabled: isSoundEnabled,
    );
  }

  BreathingSettings withPhaseDurations(PhaseDurations durations) =>
      _copy(advancedTiming: durations);

  BreathingSettings _copy({
    int? rounds,
    PhaseDurations? advancedTiming,
    bool? isSoundEnabled,
  }) {
    return BreathingSettings(
      breathDuration: breathDuration,
      rounds: rounds ?? this.rounds,
      advancedTiming: advancedTiming ?? this.advancedTiming,
      isSoundEnabled: isSoundEnabled ?? this.isSoundEnabled,
    );
  }

  @override
  List<Object?> get props => [
    breathDuration,
    rounds,
    advancedTiming,
    isSoundEnabled,
  ];
}
