import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:equatable/equatable.dart';

class SessionStep extends Equatable {
  const SessionStep({
    required this.phase,
    required this.second,
    required this.cycle,
  });

  static const SessionStep start = SessionStep(
    phase: BreathingPhase.getReady,
    second: 1,
    cycle: 1,
  );

  final BreathingPhase phase;
  final int second;
  final int cycle;

  int? displayNumber(SessionConfig config) {
    if (phase.isHold) return null;
    return phase.isCountdown ? config.durationOf(phase) - second + 1 : second;
  }

  int completedSeconds(SessionConfig config) {
    if (phase == BreathingPhase.getReady) return second - 1;
    final int previousCycles = (cycle - 1) * config.cycleSeconds;
    int secondsInCycle = 0;
    for (final BreathingPhase cyclePhase in SessionConfig.cyclePhases) {
      if (cyclePhase == phase) break;
      secondsInCycle += config.durationOf(cyclePhase);
    }
    return config.getReady + previousCycles + secondsInCycle + second - 1;
  }

  @override
  List<Object> get props => [phase, second, cycle];
}
