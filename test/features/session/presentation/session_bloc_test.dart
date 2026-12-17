import 'package:bloc_test/bloc_test.dart';
import 'package:breathing_app/features/session/domain/entities/breathing_phase.dart';
import 'package:breathing_app/features/session/domain/usecases/advance_session.dart';
import 'package:breathing_app/features/session/domain/usecases/play_chime.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_event.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fakes.dart';

void main() {
  late FakeSessionClock clock;
  late FakeChimePlayer chime;

  SessionBloc buildBloc({bool isSoundEnabled = true}) {
    return SessionBloc(
      config: isSoundEnabled ? quickConfig : quietConfig,
      clock: clock,
      advanceSession: const AdvanceSession(),
      playChime: PlayChime(chime),
    );
  }

  setUp(() {
    clock = FakeSessionClock();
    chime = FakeChimePlayer();
  });

  test("starts in the get ready phase", () {
    final SessionBloc bloc = buildBloc();
    expect(bloc.state.step.phase, BreathingPhase.getReady);
    expect(bloc.state.status, SessionStatus.running);
    bloc.close();
  });

  blocTest<SessionBloc, SessionState>(
    "moves to breathe in after the get ready seconds",
    build: buildBloc,
    act: (SessionBloc bloc) async {
      bloc.add(const SessionStarted());
      await Future<void>.delayed(Duration.zero);
      await clock.tick(2);
    },
    verify: (SessionBloc bloc) {
      expect(bloc.state.step.phase, BreathingPhase.breatheIn);
    },
  );

  blocTest<SessionBloc, SessionState>(
    "pause stops the clock and resume continues",
    build: buildBloc,
    act: (SessionBloc bloc) async {
      bloc.add(const SessionStarted());
      await Future<void>.delayed(Duration.zero);
      await clock.tick();
      bloc.add(const SessionPaused());
      await Future<void>.delayed(Duration.zero);
      expect(clock.isListening, isFalse);
      bloc.add(const SessionResumed());
      await Future<void>.delayed(Duration.zero);
      expect(clock.isListening, isTrue);
      await clock.tick();
    },
    verify: (SessionBloc bloc) {
      expect(bloc.state.status, SessionStatus.running);
      expect(bloc.state.step.phase, BreathingPhase.breatheIn);
    },
  );

  blocTest<SessionBloc, SessionState>(
    "plays the chime at the end of each cycle and finishes",
    build: buildBloc,
    act: (SessionBloc bloc) async {
      bloc.add(const SessionStarted());
      await Future<void>.delayed(Duration.zero);
      await clock.tick(quickConfig.totalSeconds);
    },
    verify: (SessionBloc bloc) {
      expect(bloc.state.isFinished, isTrue);
      expect(chime.playCount, quickConfig.rounds);
    },
  );

  blocTest<SessionBloc, SessionState>(
    "stays silent when sound is off",
    build: () => buildBloc(isSoundEnabled: false),
    act: (SessionBloc bloc) async {
      bloc.add(const SessionStarted());
      await Future<void>.delayed(Duration.zero);
      await clock.tick(quickConfig.totalSeconds);
    },
    verify: (SessionBloc bloc) {
      expect(bloc.state.isFinished, isTrue);
      expect(chime.playCount, 0);
    },
  );
}
