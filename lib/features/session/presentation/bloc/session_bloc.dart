import 'dart:async';

import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/domain/entities/session_step.dart';
import 'package:breathing_app/features/session/domain/repositories/session_clock.dart';
import 'package:breathing_app/features/session/domain/usecases/advance_session.dart';
import 'package:breathing_app/features/session/domain/usecases/play_chime.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_event.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SessionBloc extends Bloc<SessionEvent, SessionState> {
  SessionBloc({
    required SessionConfig config,
    required SessionClock clock,
    required AdvanceSession advanceSession,
    required PlayChime playChime,
  }) : _clock = clock,
       _advanceSession = advanceSession,
       _playChime = playChime,
       super(SessionState(config: config, step: SessionStep.start)) {
    on<SessionStarted>((event, emit) => _listenToClock());
    on<SessionResumed>(_onResumed);
    on<SessionPaused>(_onPaused);
    on<SessionTicked>(_onTicked);
  }

  final SessionClock _clock;
  final AdvanceSession _advanceSession;
  final PlayChime _playChime;
  StreamSubscription<void>? _subscription;

  void _stopListening() {
    unawaited(_subscription?.cancel());
    _subscription = null;
  }

  void _listenToClock() {
    _stopListening();
    _subscription = _clock.ticks().listen((_) => add(const SessionTicked()));
  }

  void _onResumed(SessionResumed event, Emitter<SessionState> emit) {
    if (!state.isPaused) return;
    emit(state.copyWith(status: SessionStatus.running));
    _listenToClock();
  }

  void _onPaused(SessionPaused event, Emitter<SessionState> emit) {
    if (state.status != SessionStatus.running) return;
    _stopListening();
    emit(state.copyWith(status: SessionStatus.paused));
  }

  void _onTicked(SessionTicked event, Emitter<SessionState> emit) {
    if (state.status != SessionStatus.running) return;
    final SessionAdvance advance = _advanceSession(state.config, state.step);
    if (advance.completedCycle && state.config.isSoundEnabled) {
      unawaited(_playChime());
    }
    final SessionStep? next = advance.next;
    if (next == null) {
      _stopListening();
      emit(state.copyWith(status: SessionStatus.finished));
      return;
    }
    emit(state.copyWith(step: next));
  }

  @override
  Future<void> close() async {
    await _subscription?.cancel();
    return super.close();
  }
}
