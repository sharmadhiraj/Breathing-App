import 'package:breathing_app/app.dart';
import 'package:breathing_app/core/di/service_locator.dart';
import 'package:breathing_app/features/session/domain/repositories/chime_player.dart';
import 'package:breathing_app/features/session/domain/repositories/session_clock.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers/fakes.dart';
import '../helpers/in_memory_key_value_store.dart';

void main() {
  late FakeSessionClock clock;
  late FakeChimePlayer chime;

  Future<void> prepare(WidgetTester tester) async {
    await tester.runAsync(getIt.reset);
    registerDependencies(InMemoryKeyValueStore());
    clock = FakeSessionClock();
    chime = FakeChimePlayer();
    getIt
      ..unregister<SessionClock>()
      ..unregister<ChimePlayer>()
      ..registerSingleton<SessionClock>(clock)
      ..registerSingleton<ChimePlayer>(chime);
  }

  Future<void> tickSeconds(WidgetTester tester, int seconds) async {
    for (int second = 0; second < seconds; second++) {
      clock.emit();
      await tester.pump(const Duration(milliseconds: 10));
    }
  }

  testWidgets("setup to breathing to finish and back", (tester) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await prepare(tester);
    await tester.pumpWidget(const BreathingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text("2 quick"));
    await tester.pump();
    await tester.tap(find.text("3s"));
    await tester.pump();
    await tester.tap(find.text("Start breathing"));
    await tester.pumpAndSettle();
    expect(find.text("Get ready"), findsOneWidget);

    await tickSeconds(tester, 3);
    expect(find.text("Breathe in"), findsOneWidget);

    await tester.tap(find.text("Pause"));
    await tester.pumpAndSettle();
    expect(find.text("Resume"), findsOneWidget);
    expect(clock.isListening, isFalse);
    await tester.tap(find.text("Resume"));
    await tester.pump(const Duration(milliseconds: 50));
    expect(clock.isListening, isTrue);

    await tickSeconds(tester, 2 * 12 + 3 - 3);
    await tester.pumpAndSettle();
    expect(find.textContaining("You did it"), findsOneWidget);
    expect(chime.playCount, 2);

    await tester.tap(find.text("Back to set up"));
    await tester.pumpAndSettle();
    expect(find.text("Set your pace"), findsOneWidget);
  });

  testWidgets("sound toggle is honoured and the close button leaves", (
    tester,
  ) async {
    tester.view.physicalSize = const Size(375, 812);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await prepare(tester);
    await tester.pumpWidget(const BreathingApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byType(Switch));
    await tester.pump();
    await tester.tap(find.text("Start breathing"));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel("End session"));
    await tester.pumpAndSettle();
    expect(find.text("Set your pace"), findsOneWidget);
    expect(chime.playCount, 0);
  });
}
