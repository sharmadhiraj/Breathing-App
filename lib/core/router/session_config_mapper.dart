import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';

extension SessionConfigFromSettings on BreathingSettings {
  SessionConfig toSessionConfig() {
    return SessionConfig(
      rounds: rounds,
      breatheIn: phaseDurations.breatheIn,
      holdIn: phaseDurations.holdIn,
      breatheOut: phaseDurations.breatheOut,
      holdOut: phaseDurations.holdOut,
      isSoundEnabled: isSoundEnabled,
    );
  }
}
