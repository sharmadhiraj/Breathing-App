# Breathing App

Flutter box breathing app for Android, iOS and web. Clean Architecture with Bloc. Live demo on GitHub Pages.

## Commands

- `flutter analyze` and `flutter test` (must both be clean).
- `dart format lib test` before committing.
- `flutter build web --release --base-href "/Breathing-App/"`.

## Layout

- `lib/core`: theme (`AppColors` extension, text styles), router, `di/service_locator.dart`, storage, shared widgets.
- `lib/features/<area>/{domain,data,presentation}`: setup, session, finish, theme.
- `test/`: mirrors `lib/`, fakes in `test/helpers`, widget tests in `test/widgets`.

## Rules

- Double quotes for strings (imports keep single quotes). Import `package:material_ui/material_ui.dart`.
- Session timing goes through `SessionClock` and `ChimePlayer` so tests use fakes.
- Layouts must not overflow at 320 dp wide with text scale 1.5 and must clear the system bars.
- `web/` holds sources only. Pages is deployed by `.github/workflows/deploy-web.yml`.
- No em dashes, no AI attribution in commits.
