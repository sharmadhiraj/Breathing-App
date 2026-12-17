import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:equatable/equatable.dart';

class SessionConfig extends Equatable {
  const SessionConfig({
    required this.rounds,
    required this.breatheIn,
    required this.holdIn,
    required this.breatheOut,
    required this.holdOut,
    required this.isSoundEnabled,
    this.getReady = 3,
  });

  static const List<BreathingPhase> cyclePhases = [
    BreathingPhase.breatheIn,
    BreathingPhase.holdIn,
    BreathingPhase.breatheOut,
    BreathingPhase.holdOut,
  ];

  final int rounds;
  final int getReady;
  final int breatheIn;
  final int holdIn;
  final int breatheOut;
  final int holdOut;
  final bool isSoundEnabled;

  int durationOf(BreathingPhase phase) {
    return switch (phase) {
      BreathingPhase.getReady => getReady,
      BreathingPhase.breatheIn => breatheIn,
      BreathingPhase.holdIn => holdIn,
      BreathingPhase.breatheOut => breatheOut,
      BreathingPhase.holdOut => holdOut,
    };
  }

  int get cycleSeconds => breatheIn + holdIn + breatheOut + holdOut;

  int get totalSeconds => getReady + rounds * cycleSeconds;

  @override
  List<Object> get props => [
    rounds,
    getReady,
    breatheIn,
    holdIn,
    breatheOut,
    holdOut,
    isSoundEnabled,
  ];
}
