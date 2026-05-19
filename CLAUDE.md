# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands

```bash
# Analyze (lint)
flutter analyze

# Run (device auto-selected; use -d chrome for web)
flutter pub get
flutter run

# Regenerate code — only needed after editing a model or notifier annotated with @freezed or @riverpod
dart run build_runner build
```

Generated files (`*.freezed.dart`, `*.g.dart`) are committed. Do not delete them; regenerate in-place with `build_runner build`.

There are no automated tests beyond `flutter analyze`.

## Architecture

### Initialization order (`main.dart`)

Hive and SharedPreferences are opened before `runApp`. The already-opened instances are injected into the Riverpod graph via `overrideWithValue` on three providers: `hiveBoxProvider`, `sharedPrefsProvider`, and `audioServiceProvider`. Any new globally-initialized dependency should follow this same pattern.

### Storage

`ExerciseSet` objects are stored as JSON strings in a single `Box<String>` keyed by UUID. There are **no Hive type adapters** — models are pure freezed and the repository layer handles `jsonEncode`/`jsonDecode`. The abstract `ExerciseSetRepository` interface in `lib/data/repositories/` is the intended seam for adding a cloud backend later.

`watchAll()` is an `async*` generator that yields the current list immediately on subscription, then yields from a broadcast `StreamController` that fires on every Hive write. The home screen's `StreamProvider` depends on this behaviour — do not change `watchAll()` to a plain broadcast stream or the initial render will hang on a spinner.

### State management

Riverpod with `@riverpod` code generation. For a class `FooNotifier`, the generated provider is named `fooProvider` (the "Notifier" suffix is stripped). Family providers are invoked as `fooProvider(arg)`.

Providers that require pre-initialized dependencies (`hiveBoxProvider`, `sharedPrefsProvider`, `audioServiceProvider`) throw `UnimplementedError` by default and must be overridden in `ProviderScope` before use.

### Workout state machine (`lib/features/workout/`)

`WorkoutState` is a `sealed` freezed union with six variants: `idle → countdown → running ↔ paused → completed | stopped`.

`WorkoutNotifier` (generated as `workoutProvider(String setId)`) drives a `Timer.periodic(1s)` tick. The tick is a no-op when state is `paused` — the timer is never cancelled mid-workout, only on stop/complete/dispose. Wakelock is enabled on `start()` and disabled on `stop()`, `completed`, and `dispose()`.

Part boundaries (mid-beeps) are calculated as integer-divided seconds: for `durationSeconds = d` and `parts = n`, boundaries are `[d/n, 2d/n, ..., (n-1)*d/n]`. The final second (`d`) triggers the end-of-exercise beep, not a mid-beep.

### Theme

`ThemeNotifier` reads from `SharedPreferences` asynchronously inside `build()`. It returns `ThemeMode.system` synchronously as the initial state and updates via `state =` once the prefs load. `sharedPrefsProvider` is overridden in `ProviderScope` with the pre-opened instance.

### Routing

`go_router` with four routes: `/`, `/sets/:id/edit`, `/sets/:id/workout`, `/settings`. Navigating to `/sets/new/edit` creates a new set in-memory; the set is only written to Hive when the user presses **Save**. Routes other than `new` redirect to `/` if the set ID is not found in the repository.

### Audio

Three `AudioPlayer` instances are held in `AudioService` (one per sound) to avoid overlap. `AssetSource('audio/<file>.mp3')` is used for playback on all platforms — no `AudioCache.loadAll` pre-caching (unsupported on web).

### Platform notes

- Android: `WAKE_LOCK` permission and TTS intent query are in `AndroidManifest.xml`; `minSdk = 21`
- iOS: `UIBackgroundModes: [audio]` is set in `Info.plist` so beeps play with the ringer silenced
- Web: Screen Wake Lock API requires HTTPS in production. TTS first utterance requires a prior user gesture (the Start button satisfies this)
