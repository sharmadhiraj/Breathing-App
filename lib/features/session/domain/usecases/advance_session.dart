import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/domain/entities/session_step.dart';
import 'package:equatable/equatable.dart';

class SessionAdvance extends Equatable {
  const SessionAdvance({this.next, this.completedCycle = false});

  final SessionStep? next;
  final bool completedCycle;

  bool get isFinished => next == null;

  @override
  List<Object?> get props => [next, completedCycle];
}

class AdvanceSession {
  const AdvanceSession();

  SessionAdvance call(SessionConfig config, SessionStep current) {
    if (current.second < config.durationOf(current.phase)) {
      return SessionAdvance(
        next: SessionStep(
          phase: current.phase,
          second: current.second + 1,
          cycle: current.cycle,
        ),
      );
    }
    return switch (current.phase) {
      BreathingPhase.getReady => _enter(BreathingPhase.breatheIn, current),
      BreathingPhase.breatheIn => _enter(BreathingPhase.holdIn, current),
      BreathingPhase.holdIn => _enter(BreathingPhase.breatheOut, current),
      BreathingPhase.breatheOut => _enter(BreathingPhase.holdOut, current),
      BreathingPhase.holdOut => _finishCycle(config, current),
    };
  }

  SessionAdvance _enter(BreathingPhase phase, SessionStep current) {
    return SessionAdvance(
      next: SessionStep(phase: phase, second: 1, cycle: current.cycle),
    );
  }

  SessionAdvance _finishCycle(SessionConfig config, SessionStep current) {
    if (current.cycle >= config.rounds) {
      return const SessionAdvance(completedCycle: true);
    }
    return SessionAdvance(
      next: SessionStep(
        phase: BreathingPhase.breatheIn,
        second: 1,
        cycle: current.cycle + 1,
      ),
      completedCycle: true,
    );
  }
}
