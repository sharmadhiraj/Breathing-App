import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';

abstract class ThemeRepository {
  AppThemeMode load();

  Future<void> save(AppThemeMode mode);
}
