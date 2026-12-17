import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/load_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/save_theme_mode.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeCubit extends Cubit<AppThemeMode> {
  ThemeCubit({
    required LoadThemeMode loadThemeMode,
    required SaveThemeMode saveThemeMode,
  }) : _saveThemeMode = saveThemeMode,
       super(loadThemeMode());

  final SaveThemeMode _saveThemeMode;

  Future<void> toggle({required bool isCurrentlyDark}) {
    final AppThemeMode next = isCurrentlyDark
        ? AppThemeMode.light
        : AppThemeMode.dark;
    emit(next);
    return _saveThemeMode(next);
  }
}
