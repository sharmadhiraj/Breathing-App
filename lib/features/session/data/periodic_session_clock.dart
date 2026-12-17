import 'package:breathing_app/features/session/domain/repositories/session_clock.dart';

class PeriodicSessionClock implements SessionClock {
  const PeriodicSessionClock();

  @override
  Stream<void> ticks() => Stream<void>.periodic(const Duration(seconds: 1));
}
