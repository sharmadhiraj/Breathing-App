import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test("defaults are 4 seconds, 4 rounds, sound on", () {
    const BreathingSettings settings = BreathingSettings();
    expect(settings.breathDuration, 4);
    expect(settings.rounds, 4);
    expect(settings.isSoundEnabled, isTrue);
    expect(settings.phaseDurations, const PhaseDurations.uniform(4));
  });

  test("opening advanced timing starts from the simple duration", () {
    final BreathingSettings settings = const BreathingSettings(
      breathDuration: 5,
    ).withAdvancedTiming(isOpen: true);
    expect(settings.isAdvancedTimingOpen, isTrue);
    expect(settings.phaseDurations, const PhaseDurations.uniform(5));
  });

  test("advanced values override the simple duration", () {
    final BreathingSettings settings = const BreathingSettings()
        .withAdvancedTiming(isOpen: true)
        .withPhaseDurations(
          const PhaseDurations.uniform(4).copyWith(holdIn: 7),
        );
    expect(settings.phaseDurations.holdIn, 7);
    expect(settings.phaseDurations.breatheIn, 4);
  });

  test("closing advanced timing resets to the simple duration", () {
    final BreathingSettings settings = const BreathingSettings()
        .withAdvancedTiming(isOpen: true)
        .withPhaseDurations(const PhaseDurations.uniform(4).copyWith(holdIn: 7))
        .withAdvancedTiming(isOpen: false);
    expect(settings.isAdvancedTimingOpen, isFalse);
    expect(settings.phaseDurations, const PhaseDurations.uniform(4));
  });

  test(
    "picking a quick duration while advanced is open resets every phase",
    () {
      final BreathingSettings settings = const BreathingSettings()
          .withAdvancedTiming(isOpen: true)
          .withPhaseDurations(
            const PhaseDurations.uniform(4).copyWith(holdIn: 7),
          )
          .withBreathDuration(6);
      expect(settings.phaseDurations, const PhaseDurations.uniform(6));
    },
  );

  test("phase durations stay between 2 and 10 seconds", () {
    final PhaseDurations durations = const PhaseDurations.uniform(
      4,
    ).copyWith(breatheIn: 1, holdOut: 99);
    expect(durations.breatheIn, PhaseDurations.minSeconds);
    expect(durations.holdOut, PhaseDurations.maxSeconds);
  });
}
