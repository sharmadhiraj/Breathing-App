import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/domain/entities/session_step.dart';
import 'package:breathing_app/features/session/domain/usecases/advance_session.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fakes.dart';

void main() {
  const AdvanceSession advance = AdvanceSession();

  test("stays in the phase until its duration has elapsed", () {
    final SessionAdvance result = advance(
      quickConfig,
      const SessionStep(phase: BreathingPhase.breatheIn, second: 1, cycle: 1),
    );
    expect(result.next?.phase, BreathingPhase.breatheIn);
    expect(result.next?.second, 2);
    expect(result.completedCycle, isFalse);
  });

  test("walks through ready, in, hold, out, hold in order", () {
    SessionStep step = SessionStep.start;
    final List<BreathingPhase> visited = [step.phase];
    while (true) {
      final SessionAdvance result = advance(quickConfig, step);
      if (result.next == null) break;
      step = result.next!;
      if (visited.last != step.phase) visited.add(step.phase);
    }
    expect(visited.take(5), [
      BreathingPhase.getReady,
      BreathingPhase.breatheIn,
      BreathingPhase.holdIn,
      BreathingPhase.breatheOut,
      BreathingPhase.holdOut,
    ]);
  });

  test("starts the next cycle after hold out and reports the chime", () {
    final SessionAdvance result = advance(
      quickConfig,
      const SessionStep(phase: BreathingPhase.holdOut, second: 2, cycle: 1),
    );
    expect(result.completedCycle, isTrue);
    expect(result.next?.phase, BreathingPhase.breatheIn);
    expect(result.next?.cycle, 2);
  });

  test("finishes after the last round", () {
    final SessionAdvance result = advance(
      quickConfig,
      const SessionStep(phase: BreathingPhase.holdOut, second: 2, cycle: 2),
    );
    expect(result.isFinished, isTrue);
    expect(result.completedCycle, isTrue);
  });

  test("runs exactly totalSeconds ticks", () {
    SessionStep step = SessionStep.start;
    int ticks = 0;
    while (true) {
      final SessionAdvance result = advance(quickConfig, step);
      ticks++;
      if (result.next == null) break;
      step = result.next!;
    }
    expect(ticks, quickConfig.totalSeconds);
  });
}
