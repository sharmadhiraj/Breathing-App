import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/domain/entities/session_step.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fakes.dart';

void main() {
  test("get ready counts down", () {
    expect(SessionStep.start.displayNumber(quickConfig), 2);
    const SessionStep second = SessionStep(
      phase: BreathingPhase.getReady,
      second: 2,
      cycle: 1,
    );
    expect(second.displayNumber(quickConfig), 1);
  });

  test("breathe in counts up and breathe out counts down", () {
    const SessionStep breatheIn = SessionStep(
      phase: BreathingPhase.breatheIn,
      second: 2,
      cycle: 1,
    );
    const SessionStep breatheOut = SessionStep(
      phase: BreathingPhase.breatheOut,
      second: 1,
      cycle: 1,
    );
    expect(breatheIn.displayNumber(quickConfig), 2);
    expect(breatheOut.displayNumber(quickConfig), 2);
  });

  test("holds show nothing in the bubble", () {
    const SessionStep hold = SessionStep(
      phase: BreathingPhase.holdIn,
      second: 1,
      cycle: 1,
    );
    expect(hold.displayNumber(quickConfig), isNull);
  });

  test("completedSeconds grows with phases and cycles", () {
    const SessionStep secondCycle = SessionStep(
      phase: BreathingPhase.breatheIn,
      second: 1,
      cycle: 2,
    );
    expect(SessionStep.start.completedSeconds(quickConfig), 0);
    expect(
      secondCycle.completedSeconds(quickConfig),
      quickConfig.getReady + quickConfig.cycleSeconds,
    );
  });
}
