import 'package:breathing_app/core/di/service_locator.dart';
import 'package:breathing_app/core/router/session_config_mapper.dart';
import 'package:breathing_app/features/finish/presentation/finish_screen.dart';
import 'package:breathing_app/features/session/domain/entities/session_config.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_event.dart';
import 'package:breathing_app/features/session/presentation/screens/session_screen.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/setup/presentation/screens/setup_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  const AppRoutes._();

  static const String setup = "/";
  static const String session = "/session";
  static const String finish = "/finish";
}

GoRouter buildRouter() {
  return GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.setup,
        builder: (BuildContext context, GoRouterState state) =>
            BlocProvider<SetupBloc>(
              create: (_) => getIt<SetupBloc>(),
              child: SetupScreen(
                onStart: (settings) => context.go(
                  AppRoutes.session,
                  extra: settings.toSessionConfig(),
                ),
              ),
            ),
      ),
      GoRoute(
        path: AppRoutes.session,
        redirect: _redirectWithoutConfig,
        pageBuilder: (BuildContext context, GoRouterState state) => _fadePage(
          state,
          BlocProvider<SessionBloc>(
            create: (_) =>
                getIt<SessionBloc>(param1: state.extra! as SessionConfig)
                  ..add(const SessionStarted()),
            child: SessionScreen(
              onClose: () => context.go(AppRoutes.setup),
              onFinished: () =>
                  context.go(AppRoutes.finish, extra: state.extra),
            ),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.finish,
        redirect: _redirectWithoutConfig,
        pageBuilder: (BuildContext context, GoRouterState state) => _fadePage(
          state,
          FinishScreen(
            onStartAgain: () =>
                context.go(AppRoutes.session, extra: state.extra),
            onBackToSetup: () => context.go(AppRoutes.setup),
          ),
        ),
      ),
    ],
  );
}

String? _redirectWithoutConfig(BuildContext context, GoRouterState state) {
  return state.extra is SessionConfig ? null : AppRoutes.setup;
}

CustomTransitionPage<void> _fadePage(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) =>
        FadeTransition(opacity: animation, child: child),
  );
}
