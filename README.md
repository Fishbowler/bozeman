# Bozeman

A workout interval timer with text-to-speech exercise announcements.

Create sets of timed exercises, hit Start, and Bozeman talks you through them — announcing each exercise by name, beeping at part boundaries (e.g. the halfway point of a side plank), and sounding a completion tone at the end.

## Features

- **Sets & exercises** — organise exercises into named sets; drag to reorder
- **Parts** — divide an exercise into N equal segments with a mid-beep at each boundary (e.g. 60 s side plank in 2 parts beeps at 30 s to signal the switch)
- **TTS announcements** — each exercise is announced by name when it starts
- **3-second countdown** before the first exercise
- **Pause / resume** at any time
- **Screen stays on** during a workout (wakelock on Android, iOS, and web)
- **Light / dark / system theme** with persisted preference
- Runs on **Android, iOS, and web** (mobile web first)

## Getting started

### Prerequisites

- Flutter ≥ 3.44 / Dart ≥ 3.12
- For Android builds: JDK 17

### Run locally

```bash
flutter pub get
flutter run          # picks up a connected Android device or running emulator
flutter run -d chrome
```

> `dart run build_runner build` is only needed if you modify a model (`Exercise`, `ExerciseSet`, `WorkoutState`, or `WorkoutNotifier`) — the generated files are committed to the repo.

## CI / releases

| Trigger | What happens |
|---|---|
| Pull request to `main` | `flutter analyze` + debug APK uploaded as a workflow artifact |
| Push a `v*` tag | GitHub Release created with APK attached; web build deployed to GitHub Pages |

To cut a release:

```bash
git tag v1.0.0
git push origin v1.0.0
```

> **GitHub Pages setup:** go to Settings → Pages → Source and select **GitHub Actions** before the first tag push.

## Tech stack

| Concern | Package |
|---|---|
| State management | flutter_riverpod + @riverpod code gen |
| Local storage | hive_ce (JSON strings in Box\<String\>) |
| Navigation | go_router |
| TTS | flutter_tts |
| Audio beeps | audioplayers |
| Screen wakelock | wakelock_plus |
| Data models | freezed + json_serializable |
