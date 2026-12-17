import 'package:breathing_app/core/di/service_locator.dart';
import 'package:breathing_app/core/router/app_router.dart';
import 'package:breathing_app/core/theme/app_theme.dart';
import 'package:breathing_app/core/widgets/sky/sky_background.dart';
import 'package:breathing_app/features/theme/domain/entities/app_theme_mode.dart';
import 'package:breathing_app/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BreathingApp extends StatefulWidget {
  const BreathingApp({super.key});

  @override
  State<BreathingApp> createState() => _BreathingAppState();
}

class _BreathingAppState extends State<BreathingApp> {
  late final GoRouter _router = buildRouter();

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ThemeCubit>.value(
      value: getIt<ThemeCubit>(),
      child: BlocBuilder<ThemeCubit, AppThemeMode>(
        builder: (BuildContext context, AppThemeMode mode) =>
            MaterialApp.router(
              title: "Breathing App",
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: _toThemeMode(mode),
              routerConfig: _router,
              builder: (BuildContext context, Widget? child) =>
                  SkyBackground(child: child ?? const SizedBox.shrink()),
            ),
      ),
    );
  }

  ThemeMode _toThemeMode(AppThemeMode mode) {
    return switch (mode) {
      AppThemeMode.system => ThemeMode.system,
      AppThemeMode.light => ThemeMode.light,
      AppThemeMode.dark => ThemeMode.dark,
    };
  }
}
