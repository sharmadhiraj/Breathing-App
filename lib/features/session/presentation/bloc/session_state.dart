import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/domain/entities/session_step.dart';
import 'package:equatable/equatable.dart';

enum SessionStatus { running, paused, finished }

class SessionState extends Equatable {
  const SessionState({
    required this.config,
    required this.step,
    this.status = SessionStatus.running,
  });

  final SessionConfig config;
  final SessionStep step;
  final SessionStatus status;

  bool get isPaused => status == SessionStatus.paused;

  bool get isFinished => status == SessionStatus.finished;

  int get completedSeconds => step.completedSeconds(config);

  double get progress => completedSeconds / config.totalSeconds;

  SessionState copyWith({SessionStep? step, SessionStatus? status}) {
    return SessionState(
      config: config,
      step: step ?? this.step,
      status: status ?? this.status,
    );
  }

  @override
  List<Object> get props => [config, step, status];
}
