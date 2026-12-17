import 'package:breathing_app/core/storage/key_value_store.dart';
import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  const ThemeRepositoryImpl(this._store);

  static const String storageKey = "theme_mode";

  final KeyValueStore _store;

  @override
  AppThemeMode load() {
    final String? name = _store.readString(storageKey);
    return AppThemeMode.values.firstWhere(
      (AppThemeMode mode) => mode.name == name,
      orElse: () => AppThemeMode.system,
    );
  }

  @override
  Future<void> save(AppThemeMode mode) =>
      _store.writeString(storageKey, mode.name);
}
