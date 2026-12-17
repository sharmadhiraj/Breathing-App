import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/repositories/theme_repository.dart';

class SaveThemeMode {
  const SaveThemeMode(this._repository);

  final ThemeRepository _repository;

  Future<void> call(AppThemeMode mode) => _repository.save(mode);
}
