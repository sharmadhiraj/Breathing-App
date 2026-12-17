import 'dart:async';

import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/domain/repositories/chime_player.dart';
import 'package:breathing_app/features/session/domain/repositories/session_clock.dart';

const SessionConfig quickConfig = SessionConfig(
  rounds: 2,
  breatheIn: 2,
  holdIn: 2,
  breatheOut: 2,
  holdOut: 2,
  isSoundEnabled: true,
  getReady: 2,
);

const SessionConfig quietConfig = SessionConfig(
  rounds: 2,
  breatheIn: 2,
  holdIn: 2,
  breatheOut: 2,
  holdOut: 2,
  isSoundEnabled: false,
  getReady: 2,
);

class FakeSessionClock implements SessionClock {
  StreamController<void>? _controller;

  bool get isListening => _controller?.hasListener ?? false;

  @override
  Stream<void> ticks() {
    _controller = StreamController<void>();
    return _controller!.stream;
  }

  void emit() => _controller?.add(null);

  Future<void> tick([int times = 1]) async {
    for (int index = 0; index < times; index++) {
      _controller?.add(null);
      await Future<void>.delayed(Duration.zero);
    }
  }
}

class FakeChimePlayer implements ChimePlayer {
  int playCount = 0;

  @override
  Future<void> play() async => playCount++;

  @override
  Future<void> dispose() async {}
}
