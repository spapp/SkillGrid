---
id: fl-set-up
title: Install, create, run, hot reload
level: 1
minutes: 7
module: Part 1: Start here
---
You need three things: the Flutter SDK, an editor (VS Code or Android Studio) and at least one target to run on: a simulator, an emulator, a real phone or Chrome.

## The commands you will use every day

| Command | What it does |
|---|---|
| `flutter doctor` | Checks your setup and tells you what is missing |
| `flutter create my_app` | Makes a new project |
| `flutter run` | Builds and runs on a connected device |
| `flutter pub add package` | Adds a package to `pubspec.yaml` |
| `flutter analyze` | Finds errors and style problems |
| `flutter build apk` / `ipa` / `web` | Makes a release build |

## What is inside a new project

- `lib/main.dart`: where your app starts.
- `pubspec.yaml`: the project's name, version, packages and assets.
- `android/`, `ios/`, `web/`: the thin native shells around your Dart code.
- `test/`: your tests.

## Hot reload

Save a file and Flutter injects the new code into the running app in about a second, **keeping your state**. Change a colour, save, see it. Use **hot restart** when you change state definitions or `main`, which resets the app but is still fast.

> tip: Run `flutter doctor` first. Almost every "it will not build" problem on a new machine shows up there with a hint.

> warn: Hot reload does not re-run `initState` or `main`. If a change seems to be ignored, do a hot restart before assuming a bug.

?? Which command checks that your machine is ready for Flutter? | flutter create | flutter doctor* | flutter build | `flutter doctor` lists missing tools such as the Android SDK or Xcode.
?? What does hot reload keep? | Nothing, it restarts the app | The app state*  | Only the code | It injects new code and leaves the running state in place.

Q: What is the difference between hot reload and hot restart?
A: Hot reload injects changed code into the running app and rebuilds widgets while keeping State, so it is fast for UI changes. Hot restart reruns main and resets all state; you need it after changing initState logic, global variables, enums or main itself. A full rebuild is needed for native code or new plugins.
T: Tooling
