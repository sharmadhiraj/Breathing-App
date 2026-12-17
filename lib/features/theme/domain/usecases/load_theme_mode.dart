import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/repositories/theme_repository.dart';

class LoadThemeMode {
  const LoadThemeMode(this._repository);

  final ThemeRepository _repository;

  AppThemeMode call() => _repository.load();
}
