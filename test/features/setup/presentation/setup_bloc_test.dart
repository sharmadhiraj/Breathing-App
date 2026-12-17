import 'package:bloc_test/bloc_test.dart';
import 'package:breathing_app/features/setup/data/settings_repository_impl.dart';
import 'package:breathing_app/features/setup/domain/entities/breathing_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/load_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/save_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_event.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_state.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/in_memory_key_value_store.dart';

void main() {
  late SettingsRepositoryImpl repository;

  SetupBloc buildBloc() => SetupBloc(
    loadSettings: LoadSettings(repository),
    saveSettings: SaveSettings(repository),
  );

  setUp(() => repository = SettingsRepositoryImpl(InMemoryKeyValueStore()));

  blocTest<SetupBloc, SetupState>(
    "selecting a duration updates and saves the settings",
    build: buildBloc,
    act: (SetupBloc bloc) => bloc.add(const BreathDurationSelected(6)),
    expect: () => [const SetupState(BreathingSettings(breathDuration: 6))],
    verify: (_) => expect(repository.load().breathDuration, 6),
  );

  blocTest<SetupBloc, SetupState>(
    "turning sound off is saved",
    build: buildBloc,
    act: (SetupBloc bloc) => bloc.add(const SoundToggled(isEnabled: false)),
    verify: (SetupBloc bloc) {
      expect(bloc.state.settings.isSoundEnabled, isFalse);
      expect(repository.load().isSoundEnabled, isFalse);
    },
  );

  blocTest<SetupBloc, SetupState>(
    "toggling advanced timing twice resets to the simple duration",
    build: buildBloc,
    act: (SetupBloc bloc) => bloc
      ..add(const AdvancedTimingToggled())
      ..add(const AdvancedTimingToggled()),
    verify: (SetupBloc bloc) {
      expect(bloc.state.settings.isAdvancedTimingOpen, isFalse);
    },
  );

  test("starts from the saved settings", () async {
    await repository.save(const BreathingSettings(rounds: 8));
    final SetupBloc bloc = buildBloc();
    expect(bloc.state.settings.rounds, 8);
    await bloc.close();
  });
}
