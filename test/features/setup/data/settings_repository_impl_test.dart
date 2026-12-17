import 'package:breathing_app/features/setup/data/settings_repository_impl.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/entities/phase_durations.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/in_memory_key_value_store.dart';

void main() {
  late InMemoryKeyValueStore store;
  late SettingsRepositoryImpl repository;

  setUp(() {
    store = InMemoryKeyValueStore();
    repository = SettingsRepositoryImpl(store);
  });

  test("loads defaults from an empty store", () {
    expect(repository.load(), const BreathingSettings());
  });

  test("round trips every setting", () async {
    final BreathingSettings settings =
        const BreathingSettings(
              breathDuration: 6,
              rounds: 8,
              isSoundEnabled: false,
            )
            .withAdvancedTiming(isOpen: true)
            .withPhaseDurations(
              const PhaseDurations(
                breatheIn: 3,
                holdIn: 5,
                breatheOut: 7,
                holdOut: 9,
              ),
            );
    await repository.save(settings);
    expect(repository.load(), settings);
  });

  test("forgets advanced timing once it is closed", () async {
    await repository.save(
      const BreathingSettings().withAdvancedTiming(isOpen: true),
    );
    await repository.save(const BreathingSettings());
    expect(repository.load().isAdvancedTimingOpen, isFalse);
  });

  test("ignores stored values that are not an option", () async {
    await store.writeInt("settings_breath_duration", 99);
    await store.writeInt("settings_rounds", 3);
    expect(repository.load(), const BreathingSettings());
  });
}
