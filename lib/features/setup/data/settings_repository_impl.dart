import 'package:breathing_app/core/storage/key_value_store.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:breathing_app/features/setup/domain/repositories/settings_repository.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  const SettingsRepositoryImpl(this._store);

  static const String _durationKey = "settings_breath_duration";
  static const String _roundsKey = "settings_rounds";
  static const String _soundKey = "settings_sound";
  static const String _advancedKey = "settings_advanced_timing";

  final KeyValueStore _store;

  @override
  BreathingSettings load() {
    final int duration = _readOption(
      _durationKey,
      BreathingSettings.breathDurationOptions,
      BreathingSettings.defaultBreathDuration,
    );
    return BreathingSettings(
      breathDuration: duration,
      rounds: _readOption(
        _roundsKey,
        BreathingSettings.roundsOptions,
        BreathingSettings.defaultRounds,
      ),
      advancedTiming: _readAdvancedTiming(),
      isSoundEnabled: _store.readBool(_soundKey) ?? true,
    );
  }

  @override
  Future<void> save(BreathingSettings settings) async {
    await Future.wait([
      _store.writeInt(_durationKey, settings.breathDuration),
      _store.writeInt(_roundsKey, settings.rounds),
      _store.writeBool(_soundKey, settings.isSoundEnabled),
      _saveAdvancedTiming(settings.advancedTiming),
    ]);
  }

  int _readOption(String key, List<int> options, int fallback) {
    final int? stored = _store.readInt(key);
    return stored != null && options.contains(stored) ? stored : fallback;
  }

  PhaseDurations? _readAdvancedTiming() {
    final List<int>? values = _store
        .readString(_advancedKey)
        ?.split(",")
        .map(int.tryParse)
        .whereType<int>()
        .toList();
    if (values == null || values.length != 4) return null;
    return const PhaseDurations.uniform(PhaseDurations.minSeconds).copyWith(
      breatheIn: values[0],
      holdIn: values[1],
      breatheOut: values[2],
      holdOut: values[3],
    );
  }

  Future<void> _saveAdvancedTiming(PhaseDurations? durations) {
    if (durations == null) return _store.remove(_advancedKey);
    return _store.writeString(_advancedKey, durations.props.join(","));
  }
}
