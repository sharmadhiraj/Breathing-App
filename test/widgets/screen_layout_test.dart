import 'package:breathing_app/core/theme/app_theme.dart';
import 'package:breathing_app/features/finish/presentation/finish_screen.dart';
import 'package:breathing_app/features/session/domain/usecases/advance_session.dart';
import 'package:breathing_app/features/session/domain/usecases/play_chime.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_bloc.dart';
import 'package:breathing_app/features/session/presentation/bloc/session_event.dart';
import 'package:breathing_app/features/session/presentation/screens/session_screen.dart';
import 'package:breathing_app/features/setup/data/settings_repository_impl.dart';
import 'package:breathing_app/features/setup/domain/usecases/load_settings.dart';
import 'package:breathing_app/features/setup/domain/usecases/save_settings.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_bloc.dart';
import 'package:breathing_app/features/setup/presentation/bloc/setup_event.dart';
import 'package:breathing_app/features/setup/presentation/screens/setup_screen.dart';
import 'package:breathing_app/features/theme/data/theme_repository_impl.dart';
import 'package:breathing_app/features/theme/domain/usecases/load_theme_mode.dart';
import 'package:breathing_app/features/theme/domain/usecases/save_theme_mode.dart';
import 'package:breathing_app/features/theme/presentation/cubit/theme_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';
import '../helpers/in_memory_key_value_store.dart';

typedef ScreenBuilder = Widget Function(BuildContext context);

Future<void> pumpScreen(
  WidgetTester tester,
  ScreenBuilder builder, {
  required Brightness brightness,
  required Size size,
  double textScale = 1,
  EdgeInsets padding = EdgeInsets.zero,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final InMemoryKeyValueStore store = InMemoryKeyValueStore();
  final ThemeCubit themeCubit = ThemeCubit(
    loadThemeMode: LoadThemeMode(ThemeRepositoryImpl(store)),
    saveThemeMode: SaveThemeMode(ThemeRepositoryImpl(store)),
  );
  addTearDown(themeCubit.close);
  await tester.pumpWidget(
    BlocProvider<ThemeCubit>.value(
      value: themeCubit,
      child: MediaQuery(
        data: MediaQueryData(
          size: size,
          textScaler: TextScaler.linear(textScale),
          padding: padding,
        ),
        child: MaterialApp(
          theme: brightness == Brightness.dark ? AppTheme.dark : AppTheme.light,
          home: Builder(builder: builder),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 100));
}

SetupBloc buildSetupBloc() {
  final SettingsRepositoryImpl repository = SettingsRepositoryImpl(
    InMemoryKeyValueStore(),
  );
  return SetupBloc(
    loadSettings: LoadSettings(repository),
    saveSettings: SaveSettings(repository),
  );
}

SessionBloc buildSessionBloc() {
  return SessionBloc(
    config: quickConfig,
    clock: FakeSessionClock(),
    advanceSession: const AdvanceSession(),
    playChime: PlayChime(FakeChimePlayer()),
  )..add(const SessionStarted());
}

void main() {
  const List<Size> sizes = [Size(320, 640), Size(375, 812), Size(1440, 900)];
  const List<Brightness> brightnesses = [Brightness.light, Brightness.dark];

  for (final Size size in sizes) {
    for (final Brightness brightness in brightnesses) {
      final String label =
          "${size.width.toInt()}x${size.height.toInt()} "
          "${brightness.name}";

      testWidgets("setup screen fits at $label with large text", (
        tester,
      ) async {
        final SetupBloc bloc = buildSetupBloc()
          ..add(const AdvancedTimingToggled());
        addTearDown(bloc.close);
        await pumpScreen(
          tester,
          (_) => BlocProvider<SetupBloc>.value(
            value: bloc,
            child: SetupScreen(onStart: (_) {}),
          ),
          brightness: brightness,
          size: size,
          textScale: 1.5,
          padding: const EdgeInsets.only(top: 48, bottom: 34),
        );
        expect(tester.takeException(), isNull);
        expect(find.text("Start breathing"), findsOneWidget);
      });

      testWidgets("session screen fits at $label with large text", (
        tester,
      ) async {
        final SessionBloc bloc = buildSessionBloc();
        addTearDown(bloc.close);
        await pumpScreen(
          tester,
          (_) => BlocProvider<SessionBloc>.value(
            value: bloc,
            child: SessionScreen(onClose: () {}, onFinished: () {}),
          ),
          brightness: brightness,
          size: size,
          textScale: 1.5,
        );
        expect(tester.takeException(), isNull);
        expect(find.text("Get ready"), findsOneWidget);
      });

      testWidgets("finish screen fits at $label with large text", (
        tester,
      ) async {
        await pumpScreen(
          tester,
          (_) => FinishScreen(onStartAgain: () {}, onBackToSetup: () {}),
          brightness: brightness,
          size: size,
          textScale: 1.5,
        );
        expect(tester.takeException(), isNull);
        expect(find.textContaining("You did it"), findsOneWidget);
      });
    }
  }

  testWidgets("screens survive a zero height window", (tester) async {
    await pumpScreen(
      tester,
      (_) => FinishScreen(onStartAgain: () {}, onBackToSetup: () {}),
      brightness: Brightness.light,
      size: const Size(375, 0),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets("finish screen offers back to home on wide layouts", (
    tester,
  ) async {
    await pumpScreen(
      tester,
      (_) => FinishScreen(onStartAgain: () {}, onBackToSetup: () {}),
      brightness: Brightness.light,
      size: const Size(1440, 900),
    );
    expect(find.text("Back to home"), findsOneWidget);
  });
}
