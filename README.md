# Breathing App

Guided box breathing for Android, iOS and the web. Pick the pace, the number of rounds and sound, then follow the
bubble: breathe in, hold, breathe out, hold.

**Live demo: https://sharmadhiraj.github.io/Breathing-App/**

![Breathing App demo](docs/screenshots/demo.gif)

| Setup | Breathing | Dark mode |
|---|---|---|
| ![Setup](docs/screenshots/setup-light.png) | ![Breathing](docs/screenshots/breathing-light.png) | ![Dark](docs/screenshots/breathing-dark.png) |

## Features

- Breath duration of 3, 4, 5 or 6 seconds per phase, and 2, 4, 6 or 8 rounds.
- Advanced timing: set each of the four phases from 2 to 10 seconds. Closing the panel returns to the simple duration.
- A bubble that grows on the in breath, shrinks on the out breath and holds its size on the holds, with a countdown.
- Pause and resume freezes the bubble, the count and the progress bar together.
- A soft chime after each cycle, with a sound switch.
- Light and dark theme with a sky background, remembered between launches.
- Settings are saved. Layouts are centred and hold from 320 dp phones to wide desktop windows.

## Run

```sh
flutter pub get
flutter run
```

```sh
flutter analyze
flutter test
flutter build web --release --base-href "/Breathing-App/"
```

## Architecture

Clean Architecture with Bloc. Each feature has `domain` (entities, repository interfaces, use cases), `data`
(repository implementations) and `presentation` (blocs, screens, widgets). Dependencies are wired with `get_it`,
navigation uses `go_router`.

| Package | Used for |
|---|---|
| flutter_bloc, equatable | state management |
| get_it | dependency injection |
| go_router | navigation |
| shared_preferences | saved settings and theme |
| audioplayers | the chime |
| lottie | the finish animation |
| url_launcher | the source link on the web page |
| bloc_test, mocktail | tests |

```
lib/
  core/       theme, router, di, storage, shared widgets
  features/
    setup/    settings, advanced timing, persistence
    session/  the breathing session, clock, chime
    finish/   completion screen
    theme/    light and dark mode
```

## Credits

- Chime: Pixabay (Pixabay Content License).
- Finish animation: LottieFiles (free license).
- Fonts: Quicksand and Lato (SIL Open Font License).

## License

MIT, see [LICENSE](LICENSE). Changes are listed in [CHANGELOG.md](CHANGELOG.md).

---

Built by Dhiraj Sharma, a mobile developer who has worked with Flutter since its early days and is now exploring AI for development. Let's connect on
[LinkedIn](https://www.linkedin.com/in/dhiraj-sharma-84b7ba138/).
