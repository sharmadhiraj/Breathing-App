import 'package:breathing_app/features/theme/data/theme_repository_impl.dart';
import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/load_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/save_theme_mode.dart';
import 'package:breathing_app/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/in_memory_key_value_store.dart';

void main() {
  late ThemeRepositoryImpl repository;

  ThemeCubit buildCubit() => ThemeCubit(
    loadThemeMode: LoadThemeMode(repository),
    saveThemeMode: SaveThemeMode(repository),
  );

  setUp(() => repository = ThemeRepositoryImpl(InMemoryKeyValueStore()));

  test("follows the system until the user picks a mode", () {
    expect(buildCubit().state, AppThemeMode.system);
  });

  test("toggle flips the mode and persists it", () async {
    final ThemeCubit cubit = buildCubit();
    await cubit.toggle(isCurrentlyDark: false);
    expect(cubit.state, AppThemeMode.dark);
    expect(repository.load(), AppThemeMode.dark);
    await cubit.toggle(isCurrentlyDark: true);
    expect(repository.load(), AppThemeMode.light);
    await cubit.close();
  });

  test("a new cubit restores the saved mode", () async {
    await repository.save(AppThemeMode.dark);
    expect(buildCubit().state, AppThemeMode.dark);
  });
}
