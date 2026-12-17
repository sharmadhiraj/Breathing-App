import 'package:breathing_app/core/storage/key_value_store.dart';
import 'package:breathing_app/core/storage/shared_preferences_key_value_store.dart';
import 'package:breathing_app/features/session/data/audio_chime_player.dart';
import 'package:breathing_app/features/session/data/periodic_session_clock.dart';
import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/domain/repositories/chime_player.dart';
import 'package:breathing_app/features/session/domain/repositories/session_clock.dart';
import 'package:breathing_app/features/session/domain/usecases/advance_session.dart';
import 'package:breathing_app/features/session/domain/usecases/play_chime.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/setup/data/settings_repository_impl.dart';
import 'package:breathing_app/features/setup/domain/repositories/settings_repository.dart';
import 'package:breathing_app/features/setup/domain/usecases/load_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/save_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/theme/data/theme_repository_impl.dart';
import 'package:breathing_app/features/theme/domain/repositories/theme_repository.dart';
import 'package:breathing_app/features/theme/domain/usecases/load_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/save_theme_mode.dart';
import 'package:breathing_app/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  final SharedPreferences preferences = await SharedPreferences.getInstance();
  registerDependencies(SharedPreferencesKeyValueStore(preferences));
}

void registerDependencies(KeyValueStore store) {
  getIt
    ..registerSingleton<KeyValueStore>(store)
    ..registerLazySingleton<ThemeRepository>(() => ThemeRepositoryImpl(getIt()))
    ..registerFactory<LoadThemeMode>(() => LoadThemeMode(getIt()))
    ..registerFactory<SaveThemeMode>(() => SaveThemeMode(getIt()))
    ..registerLazySingleton<ThemeCubit>(
      () => ThemeCubit(loadThemeMode: getIt(), saveThemeMode: getIt()),
      dispose: (ThemeCubit cubit) => cubit.close(),
    )
    ..registerLazySingleton<SettingsRepository>(
      () => SettingsRepositoryImpl(getIt()),
    )
    ..registerFactory<LoadSettings>(() => LoadSettings(getIt()))
    ..registerFactory<SaveSettings>(() => SaveSettings(getIt()))
    ..registerFactory<SetupBloc>(
      () => SetupBloc(loadSettings: getIt(), saveSettings: getIt()),
    )
    ..registerLazySingleton<SessionClock>(PeriodicSessionClock.new)
    ..registerLazySingleton<ChimePlayer>(
      AudioChimePlayer.new,
      dispose: (ChimePlayer player) => player.dispose(),
    )
    ..registerFactory<AdvanceSession>(AdvanceSession.new)
    ..registerFactory<PlayChime>(() => PlayChime(getIt()))
    ..registerFactoryParam<SessionBloc, SessionConfig, void>(
      (SessionConfig config, _) => SessionBloc(
        config: config,
        clock: getIt(),
        advanceSession: getIt(),
        playChime: getIt(),
      ),
    );
}
