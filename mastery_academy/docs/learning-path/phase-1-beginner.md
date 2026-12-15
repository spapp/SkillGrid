# Phase 1 (beginner): tokens, components, first screen

Built: `mastery_ui` tokens (foundations -> semantics -> themes light/dark/sepia), `MasteryTheme` (InheritedWidget), `MasteryThemedComponent` base, five components (button, card, tag, progress ring, list row), and the Learn screen reading `assets/content/catalog.json`.

Concepts: widgets and composition, `InheritedWidget` for theming, `const` constructors, `ListView`, `CustomPaint` (progress ring), JSON to model (`fromJson`), assets in pubspec, Riverpod `FutureProvider` + `AsyncValue.when`.

Exercise: add a fourth theme (e.g. high contrast) by adding one `MasterySemantics` in `themes.dart` and one enum case; no component should change. Then switch `mode` in `MasteryApp` and look at the screen.
