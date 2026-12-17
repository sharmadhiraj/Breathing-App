# Changelog

## 1.0.0

Full rewrite on Clean Architecture with Bloc, a real dark theme and a sky background that follows the Figma design.

### Added

- Dark theme with stars and purple clouds, light theme with soft clouds, remembered between launches.
- Saved settings: duration, rounds, sound and advanced timing.
- Sound switch for the chime between cycles.
- Advanced timing per phase from 2 to 10 seconds, reset when the panel is closed.
- Smooth continuous bubble animation that pauses with the session.
- Unit, bloc and widget tests, including layout checks at 320 dp, 375 dp and 1440 dp with large text.
- CI and GitHub Pages deploy workflows, demo gif and screenshots.

### Changed

- Layered into domain, data and presentation with `get_it` injection and `go_router` navigation.
- Layouts are centred, padded and clear the system bars on small and large screens.
- Android on AGP 9.1, Gradle 9.3 and Kotlin 2.4 with R8 shrinking. iOS on Swift Package Manager and the UIScene lifecycle.
- Web folder holds only sources, built output is no longer committed.

### Removed

- Linux, macOS and Windows platform folders that were never used.

## Before 1.0.0

- 2026-02-14: first version with setup, breathing and finish screens, advanced settings panel, dark mode switch,
  sound on cycle complete, background and a web build.
