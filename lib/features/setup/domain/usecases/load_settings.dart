import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/repositories/settings_repository.dart';

class LoadSettings {
  const LoadSettings(this._repository);

  final SettingsRepository _repository;

  BreathingSettings call() => _repository.load();
}
