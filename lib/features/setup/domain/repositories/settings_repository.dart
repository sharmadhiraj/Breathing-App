import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';

abstract class SettingsRepository {
  BreathingSettings load();

  Future<void> save(BreathingSettings settings);
}
